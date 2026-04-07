from flask import Blueprint, render_template, redirect, request, url_for, jsonify
from flask_login import login_required, current_user, logout_user
from database import database_connection
from werkzeug.utils import secure_filename
import os
from flask_mail import Mail, Message
from datetime import datetime, timedelta


seller_bp = Blueprint('seller_bp', __name__, static_folder='static', template_folder='templates', static_url_path='/chiby/static')

@seller_bp.route('/seller_dashboard')
@login_required
def seller_dashboard():
  
  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{current_user.id}'")
  seller_info = cursor.fetchone()

  period = request.args.get('period', 'overall')

  # Determine whether the request is an AJAX request
  if request.args.get('ajax', 'false') == 'true':
      totalSalesQuery = """
          SELECT SUM(o.to_pay) as total_sales
          FROM products p
          JOIN chiby_orders o ON p.id = o.product_id
          JOIN binfo b ON o.buyer_id = b.id
          WHERE p.seller_id = %s AND o.order_status = %s
      """
      params = [current_user.id, 'Order Received']

      # Adjust the query based on the selected period
      if period == 'day':
          totalSalesQuery += " AND DATE(o.order_date) = CURDATE()"
      elif period == 'week':
          totalSalesQuery += " AND YEARWEEK(o.order_date, 1) = YEARWEEK(CURDATE(), 1)"
      elif period == 'month':
          totalSalesQuery += " AND MONTH(o.order_date) = MONTH(CURDATE()) AND YEAR(o.order_date) = YEAR(CURDATE())"

      # Execute query for filtered sales
      cursor.execute(totalSalesQuery, tuple(params))
      filtered_sales = cursor.fetchone()['total_sales']
      roundedSales = round(filtered_sales, 2) if filtered_sales else 0

      cursor.close()
      conn.close()

      # Return the filtered sales as a JSON response for AJAX
      return jsonify({'total_sales': roundedSales})
  

  today = datetime.now().date()
  start_of_week = today - timedelta(days=today.weekday())  # Start of the week (Monday)
  start_of_month = today.replace(day=1)  # Start of the current month

  # Query to get sales data for the seller's products
  cursor.execute("""
      SELECT 
          SUM(o.order_quantity * o.order_price) AS total_sales,
          DATE(o.order_date) AS order_date
      FROM orders o
      JOIN products p ON o.product_id = p.product_id
      WHERE p.seller_id = %s AND o.order_status = 'Order Received'
      GROUP BY DATE(o.order_date)
  """, (current_user.id,))

  sales_data = cursor.fetchall()

  # Initialize variables for different time ranges
  total_sales_today = 0
  total_sales_week = 0
  total_sales_month = 0
  total_sales_overall = 0

  # Process the sales data
  for sale in sales_data:
      order_date = sale['order_date']
      total_sales = sale['total_sales']

      # Calculate totals for each time range
      if order_date == today:
          total_sales_today += total_sales
      if order_date >= start_of_week:
          total_sales_week += total_sales
      if order_date >= start_of_month:
          total_sales_month += total_sales

      total_sales_overall += total_sales

  # Non-AJAX request (page load), calculate overall total sales
  totalSalesQuery = """
      SELECT SUM(o.to_pay) as total_sales
      FROM products p
      JOIN orders o ON p.product_id = o.product_id
      JOIN buyer_info b ON o.buyer_id = b.buyer_id
      WHERE p.seller_id = %s AND o.order_status = %s
  """
  cursor.execute(totalSalesQuery, (current_user.id, 'Order Received'))
  total_sales = cursor.fetchone()['total_sales']
  roundedSales = round(total_sales, 2) if total_sales else 0

  countOrdersQuery = """
      SELECT COUNT(o.order_id) as total_orders
      FROM products p
      JOIN orders o ON p.product_id = o.product_id
      JOIN buyer_info b ON o.buyer_id = b.buyer_id
      WHERE p.seller_id = %s
  """
  cursor.execute(countOrdersQuery, (current_user.id,))
  total_orders = cursor.fetchone()['total_orders']

  countPendingQuery = """
        SELECT COUNT(o.order_id) as total_pending
        FROM products p
        JOIN orders o ON p.product_id = o.product_id
        JOIN buyer_info b ON o.buyer_id = b.buyer_id
        WHERE p.seller_id = %s
        AND o.order_status = %s
    """
  cursor.execute(countPendingQuery, (current_user.id, 'Pending'))
  total_pending = cursor.fetchone()['total_pending']

  return render_template('seller/seller-dashboard.html', seller_info = seller_info, overall_sales=roundedSales,
        total_sales_today=round(total_sales_today, 2),
        total_sales_week=round(total_sales_week, 2),
        total_sales_month=round(total_sales_month, 2),
        total_sales_overall=round(total_sales_overall, 2), total_orders=total_orders, total_pending=total_pending)

@seller_bp.route('/products_page')
@login_required
def products_page():

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)



  cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{current_user.id}'")
  seller_info = cursor.fetchone()

  cursor.execute(f"SELECT * FROM products WHERE seller_id = '{current_user.id}'")
  products = cursor.fetchall()

  return render_template('seller/seller-products.html', seller_info = seller_info, products = products)


@seller_bp.route('/add_product', methods=['POST'])
@login_required
def add_product():
  from main import app
  app.config['UPLOAD_FOLDER'] = 'chiby/static/uploads/'

  conn = database_connection()
  cursor = conn.cursor()

  product_name = request.form['product-name']
  product_price = request.form['product-price']
  product_stocks = request.form['product-stocks']
  product_description = request.form['product-description']
  product_category = request.form['product-category']
  product_size1 = request.form['size1']
  product_size2 = request.form['size2']
  product_size3 = request.form['size3']
  lowkeyword = request.form['keyword']

  keyword = lowkeyword.lower()

  seller_id = current_user.id  

  prod_img = request.files['prod-img']
  reserved_img1 = request.files.get('reserved-img1')
  reserved_img2 = request.files.get('reserved-img2')

  produdct_img = secure_filename(prod_img.filename)
  prod_img_path = os.path.join(app.config['UPLOAD_FOLDER'], produdct_img)
  prod_img.save(prod_img_path)

  reserved_image1 = secure_filename(reserved_img1.filename)
  reserved_image1_path = os.path.join(app.config['UPLOAD_FOLDER'], reserved_image1)
  reserved_img1.save(reserved_image1_path)

  reserved_image2 = secure_filename(reserved_img2.filename)
  reserved_image2_path = os.path.join(app.config['UPLOAD_FOLDER'], reserved_image2)
  reserved_img2.save(reserved_image2_path)

  


  cursor.execute("""
      INSERT INTO products (product_name, product_price, product_stock, 
                                    product_description, product_img, res_img1, res_img2, product_category, seller_id, variant1, variant2, variant3, keyword)
      VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
  """, (product_name, product_price, product_stocks, 
        product_description, prod_img_path, reserved_image1_path, reserved_image2_path, product_category, seller_id, product_size1, product_size2, product_size3, keyword))  
  
  conn.commit()
  cursor.close()
  conn.close()

  return redirect(url_for('seller_bp.products_page'))

@seller_bp.route('/update_product', methods=['POST'])
@login_required
def update_product():
  if request.method == 'POST':
    product_id = request.form.get('product_id')
    product_name = request.form.get('prod-name')
    product_price = request.form.get('prod-price')
    product_stocks = request.form.get('prod-stocks')

    conn  = database_connection()
    cursor = conn.cursor()

    print(product_id, product_name, product_stocks, product_price)
    query = """
        UPDATE products
        SET product_name = %s, product_price = %s, product_stock = %s
        WHERE product_id = %s
    """
    cursor.execute(query, (product_name, product_price, product_stocks, product_id))


    conn.commit()
    cursor.close()
    conn.close()


    
    return redirect('seller_bp.products_page')
  
@seller_bp.route('/orders_page')
@login_required
def orders_page():
  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{current_user.id}'")
  seller_info = cursor.fetchone()

  pending = "SELECT p.*, o.*, b.* FROM products p JOIN orders o ON p.product_id = o.product_id JOIN buyer_info b ON o.buyer_id = b.buyer_id WHERE p.seller_id = %s AND o.order_status = %s"
  cursor.execute(pending, (current_user.id, 'Pending'))
  all_pending_orders = cursor.fetchall()

  print(all_pending_orders)
  return render_template('seller/seller-orders.html', seller_info = seller_info, pending_orders = all_pending_orders)


@seller_bp.route('/manage_delivery_page')
@login_required
def manage_delivery_page():

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{current_user.id}'")
  seller_info = cursor.fetchone()

  products = "SELECT p.*, o.*, b.* FROM products p JOIN orders o ON p.product_id = o.product_id JOIN buyer_info b ON o.buyer_id = b.buyer_id WHERE p.seller_id = %s AND o.order_status != %s"

  cursor.execute(products, (current_user.id, 'Order Received'))
  order_items = cursor.fetchall()

  cursor.close()
  conn.close()

  return render_template('seller/seller-manage-delivery.html', order_items=order_items, seller_info=seller_info)

@seller_bp.route('/decline_order', methods=['POST'])
def decline_order():
  from main import app

  app.config['MAIL_SERVER'] =  'smtp.gmail.com'
  app.config['MAIL_PORT'] = 465
  app.config['MAIL_USERNAME'] = 'chiby004@gmail.com'
  app.config['MAIL_PASSWORD'] = 'ewbo smsl vvmq coqf'
  app.config['MAIL_USE_SSL'] = True
  app.config['MAIL_USE_TLS'] = False
  mail = Mail(app)

  conn = database_connection()
  cursor = conn.cursor()

  order_id = request.form.get('order_id')
  cursor.execute(f"""
      SELECT b.email 
      FROM orders o 
      JOIN buyer_info b ON o.buyer_id = b.buyer_id 
      WHERE o.order_id = %s
  """, (order_id,))
  result = cursor.fetchone()

  if result:
      user_email = result[0]
      cursor.execute(f"DELETE FROM orders WHERE order_id = %s", (order_id,))
      conn.commit()
      msg = Message(
          'Your Order Has Been Declined',
          sender="ChiBy <chiby004@gmail.com>",
          recipients=[user_email]
      )
      msg.body = f"Dear customer,\n\nWe regret to inform you that your order (Order ID: {order_id}) has been declined.\n\nThank you for your understanding."
      try:
          mail.send(msg)
      except Exception as e:
          print(f"Error sending email: {e}")

  else:
      print("No user found with that order ID.")

  cursor.close()
  conn.close()

  return redirect(url_for('seller_bp.manage_delivery_page'))


#ship order
@seller_bp.route('/ship_order', methods=['POST'])
def ship_order():
  conn = database_connection()
  cursor = conn.cursor()

  order_id = request.form.get('order_id')
  cursor.execute(f"UPDATE orders SET order_status = 'To Ship' WHERE order_id = '{order_id}'")
  conn.commit()
  
  cursor.close()
  conn.close()
  return redirect(url_for('seller_bp.manage_delivery_page'))

@seller_bp.route('/shipped_order', methods=['POST'])
def order_shipped():
  conn = database_connection()
  cursor = conn.cursor()

  order_id = request.form.get('order_id')
  cursor.execute(f"UPDATE orders SET order_status = 'To Receive' WHERE order_id = '{order_id}'")
  conn.commit()

  cursor.close()
  conn.close()
  return redirect(url_for('seller_bp.manage_delivery_page'))

@seller_bp.route('/out_for_delivery', methods=['POST'])
def out_for_delivery():
  from main import app

  app.config['MAIL_SERVER'] =  'smtp.gmail.com'
  app.config['MAIL_PORT'] = 465
  app.config['MAIL_USERNAME'] = 'chiby004@gmail.com'
  app.config['MAIL_PASSWORD'] = 'ewbo smsl vvmq coqf'
  app.config['MAIL_USE_SSL'] = True
  app.config['MAIL_USE_TLS'] = False
  mail = Mail(app)
  print(Mail(app))


  conn = database_connection()
  cursor = conn.cursor()

  order_id = request.form.get('order_id')

  cursor.execute("UPDATE orders SET order_status = 'Out for Delivery' WHERE order_id = %s", (order_id,))
  conn.commit()

  cursor.execute("""
      SELECT b.fullname, b.email, o.to_pay 
      FROM orders o 
      JOIN buyer_info b ON o.buyer_id = b.buyer_id 
      WHERE o.order_id = %s
  """, (order_id,))
  order_details = cursor.fetchone()

  if order_details:
    buyer_name = order_details[0]
    buyer_email = order_details[1]
    total_price = order_details[2]

    # Send an email notification
    try:
      msg = Message(
          "Your Order is Out for Delivery!",
          sender="ChiBy <chiby004@gmail.com>",
          recipients=[buyer_email]
      )
      msg.body = (
          f"Dear {buyer_name},\n\n"
          f"We're excited to inform you that your order is now Out for Delivery. Please ensure someone is available to receive the package.\n"
          f"Total Payment: ₱{total_price:.2f}\n\n"
          "Thank you for shopping with ChiBy!\n"
          "Best regards,\nChiBy Team"
          
      )
      mail.send(msg)
      print(f"Email sent to {buyer_email}")  # Debugging line
    except Exception as e:
      print(f"Error sending email: {str(e)}")

  cursor.close()
  conn.close()
  return redirect(url_for('seller_bp.manage_delivery_page'))

@seller_bp.route('/sales_report_page')
def sales_report_page():

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{current_user.id}'")
  seller_info = cursor.fetchone()

  cursor.execute("""
      SELECT 
          p.product_id AS product_id, 
          p.product_name, 
          p.product_img, 
          SUM(o.order_quantity) AS item_sold, 
          SUM(o.order_price * o.order_quantity) AS sales
      FROM orders o
      JOIN products p ON o.product_id = p.product_id
      WHERE p.seller_id = %s AND o.order_status = 'Order Received'
      GROUP BY p.product_id, p.product_name, p.product_img
      ORDER BY item_sold DESC 
  """, (current_user.id,))

  sales_report = cursor.fetchall()

  return render_template('seller/seller-sales-report.html', seller_info=seller_info, sales_report=sales_report)

@seller_bp.route('/seller-voucher')
@login_required
def seller_voucher():
  current_seller_id = current_user.id
  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{current_seller_id}'")
  current_seller_info = cursor.fetchone()

  cursor.execute(f"SELECT * FROM voucher WHERE seller_id = '{current_user.id}'")
  vouchers = cursor.fetchall()



  expire = datetime.today().date()
  cursor.execute(f"UPDATE voucher SET status = 'Expired' WHERE validity_end < '{expire}' ")
  conn.commit()


  cursor.close()
  conn.close()

  return render_template('seller/seller-voucher.html', current_seller_info=current_seller_info, vouchers=vouchers)

@seller_bp.route('/add_voucher', methods=['POST'])
def add_voucher():
  # Retrieve form data with names that match HTML form inputs
  vname = request.form.get('voucher-name')
  vcode = request.form.get('voucher-code')
  discount = request.form.get('discount')
  min_order_value = request.form.get('min-spend')
  validity_start = request.form.get('start')
  validity_end = request.form.get('end')
  seller_id = request.form.get('seller_id')

  # Calculate initial status based on today's date
  today = datetime.today().date()
  validity_end_date = datetime.strptime(validity_end, "%Y-%m-%d").date()
  status = "Active" if today <= validity_end_date else "Expired"



  print(vname, vcode, discount, min_order_value, validity_start, validity_end)
  # Insert the voucher into the database
  conn = database_connection()
  cursor = conn.cursor()

  cursor.execute("INSERT INTO voucher (seller_id, vcode, vname, discount, validity_start, validity_end, min_order_value, status) VALUES (%s, %s, %s,%s, %s, %s, %s, %s)",(seller_id, vcode, vname, discount, validity_start, validity_end, min_order_value, 'Active', ))

  conn.commit()
  cursor.close()
  conn.close()

  # Redirect to the voucher page after adding a new voucher
  return redirect(url_for('seller_bp.seller_voucher'))

@seller_bp.route('/seller_chat')
def seller_chat():
  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  cursor.execute("SELECT * FROM seller_info WHERE seller_id = %s", (current_user.id,))
  seller = cursor.fetchone()

  cursor.execute(f"SELECT * FROM admin_info")
  admin = cursor.fetchall()

  cursor.close()
  conn.close()
  return render_template('seller/seller-chat.html', seller=seller, admin=admin)

@seller_bp.route('/seller_render_messages', methods=['POST'])
@login_required
def seller_render_messages():
  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  receiver_id = request.form.get('receiver_id')
  sender_id = current_user.id

  cursor.execute("SELECT * FROM seller_info WHERE seller_id = %s", (current_user.id,))
  seller = cursor.fetchone()

  cursor.execute(f"SELECT * FROM admin_info")
  admin = cursor.fetchall()


  cursor.execute(f"SELECT * FROM admin_info WHERE admin_id = '{receiver_id}'")
  current_receiver = cursor.fetchone()

  cursor.execute(f"SELECT * FROM chat WHERE receiver_id = '{sender_id}' AND sender_id = '{receiver_id}' OR receiver_id = '{receiver_id}' AND sender_id = '{sender_id}' ORDER BY datentime DESC")
  current_convo = cursor.fetchall()

  return render_template('seller/seller-chat.html', admin=admin, seller=seller, current_receiver=current_receiver, current_convo=current_convo)


@seller_bp.route('/seller_send_message', methods=['POST'])
def seller_send_message() :

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  sender = current_user.id
  receiver = request.form.get('receiver_id')
  message = request.form.get('message')

  cursor.execute("INSERT INTO chat(sender_id, receiver_id, message) VALUES (%s, %s, %s)", (sender,receiver, message,))
  conn.commit()

  cursor.close()
  conn.close()

  return redirect(url_for('seller_bp.seller_chat'))

@seller_bp.route('/seller-profile')
@login_required
def seller_profile():
    current_seller_id = current_user.id
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{current_seller_id}'")
    current_seller_info = cursor.fetchone()

    cursor.close()
    conn.close()

    return render_template('seller/seller-profile.html', current_seller_info=current_seller_info)
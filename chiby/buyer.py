from flask import Blueprint, render_template, redirect, request, url_for, jsonify
from flask_login import login_required, current_user, logout_user
from database import database_connection
from decimal import Decimal
from datetime import datetime, timedelta

buyer_bp = Blueprint(
    "buyer_bp",
    __name__,
    static_folder="static",
    template_folder="templates",
    static_url_path="/chiby/static",
)


@buyer_bp.route("/home_page")
@login_required
def home_page():

    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(f"SELECT * FROM buyer_info WHERE buyer_id = '{current_user.id}'")
    curent_user_info = cursor.fetchone()

    cursor.execute(f"SELECT * FROM products WHERE product_category = 'Baby Clothes' ORDER BY product_sold DESC LIMIT 7")
    baby_clothes = cursor.fetchall()

    cursor.execute(f"SELECT * FROM products WHERE product_category = 'Accessories' ORDER BY product_sold DESC LIMIT 7")
    accessories = cursor.fetchall()

    cursor.execute(f"SELECT * FROM products WHERE product_category = 'Toys & Games' ORDER BY product_sold DESC LIMIT 7")
    toysandgames = cursor.fetchall()

    cursor.execute(f"SELECT * FROM products WHERE product_category = 'Educational Materials' ORDER BY product_sold DESC LIMIT 7")
    educational_materials = cursor.fetchall()

    cursor.execute(f"SELECT * FROM products WHERE product_category = 'Strollers & Gears' ORDER BY product_sold DESC LIMIT 7")
    strollersandgears = cursor.fetchall()

    cursor.execute(f"SELECT * FROM products WHERE product_category = 'Nursery Furniture' ORDER BY product_sold DESC LIMIT 7")
    nursery_furniture = cursor.fetchall()

    cursor.execute(f"SELECT * FROM products WHERE product_category = 'Safety Health' ORDER BY product_sold DESC LIMIT 7")
    safety_health = cursor.fetchall()

    cursor.execute(f"SELECT SUM(quantity) as cart_quantity FROM cart WHERE user_id = '{current_user.id}'")
    cart_quantity = cursor.fetchone()
    print(cart_quantity)

    print(curent_user_info)

    return render_template("buyer/home.html", baby_clothes=baby_clothes, cart_quantity=cart_quantity, curent_user_info=curent_user_info, accessories=accessories, toysandgames=toysandgames, educational_materials=educational_materials, strollersandgears=strollersandgears, nursery_furniture=nursery_furniture, safety_health=safety_health)

@buyer_bp.route('/cart_quantity')
@login_required
def cart_quantity():
    conn = database_connection()
    cursor = conn.cursor()

    cursor.execute(f"SELECT SUM(quantity) FROM cart WHERE user_id = '{current_user.id}'")
    cart_quantity = cursor.fetchone()[0] or 0

    cursor.close()
    conn.close()
    return jsonify(cart_quantity=cart_quantity)

    

    

@buyer_bp.route("/cart")
@login_required
def cart():
    user_id = current_user.id
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    print(user_id)

    cursor.execute(
        f"""
      SELECT p.*, c.*
      FROM cart c
      JOIN products p ON c.product_id = p.product_id
      WHERE c.user_id = '{user_id}'
  """,
    )

    cart_items = cursor.fetchall()

    total_items = sum(item["quantity"] for item in cart_items)
    total_price = sum(item["quantity"] * item["product_price"] for item in cart_items)

    print(cart_items)

    cursor.close()
    conn.close()

    return render_template(
        "buyer/cart.html",
        cart_items=cart_items,
        totalItems=total_items,
        totalPrice=total_price,
    )


@buyer_bp.route("/update_cart", methods=["POST"])
@login_required
def update_cart():
    conn = database_connection()
    cursor = conn.cursor()

    cartId = request.form.getlist("cart_id")  # List of cart item IDs
    itemQuantity = request.form.getlist(
        "product-quantity"
    )  # List of quantities to be updated
    user_id = current_user.id  # Assuming the user is logged in

    # Fetch current cart items and product stock
    for cartid, quantity in zip(cartId, itemQuantity):
        cursor.execute(
            "SELECT product_id FROM cart WHERE cart_id = %s AND user_id = %s",
            (cartid, user_id),
        )
        product = cursor.fetchone()

        if product:
            cursor.execute(
                "UPDATE cart SET quantity = %s WHERE cart_id = %s", (quantity, cartid)
            )
            conn.commit()

    conn.close()
    cursor.close()

    return redirect(url_for("buyer_bp.checkout"))


@buyer_bp.route("/checkout", methods=["GET", "POST"])
@login_required
def checkout():
    user_id = current_user.id
    conn = database_connection()
    cursor = conn.cursor()

    applied_voucher = None
    discount_amount = Decimal(
        request.args.get("discount_amount", 0)
    )  # Initialize discount
    selected_voucher = request.args.get(
        "selected_voucher", None
    )  # Store applied voucher in the variable
    print("discount amount: ", discount_amount)
    print("selected voucher:", selected_voucher)
    if request.method == "POST":
        try:
            cursor.execute(
                """
          SELECT p.*, c.*
          FROM cart c
          JOIN products p ON c.product_id = p.product_id
          WHERE c.user_id = %s
      """,
                (user_id,),
            )
            cart_items = cursor.fetchall()

            if not cart_items:
                return redirect(url_for("buyer_bp.home_page"))

            # Calculate total price, shipping, and discount
            total_price = sum(item[2] * item[20] for item in cart_items)

            shipping_fee = 40  # Fixed shipping fee
            total_with_shipping = total_price + shipping_fee

            # Fetch the latest applied voucher from the user_vouchers table
            cursor.execute(
                """
          SELECT voucher_code, discount_amount FROM user_vouchers
          WHERE user_id = %s AND status = 'used'
          ORDER BY application_date DESC LIMIT 1
      """,
                (user_id,),
            )
            applied_voucher = cursor.fetchone()
            print(applied_voucher)

            if applied_voucher:
                discount_amount = Decimal(
                    applied_voucher[1]
                )  # Get the applied discount amount
                selected_voucher = applied_voucher[
                    0
                ]  # Set the selected voucher to the applied voucher code
            # Insert each order item into the chiby_orders table and update product stock
            print(cart_items)
            for item in cart_items:
                product_name = item[1]
                variant = item[21]
                quantity = item[20]
                price = Decimal(item[2])
                product_id = item[0]

                # Calculate the product total price
                product_total_price = price * quantity

                print("product total price: ", product_total_price)

                print(total_price)
                # Proportionally calculate the discount and shipping for this product
                product_discount = (
                    (product_total_price / Decimal(total_price))
                    * discount_amount
                    if total_price > 0
                    else Decimal(0)
                )
                product_shipping = round(
                    (Decimal(product_total_price) / Decimal(total_price)) * shipping_fee
                    if total_price > 0
                    else Decimal(0)
                )

                # Calculate to_pay for this product
                product_to_pay = round(
                    product_total_price + product_shipping - product_discount
                )

                print('producT discount:',product_discount)
                print(product_shipping)
                print("product:", product_to_pay)

                # Insert into the database
                cursor.execute(
                    """
              INSERT INTO orders
              (buyer_id, product_id, order_quantity, order_variant, shipping_fee, order_price, to_pay, order_date, order_status, applied_voucher)
              VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
          """,
                    (
                        user_id,
                        product_id,
                        quantity,
                        variant,
                        product_shipping,  # Proportional shipping fee
                        product_total_price,  # Total price for the product
                        product_to_pay,  # Adjusted total to pay for the product
                        datetime.now(),
                        "Pending",
                        (
                            applied_voucher[0] if applied_voucher else 'none'
                        ),  # Use voucher code if available
                    ),
                )

                # Update the stock of the product
                cursor.execute(
                    "SELECT product_stock FROM products WHERE product_id = %s",
                    (product_id,),
                )
                product_stocks = cursor.fetchone()
                print(type(product_stocks[0]))
                print(product_stocks[0])

                if product_stocks and int(product_stocks[0]) >= quantity:
                    new_stock = int(product_stocks[0]) - quantity
                    cursor.execute(
                        "UPDATE products SET product_stock = %s WHERE product_id = %s",
                        (new_stock, product_id),
                    )

                    cursor.execute(f"UPDATE user_vouchers SET status = 'expired' WHERE status = 'used'")

                    
                else:
                    conn.rollback()
                    return redirect(url_for("buyer_bp.home_page"))

            conn.commit()

            # Clear the cart after successful order placement
            cursor.execute("DELETE FROM cart WHERE user_id = %s", (user_id,))
            conn.commit()

            return redirect(url_for("buyer_bp.profile_page"))

        except Exception as e:
            conn.rollback()  # Rollback in case of error
            print("Error:", e)
            return redirect(url_for("buyer_bp.home_page"))

    cursor.execute(
        """
      SELECT v.vname, v.vcode 
      FROM voucher v
      JOIN products p ON v.seller_id = p.seller_id
      JOIN cart c ON c.product_id = p.product_id
      WHERE v.status = 'active' 
      AND CURDATE() BETWEEN v.validity_start AND v.validity_end
      AND v.min_order_value <= (
          SELECT SUM(p.product_price * c.quantity)
          FROM cart c
          JOIN products p ON c.product_id = p.product_id
          WHERE c.user_id = %s
      )
      AND c.user_id = %s
      AND v.vcode NOT IN (
          SELECT voucher_code FROM user_vouchers WHERE user_id = %s AND status = 'used'
      )
      GROUP BY v.vname, v.vcode
  """,
        (user_id, user_id, user_id),
    )
    vouchers = cursor.fetchall()
    print('test',vouchers)
    cursor.execute(
        """
      SELECT p.*, c.*
      FROM cart c
      JOIN products p ON c.product_id = p.product_id
      WHERE c.user_id = %s
  """,
        (user_id,),
    )
    cart_items = cursor.fetchall()
    total_price = sum(item[2] * item[20] for item in cart_items)
    shipping_fee = 40
    total_with_shipping = Decimal(total_price) + Decimal(shipping_fee)

    total_with_discount = total_with_shipping - discount_amount

    cursor.execute("SELECT * FROM buyer_info WHERE buyer_id = %s", (user_id,))
    current_user_info = cursor.fetchone()

    print(cart_items)

    seller_info = []
    for product in cart_items:
        product_id = product[5]
        cursor.execute(
            """
          SELECT * FROM seller_info WHERE seller_id = (SELECT seller_id FROM products WHERE seller_id = %s)
      """,
            (product_id,),
        )
        seller_info.append(cursor.fetchone())

    cursor.close()
    conn.close()

    return render_template(
        "buyer/check-out.html",
        cart_items=cart_items,
        total_price=total_price,
        shipping_fee=shipping_fee,
        total_with_shipping=total_with_shipping,
        current_user_info=current_user_info,
        sellerInfo=seller_info,
        vouchers=vouchers,
        discount_amount=discount_amount,
        total_with_discount=total_with_discount,
        selected_voucher=selected_voucher,
        applied_voucher=applied_voucher,
    )


@buyer_bp.route("/buyer_bp.apply_voucher", methods=["POST"])
@login_required
def apply_voucher():
    user_id = current_user.id
    conn = database_connection()
    cursor = conn.cursor()

    selected_voucher = request.form.get("voucher")
    discount_amount = Decimal(0)
    free_shipping_discount = Decimal(40)  # Fixed free shipping discount

    print(f"Selected Voucher: {selected_voucher}")  # Debug print statement

    if selected_voucher and selected_voucher != "Select Voucher":
        # Check if the voucher is active and valid
        cursor.execute(
            """ 
        SELECT vname, vcode, discount, min_order_value 
        FROM voucher 
        WHERE vname = %s AND status = 'active' 
        AND %s BETWEEN validity_start AND validity_end
    """,
            (selected_voucher, datetime.now().date()),
        )

        voucher_data = cursor.fetchone()

        if voucher_data:
            vname = voucher_data[0]
            vcode = voucher_data[1]  # Get the voucher code
            discount_percentage = Decimal(voucher_data[2])
            min_order_value = Decimal(voucher_data[3])

            cursor.execute(
                """ 
          SELECT SUM(p.product_price * c.quantity) 
          FROM cart c 
          JOIN products p ON c.product_id = p.product_id 
          WHERE c.user_id = %s
      """,
                (user_id,),
            )
            total_price = Decimal(cursor.fetchone()[0])

            if vname.lower() == "free shipping":
                # Apply a fixed discount for free shipping
                discount_amount = free_shipping_discount
            elif total_price >= min_order_value:
                # Apply percentage-based discount if the minimum order value is met
                discount_amount = total_price * (discount_percentage / Decimal(100))
            else:
                print("fi gumana")

            # Save the applied voucher to the user_vouchers table
            cursor.execute(
                """ 
          INSERT INTO user_vouchers (user_id, voucher_code, discount_amount, application_date, status)
          VALUES (%s, %s, %s, %s, 'used')
      """,
                (user_id, vcode, discount_amount, datetime.now()),
            )  # Save vcode, not selected_voucher

            conn.commit()  # Commit the transaction to apply changes
        else:
            print("di gumana 1")
    else:
        print("di gumana 2")

    cursor.close()
    conn.close()
    return redirect(
        url_for(
            "buyer_bp.checkout",
            discount_amount=str(discount_amount),
            selected_voucher=selected_voucher,
        )
    )


@buyer_bp.route("/profile_page")
@login_required
def profile_page():

    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(f"SELECT * FROM buyer_info WHERE buyer_id = '{current_user.id}'")
    user_info = cursor.fetchone()

    cursor.execute(f"SELECT * FROM orders WHERE buyer_id = '{current_user.id}'")
    order_items = cursor.fetchall()

    cursor.execute(
        """
    SELECT s.*, p.*, o.*
    FROM products p 
    JOIN orders o ON p.product_id = o.product_id
    JOIN seller_info s ON p.seller_id = s.seller_id
    WHERE o.buyer_id = %s
""",
        (current_user.id,),
    )
    orders_info = cursor.fetchall()

    print(orders_info)

    return render_template(
        "buyer/user-profile.html", user_info=user_info, orders=orders_info
    )


@buyer_bp.route("/rate_product", methods=["POST"])
def rate_product():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    product_id = request.form.get('prod_id')
    rating = request.form.get('rated-star')
    comment = request.form.get('comment')
    current_user_id = current_user.id
    order_id = request.form.get('order_id')

    cursor.execute("SELECT reviews_count, average_reviews FROM products WHERE product_id = %s", (product_id,))
    current_reviews = cursor.fetchone()

    print(current_reviews['reviews_count'])

    new_review_count = current_reviews['reviews_count'] + 1
    new_average_review = (
    ((float(current_reviews['average_reviews']) * (float(new_review_count) - 1)) + float(rating)) 
    / float(new_review_count))



    cursor.execute(f"UPDATE products SET reviews_count = '{new_review_count}', average_reviews = '{new_average_review}'  WHERE product_id = '{product_id}'")

    cursor.execute("INSERT INTO reviews (buyer_id, product_id, rated_stars, comment) VALUES (%s, %s, %s, %s)", (current_user_id, product_id, rating, comment))

    cursor.execute(f"UPDATE orders SET rating_status = 'rated' WHERE order_id = '{order_id}'")


    conn.commit()
    cursor.close()
    conn.close()

    return redirect(url_for('buyer_bp.profile_page'))

@buyer_bp.route('/cancel_order', methods=['POST'])
@login_required
def cancel_order():

    conn = database_connection()
    cursor = conn.cursor()

    order_id = request.form.get('order_id')

    cursor.execute(f"UPDATE orders SET order_status = 'Cancelled' WHERE order_id = '{order_id}'")
    conn.commit()

    cursor.close()
    conn.close()

    return redirect(url_for('buyer_bp.profile'))

@buyer_bp.route('/order_received', methods=['POST'])
@login_required
def order_received():
    conn = database_connection()
    cursor = conn.cursor()

    order_id = request.form.get('order_id')
    product_id = request.form.get('product_id')
    order_quantity = request.form.get('order_quantity')

    cursor.execute(f"UPDATE orders SET order_status = 'Order Received' WHERE order_id = '{order_id}'")
    conn.commit()

    print(product_id)
    print(order_quantity)

    cursor.execute(f"UPDATE products SET product_sold = product_sold + {order_quantity} WHERE product_id = '{product_id}'")
    conn.commit()

    conn.close()
    cursor.close()

    return redirect(url_for('buyer_bp.profile_page'))


@buyer_bp.route('/add_to_cart', methods=['POST'])
@login_required
def add_to_cart():

    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    data = request.get_json()

    product_id = data.get('product_id')
    order_quantity = int(data.get('order_quantity'))
    order_variant = data.get('order_variant')

    cursor.execute(f"SELECT * FROM products WHERE product_id = '{product_id}'")
    item = cursor.fetchone()

    item_stocks = item['product_stock']
    
    print(item['product_stock'])
    if int(item_stocks) >= order_quantity:
        cursor.execute(f"SELECT * FROM cart WHERE product_id = '{product_id}' AND user_id = '{current_user.id}' AND item_variant = '{order_variant}'")
        existing_order = cursor.fetchone()

        if existing_order:
            cursor.execute(f"UPDATE cart SET quantity = quantity + {order_quantity} WHERE product_id = '{product_id}'")
            conn.commit()
            
            cursor.close()
            conn.close()
            return jsonify(success=True)

        else:
            cursor.execute("INSERT INTO cart(user_id, product_id, quantity, item_variant) VALUES (%s, %s, %s, %s)", (current_user.id, product_id, order_quantity, order_variant))
            conn.commit()

            cursor.close()
            conn.close()
            return jsonify(success=True)

        
    else: 
        return jsonify(success=False)
    

@buyer_bp.route('/product_overview/<int:id>')
@login_required
def product_overview(id):
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(f"SELECT * FROM buyer_info WHERE buyer_id = '{current_user.id}'")
    user_info = cursor.fetchone()

    cursor.execute("""
    SELECT p.*, s.* 
    FROM products p 
    JOIN seller_info s ON p.seller_id = s.seller_id 
    WHERE p.product_id = %s;
""", (id, ))
    product_info = cursor.fetchall()

    cursor.execute(f"SELECT SUM(quantity) as cart_quantity FROM cart WHERE user_id = '{current_user.id}'")
    cart_quantity = cursor.fetchone()
    print(cart_quantity)
    
    cursor.execute("""
    SELECT p.*, r.*, b.* 
    FROM products p 
    JOIN reviews r ON p.product_id = r.product_id 
    JOIN buyer_info b ON r.buyer_id = b.buyer_id 
    WHERE p.product_id = %s;
                
""", (id,))
    reviews = cursor.fetchall()

    return render_template('buyer/overview.html', product_info=product_info, user_info=user_info, reviews = reviews, cart_quantity=cart_quantity)

        
        
@buyer_bp.route('/show_products/<string:product>')
@login_required
def show_products(product):
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(f"SELECT * FROM buyer_info WHERE buyer_id = '{current_user.id}'")
    user_info = cursor.fetchone()

    cursor.execute(f"SELECT * FROM products WHERE product_category = '{product}' ORDER BY RAND()")
    products = cursor.fetchall()

    cursor.execute(f"SELECT SUM(quantity) as cart_quantity FROM cart WHERE user_id = '{current_user.id}'")
    cart_quantity = cursor.fetchone()
    print(cart_quantity)

    return render_template('buyer/products.html', products=products, cart_quantity=cart_quantity, user_info=user_info)


    

@buyer_bp.route('/remove_item', methods=['POST'])
@login_required
def remove_item():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cart_id = request.form.get('cart_id')

    cursor.execute(f"DELETE FROM cart WHERE cart_id = '{cart_id}'")
    conn.commit()

    cursor.close()
    conn.close()

    return redirect(url_for('buyer_bp.cart'))


@buyer_bp.route('/search', methods=['POST'])
@login_required
def search():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    item = request.form.get('keyword')

    query = "SELECT * FROM products WHERE LOWER(keyword) LIKE %s"
    cursor.execute(query, ('%' + item + '%',))
    items_with_keys = cursor.fetchall()

    cursor.execute(f"SELECT SUM(quantity) as cart_quantity FROM cart WHERE user_id = '{current_user.id}'")
    cart_quantity = cursor.fetchone()
    print(cart_quantity)

    print(items_with_keys)

    cursor.execute(f"SELECT * FROM buyer_info WHERE buyer_id = '{current_user.id}'")
    user_info = cursor.fetchone()

    return render_template('buyer/search.html', items_with_keys=items_with_keys, cart_quantity=cart_quantity, user_info=user_info)
    
from flask import Blueprint, render_template, url_for, request, jsonify, redirect
from database import database_connection
from flask_login import login_required, logout_user, current_user
from datetime import datetime, timedelta
from flask_mail import Mail, Message

admin_bp = Blueprint(
    "admin_bp",
    __name__,
    static_folder="static",
    static_url_path="/chiby/static/",
    template_folder="templates",
)


@admin_bp.route("/admin_dashboard")
@login_required
def admin_dashboard():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(f"SELECT * FROM admin_info WHERE admin_id = '{current_user.id}'")
    admin_info = cursor.fetchone()

    cursor.execute("SELECT * FROM seller_info WHERE status = 'approved'")
    seller_infoooo = cursor.fetchall()

    cursor.execute(
        "SELECT COUNT(*) AS total_approved_sellers FROM seller_info WHERE status = 'approved'"
    )
    total_approved_sellers = cursor.fetchone()["total_approved_sellers"]

    cursor.execute(
        "SELECT COUNT(*) AS total_pending_sellers FROM seller_info WHERE status = 'pending'"
    )
    total_pending_sellers = cursor.fetchone()["total_pending_sellers"]

    cursor.execute(
        "SELECT COUNT(*) AS total_frozen_sellers FROM seller_info WHERE status = 'frozen'"
    )
    total_frozen_sellers = cursor.fetchone()["total_frozen_sellers"]

    cursor.execute(
        """
  SELECT o.order_id, o.buyer_id, o.product_id, o.order_price, o.order_quantity, p.seller_id, o.order_date
  FROM orders o
  JOIN products p ON o.product_id = p.product_id
  WHERE o.order_status = 'Order Received'
  """
    )
    orders = cursor.fetchall()

    seller_commissions = {}
    total_commissions_today = 0
    total_commissions_week = 0
    total_commissions_month = 0
    total_commissions_overall = 0

    today = datetime.now().date()
    start_of_week = today - timedelta(
        days=today.weekday()
    )  # Start of the week (Monday)
    start_of_month = today.replace(day=1)

    for order in orders:
        seller_id = order["seller_id"]
        product_total = order["order_price"] * order["order_quantity"]
        commission = product_total * 0.05

        if seller_id in seller_commissions:
            seller_commissions[seller_id] += commission
        else:
            seller_commissions[seller_id] = commission

        order_date = order["order_date"].date()
        if order_date == today:
            total_commissions_today += commission
        if order_date >= start_of_week:
            total_commissions_week += commission
        if order_date >= start_of_month:
            total_commissions_month += commission

        total_commissions_overall += commission

    cursor.close()
    conn.close()

    print(total_commissions_overall)

    return render_template(
        "admin/admin-dashboard.html",
        admin_info=admin_info,
        total_approved_sellers=total_approved_sellers,
        total_pending_sellers=total_pending_sellers,
        total_frozen_sellers=total_frozen_sellers,
        seller_infoooo=seller_infoooo,
        sales_commissions=seller_commissions,
        total_commissions_today=round(total_commissions_today, 2),
        total_commissions_week=round(total_commissions_week, 2),
        total_commissions_month=round(total_commissions_month, 2),
        total_commissions_overall=round(total_commissions_overall, 2),
    )


@admin_bp.route("/account_management_page")
@login_required
def account_management_page():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT * FROM admin_info WHERE admin_id = %s", (current_user.id,))
    admin_info = cursor.fetchone()

    cursor.execute("SELECT * FROM seller_info WHERE status = 'approved'")
    seller_infoooo = cursor.fetchall()

    cursor.execute("SELECT * FROM seller_info WHERE status = 'pending'")
    pending_sellers = cursor.fetchall()

    cursor.execute("SELECT * FROM seller_info WHERE status = 'approved'")
    approved_sellers = cursor.fetchall()

    cursor.execute("SELECT * FROM seller_info WHERE status = 'frozen'")
    frozen_sellers = cursor.fetchall()

    cursor.close()
    conn.close()

    return render_template(
        "admin/admin-account-management.html",
        pending_sellers=pending_sellers,
        approved_sellers=approved_sellers,
        frozen_sellers=frozen_sellers,
        admin_info=admin_info,
        seller_infoooo=seller_infoooo,
    )

@admin_bp.route('/approve_seller/<int:seller_id>', methods=['POST'])
@login_required
def approve_seller(seller_id):
    conn = database_connection()
    cursor = conn.cursor()

    # Approve seller in the database
    cursor.execute("UPDATE seller_info SET status = 'approved' WHERE seller_id = %s", (seller_id,))
    conn.commit()

    print('success')

    cursor.close()
    conn.close()
    return redirect(url_for('admin_bp.account_management_page'))

@admin_bp.route('/decline_seller/<int:seller_id>', methods=['POST'])
@login_required
def decline_seller(seller_id):
    conn = database_connection()
    cursor = conn.cursor()

    cursor.execute("UPDATE seller_info SET status = 'declined' WHERE seller_id = %s", (seller_id,))
    conn.commit()

    
    cursor.close()
    conn.close()

    return redirect(url_for('admin_bp.account_management_page'))

@admin_bp.route('/freeze_account', methods=['POST'])
@login_required
def freeze_account():
    seller_id = request.form.get('seller_id')  

    conn = database_connection()
    cursor = conn.cursor()

    # Freeze seller account in the database
    cursor.execute("UPDATE seller_info SET status = 'frozen' WHERE seller_id = %s", (seller_id,))
    conn.commit()


    cursor.close()
    conn.close()

    return redirect(url_for('admin_bp.account_management_page'))

@admin_bp.route('/activate_account', methods=['POST'])
@login_required
def activate_account():
    seller_id = request.form.get('seller_id')

    conn = database_connection()
    cursor = conn.cursor()

    print(seller_id)
    
    cursor.execute("UPDATE seller_info SET status = 'approved' WHERE seller_id = %s", (seller_id,))
    conn.commit()

    cursor.close()
    conn.close()

    return redirect(url_for('admin_bp.account_management_page'))


@admin_bp.route('/admin-commission')
@login_required
def admin_commission():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT * FROM admin_info WHERE admin_id = %s", (current_user.id,))
    admin_info = cursor.fetchone()

    cursor.execute("SELECT * FROM seller_info WHERE status = 'approved'")
    seller_infoooo = cursor.fetchall()

    cursor.execute("SELECT * FROM seller_info WHERE status = 'approved'")
    approved_sellers = cursor.fetchall()

    cursor.execute("""
        SELECT o.order_id, o.buyer_id, o.product_id, o.order_price, o.order_quantity, p.seller_id, o.order_date
        FROM orders o
        JOIN products p ON o.product_id = p.product_id
        WHERE o.order_status = 'Order Received'
    """)
    orders = cursor.fetchall()

    seller_commissions = {}
    total_commissions_today = 0
    total_commissions_month = 0
    total_commissions_overall = 0

    today = datetime.now().date()
    start_of_month = today.replace(day=1)

    for order in orders:
        seller_id = order['seller_id']
        product_total = order['order_price'] * order['order_quantity']
        commission = product_total * 0.05

        if seller_id in seller_commissions:
            seller_commissions[seller_id] += commission
        else:
            seller_commissions[seller_id] = commission

        order_date = order['order_date'].date()
        if order_date == today:
            total_commissions_today += commission
        if order_date >= start_of_month:
            total_commissions_month += commission

        total_commissions_overall += commission

    cursor.close()
    conn.close()


    return render_template('admin/admin-commission.html', approved_sellers=approved_sellers,
                           sales_commissions=seller_commissions,
                        total_commissions_today=round(total_commissions_today, 2),
                        total_commissions_month=round(total_commissions_month, 2),
                        total_commissions_overall=round(total_commissions_overall, 2),
                        admin_info=admin_info, seller_infoooo=seller_infoooo)

@admin_bp.route('/chat_support')
@login_required
def chat_support():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT * FROM admin_info WHERE admin_id = %s", (current_user.id,))
    admin_info = cursor.fetchone()

    cursor.execute(f"SELECT * FROM seller_info WHERE status = 'Approved'")
    sellers = cursor.fetchall()

    cursor.close()
    conn.close()
    return render_template('admin/admin-chats.html', admin_info=admin_info, sellers=sellers)

@admin_bp.route('/render_messages', methods=['POST'])
@login_required
def render_messages():
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    receiver_id = request.form.get('receiver_id')
    sender_id = current_user.id

    cursor.execute("SELECT * FROM admin_info WHERE admin_id = %s", (current_user.id,))
    admin_info = cursor.fetchone()

    cursor.execute(f"SELECT * FROM seller_info WHERE status = 'Approved'")
    sellers = cursor.fetchall()

    cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{receiver_id}'")
    current_receiver = cursor.fetchone()

    cursor.execute(f"SELECT * FROM chat WHERE receiver_id = '{sender_id}' AND sender_id = '{receiver_id}' OR receiver_id = '{receiver_id}' AND sender_id = '{sender_id}' ORDER BY datentime DESC")
    current_convo = cursor.fetchall()

    print(sellers)

    print(receiver_id)
    print(sender_id)

    return render_template('admin/admin-chats.html', admin_info=admin_info, sellers=sellers, current_receiver=current_receiver, current_convo=current_convo)

@admin_bp.route('/send_message', methods=['POST'])
@login_required
def send_message() :

    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    sender = current_user.id
    receiver = request.form.get('receiver_id')
    message = request.form.get('message')

    cursor.execute("INSERT INTO chat(sender_id, receiver_id, message) VALUES (%s, %s, %s)", (sender,receiver, message,))
    conn.commit()

    cursor.close()
    conn.close()

    return redirect(url_for('admin_bp.chat_support'))

@admin_bp.route('/admin-profile')
@login_required
def admin_profile():
    current_user_id = current_user.id
    conn = database_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT * FROM admin_info WHERE admin_id = %s", (current_user_id,))
    admin_info = cursor.fetchone()

    cursor.close()
    conn.close()

    return render_template('admin/admin-profile.html', admin_info=admin_info)
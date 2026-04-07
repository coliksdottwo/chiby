from flask import Blueprint, render_template, redirect, url_for, request, jsonify, session
from flask_login import login_user, logout_user
from models import User
from database import database_connection
import os
from werkzeug.utils import secure_filename



auth_bp = Blueprint('auth_bp', __name__, static_folder='static', template_folder='templates', static_url_path='/chiby/static')



@auth_bp.route('/')
def login_page():
  return render_template('login.html')

@auth_bp.route('/sign_in', methods=['POST'])
def sign_in():

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  data = request.get_json()
  username = data.get('username')
  password = data.get('password')

  cursor.execute(f"SELECT * FROM buyer_info WHERE username = '{username}' AND password = '{password}'")
  buyer = cursor.fetchone()

  cursor.execute(f"SELECT * FROM seller_info WHERE username = '{username}' AND password = '{password}'")
  seller = cursor.fetchone()

  cursor.execute(f"SELECT * FROM admin_info WHERE username = '{username}' AND password = '{password}'")
  admin = cursor.fetchone()
  
  print(username, password)

  if buyer:
    login_user(User(buyer['buyer_id']))
    return jsonify(user='buyer', redirect_url=url_for('buyer_bp.home_page'))
  elif seller:
    login_user(User(seller['seller_id']))
    print(seller)
    return jsonify(user='seller', redirect_url=url_for('seller_bp.seller_dashboard'))
  elif admin:
    login_user(User(admin['admin_id']))
    return jsonify(user='admin', redirect_url=url_for('admin_bp.admin_dashboard'))
  else:
    return jsonify(user='none')



@auth_bp.route('/create_buyer_account', methods=['POST'])
def create_buyer_account():
  from main import app
  app.config['UPLOAD_FOLDER'] = 'chiby/static/uploads/'

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)


  fullname = request.form.get('fullname')
  address = request.form.get('address')
  bdate = request.form.get('bdate')
  gender = request.form.get('gender')
  contact = request.form.get('contact')
  username = request.form.get('username')
  email = request.form.get('email')
  password = request.form.get('password')
  profile_img = request.files['pfp_img']

  filename = secure_filename(profile_img.filename)
  profile_img_path = os.path.join(app.config['UPLOAD_FOLDER'], filename)
  profile_img.save(profile_img_path)


  
  cursor.execute("INSERT INTO buyer_info(fullname, address, birthdate, gender, phone_num, email, username, password, profile) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)", (fullname, address, bdate, gender, contact, email, username, password, profile_img_path))
  conn.commit()

  print(fullname, address, bdate, gender, contact, email, username, password, profile_img_path)
  return jsonify(success=True)
    

@auth_bp.route('/create_seller_account', methods=['POST'])
def create_seller_account():
  from main import app
  app.config['UPLOAD_FOLDER'] = 'chiby/static/uploads/'

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  fullname = request.form.get('fullname')
  address = request.form.get('address')
  shop_img = request.files['shopimg']
  bdate = request.form.get('birthday')
  gender = request.form.get('gender')
  shopname = request.form.get('shopname')
  email = request.form.get('email')
  contact = request.form.get('contact')
  valid_id = request.files['valid_id']
  username = request.form.get('username')
  password = request.form.get('password')

  filename = secure_filename(shop_img.filename)
  shop_img_path = os.path.join(app.config['UPLOAD_FOLDER'], filename)
  shop_img.save(shop_img_path)

  testing = secure_filename(valid_id.filename)
  valid_id_path = os.path.join(app.config['UPLOAD_FOLDER'], testing)
  valid_id.save(valid_id_path)
 
  cursor.execute("INSERT INTO seller_info(fullname, birthdate, address, gender, shopname, email, contact, shop_image, valid_id, username, password, status) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)", (fullname, bdate, address, gender, shopname, email, contact, shop_img_path, valid_id_path, username,  password, 'pending'))
  conn.commit()

  cursor.close()
  conn.close()
  print(fullname)
  return jsonify(message=True)
  

@auth_bp.route('/check_username', methods=['POST'])
def check_username():

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  data = request.get_json()

  username = data.get('username')
  print(username)

  cursor.execute(f"SELECT * FROM seller_info WHERE username = '{username}'")
  exist = cursor.fetchall()

  cursor.execute(f"SELECT * FROM buyer_info WHERE username = '{username}'")
  exist2 = cursor.fetchall()

  
  print(exist2)
  print(exist)

  if exist:
    return jsonify(data=True)
  elif exist2:
    return jsonify(data=True)
  else:
    return jsonify(data=False)




  




@auth_bp.route('/existing_account_checker', methods=['POST'])
def existing_account_checker():

  conn = database_connection()
  cursor = conn.cursor(dictionary=True)

  data = request.get_json()
  email = data.get('emailValue')
  contact = data.get('contactValue')

  cursor.execute(f"SELECT * FROM buyer_info WHERE email = '{email}'")
  existing_email = cursor.fetchall()

  cursor.execute(f"SELECT * FROM buyer_info WHERE phone_num = '{contact}'")
  existing_contact = cursor.fetchall()

  if existing_email:
    return jsonify(account='email')
  elif existing_contact:
    return jsonify(account='contact')
  else:
    return jsonify(account='success')


@auth_bp.route('/existing_seller', methods=['POST'])
def existing_seller():

  conn = database_connection()
  cursor = conn.cursor()

  data = request.get_json()
  shopname = data.get('shopName')
  email = data.get('email')
  contact = data.get('contact')

  cursor.execute(f"SELECT * FROM seller_info WHERE shopname = '{shopname}'")
  existing_shopname = cursor.fetchall()

  cursor.execute(f"SELECT * FROM seller_info WHERE email = '{email}'")
  existing_email = cursor.fetchall()

  cursor.execute(f"SELECT * FROM seller_info WHERE contact = '{contact}'")
  existing_contact = cursor.fetchall()

  print(shopname)

  if existing_shopname:
    return jsonify(message='shopname')
  elif existing_contact:
    return jsonify(message='contact')
  elif existing_email:
    return jsonify(message='email')
  else:
    return jsonify(message='wala')
  

@auth_bp.route('/logout')
def logout():
  session.clear()
  return redirect(url_for('auth_bp.login_page'))
  
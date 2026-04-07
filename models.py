from flask_login import UserMixin, LoginManager
from database import database_connection
from flask import redirect, url_for

class User(UserMixin):
  def __init__(self, id):
    self.id = id

login_manager = LoginManager()

@login_manager.user_loader
def load_user(user_id):
  conn = database_connection()
  cursor = conn.cursor()

  cursor.execute(f"SELECT * FROM buyer_info WHERE buyer_id = '{user_id}'")
  buyer = cursor.fetchone()

  cursor.execute(f"SELECT * FROM seller_info WHERE seller_id = '{user_id}'")
  seller = cursor.fetchone()

  cursor.execute(f"SELECT * FROM admin_info WHERE admin_id = '{user_id}'")
  admin = cursor.fetchone()


  if buyer:
    return User(buyer[0])
  elif seller:
    return User(seller[0])
  elif admin:
    return User(admin[0])
  return None
  



@login_manager.unauthorized_handler
def unauthorized():
  return redirect(url_for('auth_bp.login_page'))
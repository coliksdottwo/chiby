from flask import Flask
from chiby.auth import auth_bp
from chiby.buyer import buyer_bp
from models import login_manager
from chiby.seller import seller_bp
from chiby.admin import admin_bp

app = Flask(__name__)
app.secret_key = 'sikretlang'

app.register_blueprint(auth_bp)
app.register_blueprint(buyer_bp)
app.register_blueprint(seller_bp)
app.register_blueprint(admin_bp)

login_manager.init_app(app)

if __name__ == '__main__':
  app.run(debug=True)
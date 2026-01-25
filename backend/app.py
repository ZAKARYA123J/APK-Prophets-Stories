from flask import Flask
from flask_cors import CORS
from flask_jwt_extended import JWTManager
from config.database import db
from config.config import Config
from routes.prophets_routes import prophets_bp
from routes.auth_routes import auth_bp
from routes.favorites_routes import favorites_bp
import os


def create_app():
    app = Flask(__name__)
    app.config.from_object(Config)
    
    # Initialize extensions
    db.init_app(app)
    jwt = JWTManager(app)
    CORS(app)
    
    # Register blueprints
    app.register_blueprint(prophets_bp, url_prefix='/api/prophets')
    app.register_blueprint(auth_bp, url_prefix='/api/auth')
    app.register_blueprint(favorites_bp, url_prefix='/api/favorites')
    
    # Create tables
    with app.app_context():
        db.create_all()
        
    return app


if __name__ == '__main__':
    app = create_app()
    app.run(debug=True, host='0.0.0.0', port=int(os.environ.get('PORT', 5000)))
 from flask import Blueprint, request, jsonify
from models import Favorite, User, Story
from config.database import db
from flask_jwt_extended import jwt_required, get_jwt_identity
from sqlalchemy.exc import IntegrityError


favorites_bp = Blueprint('favorites', __name__)


@favorites_bp.route('/', methods=['GET'])
@jwt_required()
def get_user_favorites():
    try:
        current_user_id = get_jwt_identity()
        
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        
        favorites = Favorite.query.filter_by(user_id=current_user_id).paginate(
            page=page, per_page=per_page, error_out=False
        )
        
        return jsonify({
            'success': True,
            'data': [fav.to_dict() for fav in favorites.items],
            'pagination': {
                'page': page,
                'pages': favorites.pages,
                'total': favorites.total,
                'per_page': per_page
            }
        }), 200
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@favorites_bp.route('/', methods=['POST'])
@jwt_required()
def add_favorite():
    try:
        current_user_id = get_jwt_identity()
        data = request.get_json()
        
        # Check if favorite already exists
        existing_favorite = Favorite.query.filter_by(
            user_id=current_user_id,
            story_id=data['story_id']
        ).first()
        
        if existing_favorite:
            return jsonify({'success': False, 'message': 'Favorite already exists'}), 400
        
        favorite = Favorite(
            user_id=current_user_id,
            story_id=data['story_id']
        )
        
        db.session.add(favorite)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'data': favorite.to_dict(),
            'message': 'Favorite added successfully'
        }), 201
    except IntegrityError:
        db.session.rollback()
        return jsonify({'success': False, 'message': 'Invalid user or story ID'}), 400
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@favorites_bp.route('/<int:story_id>', methods=['DELETE'])
@jwt_required()
def remove_favorite(story_id):
    try:
        current_user_id = get_jwt_identity()
        
        favorite = Favorite.query.filter_by(
            user_id=current_user_id,
            story_id=story_id
        ).first()
        
        if not favorite:
            return jsonify({'success': False, 'message': 'Favorite not found'}), 404
        
        db.session.delete(favorite)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'message': 'Favorite removed successfully'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500
from flask import Blueprint, request, jsonify
from models import Prophet, Story
from config.database import db
from flask_jwt_extended import jwt_required
from sqlalchemy.exc import IntegrityError


prophets_bp = Blueprint('prophets', __name__)


@prophets_bp.route('/', methods=['GET'])
def get_prophets():
    try:
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        
        prophets = Prophet.query.paginate(
            page=page, per_page=per_page, error_out=False
        )
        
        return jsonify({
            'success': True,
            'data': [prophet.to_dict() for prophet in prophets.items],
            'pagination': {
                'page': page,
                'pages': prophets.pages,
                'total': prophets.total,
                'per_page': per_page
            }
        }), 200
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@prophets_bp.route('/<int:prophet_id>', methods=['GET'])
def get_prophet(prophet_id):
    try:
        prophet = Prophet.query.get_or_404(prophet_id)
        return jsonify({
            'success': True,
            'data': prophet.to_dict()
        }), 200
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@prophets_bp.route('/', methods=['POST'])
@jwt_required()
def create_prophet():
    try:
        data = request.get_json()
        
        prophet = Prophet(
            name_ar=data['name_ar'],
            name_fr=data['name_fr'],
            name_en=data['name_en'],
            short_description=data.get('short_description'),
            biography=data.get('biography'),
            order=data.get('order')
        )
        
        db.session.add(prophet)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'data': prophet.to_dict(),
            'message': 'Prophet created successfully'
        }), 201
    except IntegrityError:
        db.session.rollback()
        return jsonify({'success': False, 'message': 'Prophet already exists'}), 400
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@prophets_bp.route('/<int:prophet_id>', methods=['PUT'])
@jwt_required()
def update_prophet(prophet_id):
    try:
        data = request.get_json()
        prophet = Prophet.query.get_or_404(prophet_id)
        
        if 'name_ar' in data:
            prophet.name_ar = data['name_ar']
        if 'name_fr' in data:
            prophet.name_fr = data['name_fr']
        if 'name_en' in data:
            prophet.name_en = data['name_en']
        if 'short_description' in data:
            prophet.short_description = data['short_description']
        if 'biography' in data:
            prophet.biography = data['biography']
        if 'order' in data:
            prophet.order = data['order']
        if 'is_validated' in data:
            prophet.is_validated = data['is_validated']
        
        db.session.commit()
        
        return jsonify({
            'success': True,
            'data': prophet.to_dict(),
            'message': 'Prophet updated successfully'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@prophets_bp.route('/<int:prophet_id>', methods=['DELETE'])
@jwt_required()
def delete_prophet(prophet_id):
    try:
        prophet = Prophet.query.get_or_404(prophet_id)
        
        db.session.delete(prophet)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'message': 'Prophet deleted successfully'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@prophets_bp.route('/<int:prophet_id>/stories', methods=['GET'])
def get_prophet_stories(prophet_id):
    try:
        prophet = Prophet.query.get_or_404(prophet_id)
        
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        
        stories = Story.query.filter_by(prophet_id=prophet_id).paginate(
            page=page, per_page=per_page, error_out=False
        )
        
        return jsonify({
            'success': True,
            'data': [story.to_dict() for story in stories.items],
            'pagination': {
                'page': page,
                'pages': stories.pages,
                'total': stories.total,
                'per_page': per_page
            }
        }), 200
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500
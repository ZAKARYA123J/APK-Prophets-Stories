from flask import Blueprint, request, jsonify
from models import Story
from config.database import db
from flask_jwt_extended import jwt_required
from sqlalchemy.exc import IntegrityError


stories_bp = Blueprint('stories', __name__)


@stories_bp.route('/', methods=['GET'])
def get_stories():
    try:
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        language = request.args.get('language')
        
        query = Story.query
        if language:
            query = query.filter_by(language=language)
            
        stories = query.paginate(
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


@stories_bp.route('/<int:story_id>', methods=['GET'])
def get_story(story_id):
    try:
        story = Story.query.get_or_404(story_id)
        return jsonify({
            'success': True,
            'data': story.to_dict()
        }), 200
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@stories_bp.route('/', methods=['POST'])
@jwt_required()
def create_story():
    try:
        data = request.get_json()
        
        story = Story(
            title=data['title'],
            content=data['content'],
            language=data['language'],
            prophet_id=data['prophet_id'],
            validated_by_expert=data.get('validated_by_expert', False)
        )
        
        db.session.add(story)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'data': story.to_dict(),
            'message': 'Story created successfully'
        }), 201
    except IntegrityError:
        db.session.rollback()
        return jsonify({'success': False, 'message': 'Error creating story'}), 400
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@stories_bp.route('/<int:story_id>', methods=['PUT'])
@jwt_required()
def update_story(story_id):
    try:
        data = request.get_json()
        story = Story.query.get_or_404(story_id)
        
        if 'title' in data:
            story.title = data['title']
        if 'content' in data:
            story.content = data['content']
        if 'language' in data:
            story.language = data['language']
        if 'prophet_id' in data:
            story.prophet_id = data['prophet_id']
        if 'validated_by_expert' in data:
            story.validated_by_expert = data['validated_by_expert']
        
        db.session.commit()
        
        return jsonify({
            'success': True,
            'data': story.to_dict(),
            'message': 'Story updated successfully'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@stories_bp.route('/<int:story_id>', methods=['DELETE'])
@jwt_required()
def delete_story(story_id):
    try:
        story = Story.query.get_or_404(story_id)
        
        db.session.delete(story)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'message': 'Story deleted successfully'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500
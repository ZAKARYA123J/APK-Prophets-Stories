from flask import Blueprint, request, jsonify
from models import Verse
from config.database import db
from flask_jwt_extended import jwt_required
from sqlalchemy.exc import IntegrityError


verses_bp = Blueprint('verses', __name__)


@verses_bp.route('/', methods=['GET'])
def get_verses():
    try:
        page = request.args.get('page', 1, type=int)
        per_page = request.args.get('per_page', 10, type=int)
        language = request.args.get('language')
        surah_number = request.args.get('surah_number', type=int)
        story_id = request.args.get('story_id', type=int)
        
        query = Verse.query
        if language:
            query = query.filter_by(language=language)
        if surah_number:
            query = query.filter_by(surah_number=surah_number)
        if story_id:
            query = query.filter_by(story_id=story_id)
            
        verses = query.paginate(
            page=page, per_page=per_page, error_out=False
        )
        
        return jsonify({
            'success': True,
            'data': [verse.to_dict() for verse in verses.items],
            'pagination': {
                'page': page,
                'pages': verses.pages,
                'total': verses.total,
                'per_page': per_page
            }
        }), 200
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@verses_bp.route('/<int:verse_id>', methods=['GET'])
def get_verse(verse_id):
    try:
        verse = Verse.query.get_or_404(verse_id)
        return jsonify({
            'success': True,
            'data': verse.to_dict()
        }), 200
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@verses_bp.route('/', methods=['POST'])
@jwt_required()
def create_verse():
    try:
        data = request.get_json()
        
        verse = Verse(
            surah_number=data['surah_number'],
            ayah_number=data['ayah_number'],
            text_ar=data['text_ar'],
            text_translation=data['text_translation'],
            language=data['language'],
            audio_url=data.get('audio_url'),
            story_id=data['story_id'],
            prophet_id=data['prophet_id']
        )
        
        db.session.add(verse)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'data': verse.to_dict(),
            'message': 'Verse created successfully'
        }), 201
    except IntegrityError:
        db.session.rollback()
        return jsonify({'success': False, 'message': 'Error creating verse'}), 400
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@verses_bp.route('/<int:verse_id>', methods=['PUT'])
@jwt_required()
def update_verse(verse_id):
    try:
        data = request.get_json()
        verse = Verse.query.get_or_404(verse_id)
        
        if 'surah_number' in data:
            verse.surah_number = data['surah_number']
        if 'ayah_number' in data:
            verse.ayah_number = data['ayah_number']
        if 'text_ar' in data:
            verse.text_ar = data['text_ar']
        if 'text_translation' in data:
            verse.text_translation = data['text_translation']
        if 'language' in data:
            verse.language = data['language']
        if 'audio_url' in data:
            verse.audio_url = data['audio_url']
        if 'story_id' in data:
            verse.story_id = data['story_id']
        if 'prophet_id' in data:
            verse.prophet_id = data['prophet_id']
        
        db.session.commit()
        
        return jsonify({
            'success': True,
            'data': verse.to_dict(),
            'message': 'Verse updated successfully'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500


@verses_bp.route('/<int:verse_id>', methods=['DELETE'])
@jwt_required()
def delete_verse(verse_id):
    try:
        verse = Verse.query.get_or_404(verse_id)
        
        db.session.delete(verse)
        db.session.commit()
        
        return jsonify({
            'success': True,
            'message': 'Verse deleted successfully'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'success': False, 'message': str(e)}), 500
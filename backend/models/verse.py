from config.database import db
from datetime import datetime


class Verse(db.Model):
    __tablename__ = 'verses'

    id = db.Column(db.Integer, primary_key=True)
    surah_number = db.Column(db.Integer, nullable=False)
    verse_number = db.Column(db.Integer, nullable=False)
    content_arabic = db.Column(db.Text, nullable=False)
    content_translation = db.Column(db.Text, nullable=False)
    content_transliteration = db.Column(db.Text, nullable=True)
    audio_url = db.Column(db.String(500), nullable=True)  # URL to the audio file
    story_id = db.Column(db.Integer, db.ForeignKey('stories.id'), nullable=False)
    order_in_story = db.Column(db.Integer, nullable=False)  # Order of the verse within the story
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)

    def to_dict(self):
        return {
            'id': self.id,
            'surah_number': self.surah_number,
            'verse_number': self.verse_number,
            'content_arabic': self.content_arabic,
            'content_translation': self.content_translation,
            'content_transliteration': self.content_transliteration,
            'audio_url': self.audio_url,
            'story_id': self.story_id,
            'order_in_story': self.order_in_story,
            'created_at': self.created_at.isoformat(),
            'updated_at': self.updated_at.isoformat()
        }
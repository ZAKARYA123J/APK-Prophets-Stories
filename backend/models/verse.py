from config.database import db
from datetime import datetime


class Verse(db.Model):
    __tablename__ = 'verses'

    id = db.Column(db.Integer, primary_key=True)
    surah_number = db.Column(db.Integer, nullable=False)
    verse_number = db.Column(db.Integer, nullable=False)
    content_ar = db.Column(db.Text, nullable=False)
    content_fr = db.Column(db.Text, nullable=False)
    content_en = db.Column(db.Text, nullable=False)
    audio_url = db.Column(db.String(500), nullable=True)
    story_id = db.Column(db.Integer, db.ForeignKey('stories.id'), nullable=False)
    order_in_story = db.Column(db.Integer, nullable=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)

    def to_dict(self):
        return {
            'id': self.id,
            'surah_number': self.surah_number,
            'verse_number': self.verse_number,
            'content_ar': self.content_ar,
            'content_fr': self.content_fr,
            'content_en': self.content_en,
            'audio_url': self.audio_url,
            'story_id': self.story_id,
            'order_in_story': self.order_in_story,
            'created_at': self.created_at.isoformat()
        }
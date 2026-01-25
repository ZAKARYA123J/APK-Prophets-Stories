from config.database import db
from datetime import datetime


class Verse(db.Model):
    __tablename__ = 'verses'

    id = db.Column(db.Integer, primary_key=True)
    surah_number = db.Column(db.Integer, nullable=False)
    ayah_number = db.Column(db.Integer, nullable=False)  # Changed from verse_number to ayah_number
    text_ar = db.Column(db.Text, nullable=False)
    text_translation = db.Column(db.Text, nullable=False)
    language = db.Column(db.String(10), nullable=False)  # AR / FR / EN
    audio_url = db.Column(db.String(500), nullable=True)
    story_id = db.Column(db.Integer, db.ForeignKey('stories.id'), nullable=False)
    prophet_id = db.Column(db.Integer, db.ForeignKey('prophets.id'), nullable=False)  # Added prophet_id
    created_at = db.Column(db.DateTime, default=datetime.utcnow)

    def to_dict(self):
        return {
            'id': self.id,
            'surah_number': self.surah_number,
            'ayah_number': self.ayah_number,
            'text_ar': self.text_ar,
            'text_translation': self.text_translation,
            'language': self.language,
            'audio_url': self.audio_url,
            'story_id': self.story_id,
            'prophet_id': self.prophet_id,
            'created_at': self.created_at.isoformat()
        }
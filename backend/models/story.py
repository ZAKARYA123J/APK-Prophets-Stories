from config.database import db
from datetime import datetime


class Story(db.Model):
    __tablename__ = 'stories'

    id = db.Column(db.Integer, primary_key=True)
    title_ar = db.Column(db.String(200), nullable=False)
    title_fr = db.Column(db.String(200), nullable=False)
    title_en = db.Column(db.String(200), nullable=False)
    content_ar = db.Column(db.Text, nullable=False)
    content_fr = db.Column(db.Text, nullable=False)
    content_en = db.Column(db.Text, nullable=False)
    prophet_id = db.Column(db.Integer, db.ForeignKey('prophets.id'), nullable=False)
    order_number = db.Column(db.Integer, nullable=True)
    is_featured = db.Column(db.Boolean, default=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    
    verses = db.relationship('Verse', backref='story', lazy=True, cascade='all, delete-orphan')
    favorites = db.relationship('Favorite', backref='story', lazy=True, cascade='all, delete-orphan')

    def to_dict(self):
        return {
            'id': self.id,
            'title_ar': self.title_ar,
            'title_fr': self.title_fr,
            'title_en': self.title_en,
            'content_ar': self.content_ar,
            'content_fr': self.content_fr,
            'content_en': self.content_en,
            'prophet_id': self.prophet_id,
            'order_number': self.order_number,
            'is_featured': self.is_featured,
            'created_at': self.created_at.isoformat(),
            'verses_count': len(self.verses),
            'prophet': self.prophet.to_dict() if self.prophet else None
        }
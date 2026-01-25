from config.database import db
from datetime import datetime


class Story(db.Model):
    __tablename__ = 'stories'

    id = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(200), nullable=False)
    arabic_title = db.Column(db.String(200), nullable=True)
    content = db.Column(db.Text, nullable=False)
    arabic_content = db.Column(db.Text, nullable=True)
    prophet_id = db.Column(db.Integer, db.ForeignKey('prophets.id'), nullable=False)
    order_number = db.Column(db.Integer, nullable=True)  # Order of the story for this prophet
    is_featured = db.Column(db.Boolean, default=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    # Relationships
    verses = db.relationship('Verse', backref='story', lazy=True, cascade='all, delete-orphan')
    favorites = db.relationship('Favorite', backref='story', lazy=True, cascade='all, delete-orphan')

    def to_dict(self):
        return {
            'id': self.id,
            'title': self.title,
            'arabic_title': self.arabic_title,
            'content': self.content,
            'arabic_content': self.arabic_content,
            'prophet_id': self.prophet_id,
            'order_number': self.order_number,
            'is_featured': self.is_featured,
            'created_at': self.created_at.isoformat(),
            'updated_at': self.updated_at.isoformat(),
            'verses_count': len(self.verses),
            'prophet': self.prophet.to_dict() if self.prophet else None
        }
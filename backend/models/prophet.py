from config.database import db
from datetime import datetime


class Prophet(db.Model):
    __tablename__ = 'prophets'

    id = db.Column(db.Integer, primary_key=True)
    name_ar = db.Column(db.String(100), nullable=False)
    name_fr = db.Column(db.String(100), nullable=False)
    name_en = db.Column(db.String(100), nullable=False)
    short_description = db.Column(db.Text, nullable=True)
    biography = db.Column(db.Text, nullable=True)
    order = db.Column(db.Integer, nullable=True)
    is_validated = db.Column(db.Boolean, default=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    
    stories = db.relationship('Story', backref='prophet', lazy=True, cascade='all, delete-orphan')

    def to_dict(self):
        return {
            'id': self.id,
            'name_ar': self.name_ar,
            'name_fr': self.name_fr,
            'name_en': self.name_en,
            'short_description': self.short_description,
            'biography': self.biography,
            'order': self.order,
            'is_validated': self.is_validated,
            'created_at': self.created_at.isoformat(),
            'stories_count': len(self.stories)
        }
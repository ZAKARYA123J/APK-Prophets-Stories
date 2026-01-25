from config.database import db
from datetime import datetime


class Prophet(db.Model):
    __tablename__ = 'prophets'

    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)
    arabic_name = db.Column(db.String(100), nullable=True)
    title = db.Column(db.String(200), nullable=True)
    description = db.Column(db.Text, nullable=True)
    birth_year = db.Column(db.Integer, nullable=True)  # Approximate year
    death_year = db.Column(db.Integer, nullable=True)  # Approximate year
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    # Relationships
    stories = db.relationship('Story', backref='prophet', lazy=True, cascade='all, delete-orphan')

    def to_dict(self):
        return {
            'id': self.id,
            'name': self.name,
            'arabic_name': self.arabic_name,
            'title': self.title,
            'description': self.description,
            'birth_year': self.birth_year,
            'death_year': self.death_year,
            'created_at': self.created_at.isoformat(),
            'updated_at': self.updated_at.isoformat(),
            'stories_count': len(self.stories)
        }
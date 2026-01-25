from config.database import db
from datetime import datetime


class Story(db.Model):
    __tablename__ = 'stories'

    id = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(200), nullable=False)
    content = db.Column(db.Text, nullable=False)
    language = db.Column(db.String(10), nullable=False)  # AR / FR / EN
    prophet_id = db.Column(db.Integer, db.ForeignKey('prophets.id'), nullable=False)
    validated_by_expert = db.Column(db.Boolean, default=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    
    verses = db.relationship('Verse', backref='story', lazy=True, cascade='all, delete-orphan')
    favorites = db.relationship('Favorite', backref='story', lazy=True, cascade='all, delete-orphan')

    def to_dict(self):
        return {
            'id': self.id,
            'title': self.title,
            'content': self.content,
            'language': self.language,
            'prophet_id': self.prophet_id,
            'validated_by_expert': self.validated_by_expert,
            'created_at': self.created_at.isoformat(),
            'verses_count': len(self.verses),
            'prophet': self.prophet.to_dict() if self.prophet else None
        }
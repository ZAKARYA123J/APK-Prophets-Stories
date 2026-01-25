import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY') or 'a-hard-secret-key-for-jwt'
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL') or 'sqlite:///prophets_stories.db'
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    JWT_SECRET_KEY = os.environ.get('JWT_SECRET_KEY') or 'jwt-secret-string'
    JWT_ACCESS_TOKEN_EXPIRES = 3600  # 1 hour
    AUDIO_API_KEY = os.environ.get('AUDIO_API_KEY')  # For TTS services
    AUDIO_BASE_URL = os.environ.get('AUDIO_BASE_URL', 'https://api.tts-service.com/v1')
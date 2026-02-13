# Prophets Stories Backend

## Database Configuration

This project uses PostgreSQL as the primary database with SQLite fallback for development.

### PostgreSQL Setup (Production)
```sql
CREATE DATABASE prophets_stories;
CREATE USER postgres WITH PASSWORD 'root123';
GRANT ALL PRIVILEGES ON DATABASE prophets_stories TO postgres;
```

### Environment Variables
- Set `DJANGO_ENV=production` to use PostgreSQL
- Leave unset or use any other value for SQLite development fallback

### Connection Details
- **Host**: localhost
- **Port**: 5432
- **Database**: prophets_stories
- **Username**: postgres
- **Password**: root123

## API Endpoints

### Authentication
- `POST /api/register/` - User registration with OTP
- `POST /api/verify-otp/` - Email verification
- `POST /api/token/` - JWT token generation
- `POST /api/token/refresh/` - Refresh access token

### Content
- `GET /api/prophets/` - List prophets
- `GET /api/stories/` - List stories
- `GET /api/quizzes/` - List quizzes
- `GET /api/story-verses/` - List Quran verses

### User Features
- `POST /api/favorites/` - Add favorite (JWT required)
- `DELETE /api/favorites/{id}/` - Remove favorite (JWT required)
- `GET /api/favorites/user/` - Get user favorites (JWT required)
- `POST /api/quizzes/submit/` - Submit quiz (JWT required)

## JWT Authentication
- Access token lifetime: 60 minutes
- Refresh token lifetime: 7 days
- Auth header: `Bearer <token>`

## Requirements
- Python 3.8+
- Django 4.2+
- PostgreSQL (optional, SQLite fallback available)

## Setup
```bash
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

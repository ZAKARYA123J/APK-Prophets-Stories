# Prophets Stories Django Backend

This is the Django backend for the Prophets Stories application, focusing on stories of the prophets with multilingual support and integration with relevant Quran verses.

## Project Structure

- `prophets_project/` - Main Django project
- `prophets_app/` - Django app containing the core functionality
  - `models.py` - Data models for Prophets, Stories, StoryVerses, and Favorites
  - `views.py` - API views for all endpoints
  - `serializers.py` - Django REST Framework serializers
  - `urls.py` - URL routing
  - `admin.py` - Admin interface configurations
  - `migrations/` - Database migration files

## Models

### Prophet
- Name in Arabic, French, and English
- Biography and order information
- Validation status for content authenticity

### Story
- Title and content of the story
- Language specification (AR/FR/EN)
- Link to the relevant prophet
- Validation status

### StoryVerse
- Quran verses related to specific stories
- Surah and ayah numbers
- Arabic text and translations
- Audio support for recitation

### Favorite
- User favorite stories functionality
- Links users to their favorite stories

## API Endpoints

- `/api/prophets/` - Manage prophets
- `/api/stories/` - Manage stories linked to prophets
- `/api/story-verses/` - Manage Quran verses linked to specific stories
- `/api/favorites/` - User favorite functionality

## Features

1. **Multilingual Support**: Full support for Arabic, French, and English
2. **Content Validation**: System to ensure authentic and reliable content
3. **User Engagement**: Favorites system for personalized experience
4. **Flexible Linking**: Quran verses linked to relevant stories
5. **Admin Interface**: Complete admin panel for content management
6. **RESTful API**: Clean API endpoints for frontend integration

## Installation

1. Install dependencies:
   ```
   pip install -r requirements.txt
   ```

2. Run migrations:
   ```
   python manage.py migrate
   ```

3. Create a superuser:
   ```
   python manage.py createsuperuser
   ```

4. Start the development server:
   ```
   python manage.py runserver
   ```

The application will be available at `http://127.0.0.1:8000/` with the API at `http://127.0.0.1:8000/api/` and admin interface at `http://127.0.0.1:8000/admin/`.
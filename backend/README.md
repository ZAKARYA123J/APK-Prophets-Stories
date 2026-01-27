# Prophets Stories Django Backend

This is the Django backend for the Prophets Stories application, focusing on stories of the prophets with multilingual support, integration with relevant Quran verses, and gamification through quizzes.

## Project Structure

- `prophets_project/` - Main Django project
- `prophets_app/` - Django app containing the core functionality
  - `models.py` - Data models for Prophets, Stories, StoryVerses, Quizzes, and Favorites
  - `views.py` - API views for all endpoints
  - `serializers.py` - Django REST Framework serializers
  - `urls.py` - URL routing
  - `admin.py` - Admin interface configurations
  - `migrations/` - Database migration files

## Database Configuration

The application is configured to use MySQL database with the following settings:
- **Database Name**: `prophets_stories`
- **Username**: `root`
- **Password**: `root123`
- **Host**: `localhost`
- **Port**: `3306`

### Database Setup

1. **Create the database**:
   ```sql
   CREATE DATABASE prophets_stories CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. **Install MySQL client for Python**:
   ```bash
   pip install mysqlclient
   ```

3. **Run migrations**:
   ```bash
   python manage.py migrate
   ```

4. **Create a superuser**:
   ```bash
   python manage.py createsuperuser
   ```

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

### Quiz
- Interactive quizzes to test user comprehension
- Linked to specific stories
- Multiple question types (Multiple Choice, True/False, Short Answer)

### QuizQuestion
- Individual questions for quizzes
- Question type specification
- Points system for scoring
- Explanations for learning

### QuizChoice
- Multiple choice options for quiz questions
- Correct answer marking

### UserQuizAttempt
- Tracks user quiz attempts and scores
- Time tracking functionality
- Performance analytics

### UserAnswer
- Individual user answers to quiz questions
- Answer correctness tracking

### Favorite
- User favorite stories functionality
- Links users to their favorite stories

## API Endpoints

- `/api/prophets/` - Manage prophets
- `/api/stories/` - Manage stories linked to prophets
- `/api/story-verses/` - Manage Quran verses linked to specific stories
- `/api/quizzes/` - Manage quizzes for stories
- `/api/quizzes/submit/` - Submit quiz answers and get results
- `/api/favorites/` - User favorite functionality

## Features

1. **Multilingual Support**: Full support for Arabic, French, and English
2. **Content Validation**: System to ensure authentic and reliable content
3. **User Engagement**: Favorites system for personalized experience
4. **Flexible Linking**: Quran verses linked to relevant stories
5. **Gamification**: Interactive quizzes with multiple question types
6. **Learning Analytics**: Track user progress and performance
7. **Admin Interface**: Complete admin panel for content management
8. **RESTful API**: Clean API endpoints for frontend integration

## Installation

1. Install dependencies:
   ```
   pip install -r requirements.txt
   ```

2. Create the MySQL database:
   ```sql
   CREATE DATABASE prophets_stories CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

3. Run migrations:
   ```
   python manage.py migrate
   ```

4. Create a superuser:
   ```
   python manage.py createsuperuser
   ```

5. Start the development server:
   ```
   python manage.py runserver
   ```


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

This project uses PostgreSQL as the database backend. Here's the configuration:

- **Engine**: PostgreSQL
- **Name**: prophets_stories
- **User**: root  <!-- Updated to match project requirements -->
- **Password**: root123
- **Host**: localhost
- **Port**: 5432

### Prerequisites

Make sure you have PostgreSQL installed and running on your system. You'll need to create the database before running migrations:

```bash
# Connect to PostgreSQL as superuser
sudo -u postgres psql

# Create the database
CREATE DATABASE prophets_stories;

# Create a user (optional, you can use the default postgres user)
CREATE USER root WITH PASSWORD 'root123';  <!-- Updated to match project requirements -->

# Grant privileges
GRANT ALL PRIVILEGES ON DATABASE prophets_stories TO root;  <!-- Updated to match project requirements -->

# Exit PostgreSQL
\q
```

### Running Migrations

After setting up the database, run the migrations:

```bash
python manage.py makemigrations
python manage.py migrate
```

### Creating a Superuser

Create an admin user to access the Django admin panel:

```bash
python manage.py createsuperuser
```

## API Documentation (Swagger)

The API includes comprehensive Swagger documentation using drf-spectacular. The following endpoints are available for API testing:

- **Swagger UI**: `http://localhost:8000/api/schema/swagger-ui/`
- **Redoc Documentation**: `http://localhost:8000/api/schema/redoc/`
- **Raw Schema**: `http://localhost:8000/api/schema/`

### Available Swagger Endpoints

- **Prophet Management**: All endpoints for prophets CRUD operations
- **Story Management**: All endpoints for stories CRUD operations
- **Story Verse Management**: Endpoints for Quran verses linked to stories
- **Quiz Management**: Endpoints for creating and managing quizzes
- **Quiz Submission**: Endpoint for submitting quiz answers and getting results
- **User Registration**: Endpoint for user registration with OTP verification
- **OTP Verification**: Endpoint for verifying user email with OTP
- **User Favorites**: Endpoints for managing user favorites (authenticated)

### Testing with Swagger

1. Start the server:
   ```bash
   python manage.py runserver
   ```

2. Navigate to Swagger UI:
   - Open your browser and go to `http://localhost:8000/api/schema/swagger-ui/`

3. Test the endpoints:
   - Use the "Try it out" feature for each endpoint
   - Authentication endpoints will require a login session
   - Create data using POST endpoints to test other features

## User Registration and OTP Verification

The system includes anti-spam protection through email verification using OTP (One-Time Password):

### Registration Process
1. **Register User**: Send user details to `/api/register/`
2. **Receive OTP**: System sends 6-digit OTP to user's email
3. **Verify OTP**: Send email and OTP to `/api/verify-otp/`
4. **Account Active**: User can now log in after successful verification

### Endpoints
- `POST /api/register/` - Register new user (inactive until email verification)
- `POST /api/verify-otp/` - Verify email with OTP code
- `POST /api/resend-otp/` - Resend OTP to user's email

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

### OTPVerification
- Stores OTP codes for email verification
- Tracks verification status
- Expires after 10 minutes

## API Endpoints

- `/api/prophets/` - Manage prophets
- `/api/stories/` - Manage stories linked to prophets
- `/api/story-verses/` - Manage Quran verses linked to specific stories
- `/api/quizzes/` - Manage quizzes for stories
- `/api/quizzes/submit/` - Submit quiz answers and get results
- `/api/favorites/` - User favorite functionality
- `/api/register/` - User registration with email verification
- `/api/verify-otp/` - Verify user email with OTP
- `/api/resend-otp/` - Resend OTP to user email

## Features

1. **Multilingual Support**: Full support for Arabic, French, and English
2. **Content Validation**: System to ensure authentic and reliable content
3. **User Engagement**: Favorites system for personalized experience
4. **Flexible Linking**: Quran verses linked to relevant stories
5. **Gamification**: Interactive quizzes with multiple question types
6. **Learning Analytics**: Track user progress and performance
7. **Anti-Spam Protection**: OTP-based email verification for user registration
8. **Admin Interface**: Complete admin panel for content management
9. **RESTful API**: Clean API endpoints for frontend integration
10. **API Documentation**: Swagger UI and ReDoc documentation
11. **Interactive Testing**: Try endpoints directly in Swagger UI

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

The application will be available at `http://127.0.0.1:8000/` with the API at `http://127.0.0.1:8000/api/`, admin interface at `http://127.0.0.1:8000/admin/`, and Swagger documentation at `http://127.0.0.1:8000/api/schema/swagger-ui/`.

## Quiz Implementation Details

The quiz system supports:
- **Multiple Question Types**: Multiple choice, true/false, and short answer questions
- **Scoring System**: Points-based scoring with percentage calculations
- **Answer Validation**: Automatic checking of user answers
- **Learning Feedback**: Explanations provided for each question
- **User Progress Tracking**: Complete history of user quiz attempts
- **Performance Analytics**: Score tracking and time measurements

This implementation fully addresses the gamification requirements mentioned in your project documentation, providing an engaging way for users to test their understanding of the prophets' stories.

## OTP Email Verification

The system implements OTP (One-Time Password) email verification for anti-spam protection:
- Upon registration, users receive a 6-digit OTP code via email
- Users must verify their email by providing the OTP
- Accounts remain inactive until email verification is completed
- OTP codes expire after 10 minutes for security
- Users can request a new OTP if needed
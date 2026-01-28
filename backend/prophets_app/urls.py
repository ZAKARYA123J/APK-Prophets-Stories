from django.urls import path
from .views import ProphetView, StoryView, StoryVerseView, QuizView, submit_quiz, add_favorite, remove_favorite, get_user_favorites, register_user, verify_otp, resend_otp

urlpatterns = [
    # Prophet URLs
    path('prophets/', ProphetView.as_view(), name='prophets-list'),
    path('prophets/<int:prophet_id>/', ProphetView.as_view(), name='prophet-detail'),
    
    # Story URLs
    path('stories/', StoryView.as_view(), name='stories-list'),
    path('stories/<int:story_id>/', StoryView.as_view(), name='story-detail'),
    
    # Quiz URLs
    path('quizzes/', QuizView.as_view(), name='quizzes-list'),
    path('quizzes/<int:quiz_id>/', QuizView.as_view(), name='quiz-detail'),
    path('quizzes/submit/', submit_quiz, name='submit-quiz'),
    
    # Story Verse URLs (Quran verses linked to stories)
    path('story-verses/', StoryVerseView.as_view(), name='story-verses-list'),
    path('story-verses/<int:verse_id>/', StoryVerseView.as_view(), name='story-verse-detail'),
    
    # Favorite URLs
    path('favorites/', add_favorite, name='add-favorite'),
    path('favorites/<int:story_id>/', remove_favorite, name='remove-favorite'),
    path('favorites/user/', get_user_favorites, name='user-favorites'),
    
    # User Registration and OTP URLs
    path('register/', register_user, name='register-user'),
    path('verify-otp/', verify_otp, name='verify-otp'),
    path('resend-otp/', resend_otp, name='resend-otp'),
]
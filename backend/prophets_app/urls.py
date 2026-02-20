from django.urls import path
from .views import (
    ProphetView, StoryView, StoryVerseView, QuizView,
    submit_quiz, add_favorite, remove_favorite, get_user_favorites,
    register_user, verify_otp, resend_otp, login_user, logout_user,
    get_statistics, user_profile,
    password_reset, password_reset_confirm,
    preferences_view, chapters_list, chapter_detail,
    progress_view, gamification_view, earn_xp_view,
    wallet_view, gems_transactions_view,
    iap_purchase_view, iap_orders_view,
    chat_post_view, chat_history_view, chat_sessions_view,
    subscription_view, family_view, family_add_child_view, paths_view
)

urlpatterns = [
    path('prophets/', ProphetView.as_view(), name='prophets-list'),
    path('prophets/<int:prophet_id>/', ProphetView.as_view(), name='prophet-detail'),
    
    path('stories/', StoryView.as_view(), name='stories-list'),
    path('stories/<int:story_id>/', StoryView.as_view(), name='story-detail'),
    
    path('quizzes/', QuizView.as_view(), name='quizzes-list'),
    path('quizzes/<int:quiz_id>/', QuizView.as_view(), name='quiz-detail'),
    path('quizzes/submit/', submit_quiz, name='submit-quiz'),
    
    path('story-verses/', StoryVerseView.as_view(), name='story-verses-list'),
    path('story-verses/<int:verse_id>/', StoryVerseView.as_view(), name='story-verse-detail'),
    
    path('favorites/', add_favorite, name='add-favorite'),
    path('favorites/<int:story_id>/', remove_favorite, name='remove-favorite'),
    path('favorites/user/', get_user_favorites, name='user-favorites'),
    
    path('register/', register_user, name='register-user'),
    path('verify-otp/', verify_otp, name='verify-otp'),
    path('resend-otp/', resend_otp, name='resend-otp'),
    
    path('login/', login_user, name='login-user'),
    path('logout/', logout_user, name='logout-user'),
    
    path('statistics/', get_statistics, name='get-statistics'),
    path('profile/', user_profile, name='get-profile'),
    path('profile/update/', user_profile, name='update-profile'),

    path('password-reset/', password_reset, name='password-reset'),
    path('password-reset-confirm/', password_reset_confirm, name='password-reset-confirm'),
    path('preferences/', preferences_view, name='preferences'),

    path('chapters/', chapters_list, name='chapters-list'),
    path('chapters/<int:pk>/', chapter_detail, name='chapter-detail'),

    path('progress/', progress_view, name='progress'),
    path('gamification/', gamification_view, name='gamification'),
    path('gamification/earnxp/', earn_xp_view, name='earn-xp'),

    path('wallet/', wallet_view, name='wallet'),
    path('gems/transactions/', gems_transactions_view, name='gems-transactions'),

    path('iap/purchase/', iap_purchase_view, name='iap-purchase'),
    path('iap/orders/', iap_orders_view, name='iap-orders'),

    path('chat/', chat_post_view, name='chat-post'),
    path('chat/history/', chat_history_view, name='chat-history'),
    path('chat/sessions/', chat_sessions_view, name='chat-sessions'),

    path('subscription/', subscription_view, name='subscription'),
    path('family/', family_view, name='family'),
    path('family/add-child/', family_add_child_view, name='family-add-child'),

    path('paths/', paths_view, name='paths'),
]
from django.contrib import admin
from .models import Prophet, Story, StoryVerse, Quiz, QuizQuestion, QuizChoice, UserQuizAttempt, UserAnswer, Favorite, OTPVerification


@admin.register(Prophet)
class ProphetAdmin(admin.ModelAdmin):
    list_display = ('name_en', 'name_ar', 'name_fr', 'order', 'is_validated', 'created_at')
    list_filter = ('is_validated', 'created_at')
    search_fields = ('name_ar', 'name_fr', 'name_en', 'biography')
    ordering = ('order', 'name_en')


@admin.register(Story)
class StoryAdmin(admin.ModelAdmin):
    list_display = ('title', 'prophet', 'language', 'validated_by_expert', 'created_at')
    list_filter = ('language', 'validated_by_expert', 'created_at', 'prophet')
    search_fields = ('title', 'content')
    ordering = ('-created_at',)


@admin.register(Quiz)
class QuizAdmin(admin.ModelAdmin):
    list_display = ('title', 'story', 'language', 'created_at')
    list_filter = ('language', 'created_at', 'story')
    search_fields = ('title', 'description')
    ordering = ('-created_at',)


@admin.register(QuizQuestion)
class QuizQuestionAdmin(admin.ModelAdmin):
    list_display = ('question_text', 'quiz', 'question_type', 'points', 'created_at')
    list_filter = ('question_type', 'quiz', 'created_at')
    search_fields = ('question_text', 'explanation')
    ordering = ('quiz', 'id')


@admin.register(QuizChoice)
class QuizChoiceAdmin(admin.ModelAdmin):
    list_display = ('choice_text', 'question', 'is_correct', 'created_at')
    list_filter = ('is_correct', 'question', 'created_at')
    search_fields = ('choice_text',)
    ordering = ('question', 'id')


@admin.register(UserQuizAttempt)
class UserQuizAttemptAdmin(admin.ModelAdmin):
    list_display = ('user', 'quiz', 'score', 'total_points', 'completed_at')
    list_filter = ('quiz', 'completed_at', 'user')
    search_fields = ('user__username', 'quiz__title')
    ordering = ('-completed_at',)


@admin.register(UserAnswer)
class UserAnswerAdmin(admin.ModelAdmin):
    list_display = ('attempt', 'question', 'user_answer', 'is_correct', 'created_at')
    list_filter = ('is_correct', 'attempt', 'created_at')
    search_fields = ('user_answer',)
    ordering = ('-created_at',)


@admin.register(StoryVerse)
class StoryVerseAdmin(admin.ModelAdmin):
    list_display = ('surah_number', 'ayah_number', 'story', 'language', 'created_at')
    list_filter = ('language', 'surah_number', 'created_at', 'story')
    search_fields = ('text_ar', 'text_translation')
    ordering = ('surah_number', 'ayah_number')


@admin.register(Favorite)
class FavoriteAdmin(admin.ModelAdmin):
    list_display = ('user', 'story', 'created_at')
    list_filter = ('created_at', 'user')
    search_fields = ('user__username', 'story__title')
    ordering = ('-created_at',)


@admin.register(OTPVerification)
class OTPVerificationAdmin(admin.ModelAdmin):
    list_display = ('email', 'otp_code', 'created_at', 'is_verified', 'is_expired')
    list_filter = ('is_verified', 'created_at')
    search_fields = ('email', 'otp_code')
    ordering = ('-created_at',)
    readonly_fields = ('created_at', 'is_expired')
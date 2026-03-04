from rest_framework import serializers
from django.contrib.auth.password_validation import validate_password
from .models import Prophet, Story, StoryVerse, Quiz, QuizQuestion, QuizChoice, UserQuizAttempt, UserAnswer, Favorite, OTPVerification, UserProfile, UserPreference, Chapter, UserProgress, Badge, UserBadge, Purchase, ChatMessage, Subscription, FamilyMember, Leaderboard, FriendInvitation, CalendarEvent, Notification, AudioStory, Path
from django.contrib.auth.models import User


class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ['id', 'username', 'email', 'first_name', 'last_name']


class ProphetSerializer(serializers.ModelSerializer):
    class Meta:
        model = Prophet
        fields = ['id', 'name_ar', 'name_fr', 'name_en', 'short_description', 'biography', 'order', 'is_validated', 'created_at']


class StorySerializer(serializers.ModelSerializer):
    prophet_name = serializers.CharField(source='prophet.name_en', read_only=True)
    prophet_id = serializers.IntegerField(source='prophet.id', read_only=True)
    
    class Meta:
        model = Story
        fields = ['id', 'title', 'content', 'language', 'prophet_id', 'prophet_name', 'validated_by_expert', 'created_at', 'audio_url']


class StoryVerseSerializer(serializers.ModelSerializer):
    story_title = serializers.CharField(source='story.title', read_only=True)
    story_id = serializers.IntegerField(source='story.id', read_only=True)
    
    class Meta:
        model = StoryVerse
        fields = ['id', 'surah_number', 'ayah_number', 'text_ar', 'text_translation', 'language', 'audio_url', 'story_id', 'story_title', 'created_at']


class QuizChoiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = QuizChoice
        fields = ['id', 'choice_text', 'is_correct']


class QuizQuestionSerializer(serializers.ModelSerializer):
    choices = QuizChoiceSerializer(many=True, read_only=True)
    
    class Meta:
        model = QuizQuestion
        fields = ['id', 'question_text', 'question_type', 'correct_answer', 'explanation', 'points', 'choices']


class QuizSerializer(serializers.ModelSerializer):
    story_title = serializers.CharField(source='story.title', read_only=True)
    story_id = serializers.IntegerField(source='story.id', read_only=True)
    questions = QuizQuestionSerializer(many=True, read_only=True)
    
    class Meta:
        model = Quiz
        fields = ['id', 'title', 'description', 'language', 'story_id', 'story_title', 'created_at', 'questions']


class FavoriteSerializer(serializers.ModelSerializer):
    story = StorySerializer(read_only=True)
    story_id = serializers.IntegerField(write_only=True)
    
    class Meta:
        model = Favorite
        fields = ['id', 'story_id', 'story', 'created_at']


class OTPVerificationSerializer(serializers.ModelSerializer):
    class Meta:
        model = OTPVerification
        fields = ['id', 'email', 'otp_code', 'created_at', 'is_verified']


class UserProfileSerializer(serializers.ModelSerializer):
    class Meta:
        model = UserProfile
        fields = ['id', 'bio', 'avatar_url', 'xp_points', 'level', 'gems', 'streak_days', 'last_active', 'created_at', 'is_premium', 'premium_expiry']


class ChapterSerializer(serializers.ModelSerializer):
    class Meta:
        model = Chapter
        fields = ['id', 'title', 'description', 'order', 'is_unlocked', 'required_level', 'gems_reward', 'xp_reward', 'created_at']


class UserProgressSerializer(serializers.ModelSerializer):
    chapter = ChapterSerializer(read_only=True)
    
    class Meta:
        model = UserProgress
        fields = ['id', 'chapter', 'stories_completed', 'quizzes_completed', 'total_xp_earned', 'gems_earned', 'completed_at', 'created_at']


class BadgeSerializer(serializers.ModelSerializer):
    class Meta:
        model = Badge
        fields = ['id', 'name', 'description', 'icon_url', 'xp_reward', 'gems_reward', 'condition_type', 'condition_value', 'created_at']


class UserBadgeSerializer(serializers.ModelSerializer):
    badge = BadgeSerializer(read_only=True)
    
    class Meta:
        model = UserBadge
        fields = ['id', 'badge', 'earned_at']


class PurchaseSerializer(serializers.ModelSerializer):
    class Meta:
        model = Purchase
        fields = ['id', 'item_name', 'item_type', 'gems_cost', 'purchased_at', 'transaction_id']


class ChatMessageSerializer(serializers.ModelSerializer):
    class Meta:
        model = ChatMessage
        fields = ['id', 'message', 'response', 'created_at']


class SubscriptionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Subscription
        fields = ['id', 'plan_type', 'start_date', 'end_date', 'is_active', 'gems_bonus', 'created_at', 'payment_method']


class FamilyMemberSerializer(serializers.ModelSerializer):
    member_username = serializers.CharField(source='member.username', read_only=True)
    
    class Meta:
        model = FamilyMember
        fields = ['id', 'member_username', 'relationship', 'created_at']


class LeaderboardSerializer(serializers.ModelSerializer):
    username = serializers.CharField(source='user.username', read_only=True)
    
    class Meta:
        model = Leaderboard
        fields = ['id', 'username', 'total_xp', 'level', 'stories_read', 'quizzes_completed', 'last_updated']


class FriendInvitationSerializer(serializers.ModelSerializer):
    class Meta:
        model = FriendInvitation
        fields = ['id', 'invitee_email', 'invitee_username', 'is_accepted', 'created_at', 'accepted_at']


class CalendarEventSerializer(serializers.ModelSerializer):
    class Meta:
        model = CalendarEvent
        fields = ['id', 'title', 'description', 'event_date', 'is_recurring', 'recurrence_pattern', 'created_at']


class NotificationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Notification
        fields = ['id', 'title', 'message', 'is_read', 'notification_type', 'created_at', 'read_at']


class AudioStorySerializer(serializers.ModelSerializer):
    story_title = serializers.CharField(source='story.title', read_only=True)
    
    class Meta:
        model = AudioStory
        fields = ['id', 'story_title', 'audio_url', 'duration', 'narrator', 'language', 'created_at']


class RegisterSerializer(serializers.Serializer):
    username = serializers.CharField(max_length=150)
    email = serializers.EmailField()
    password = serializers.CharField(write_only=True, min_length=8)
    confirm_password = serializers.CharField(write_only=True, min_length=8)
    first_name = serializers.CharField(max_length=150, required=False, allow_blank=True)
    last_name = serializers.CharField(max_length=150, required=False, allow_blank=True)

    def validate_password(self, value):
        validate_password(value)
        return value

    def validate(self, attrs):
        if attrs['password'] != attrs['confirm_password']:
            raise serializers.ValidationError({'confirm_password': 'Les mots de passe ne correspondent pas.'})
        return attrs


class VerifyOTPSerializer(serializers.Serializer):
    email = serializers.EmailField()
    otp_code = serializers.CharField(max_length=6)


class LoginSerializer(serializers.Serializer):
    username = serializers.CharField()
    password = serializers.CharField()


class SubmitQuizSerializer(serializers.Serializer):
    quiz_id = serializers.IntegerField()
    answers = serializers.ListField(
        child=serializers.DictField(
            child=serializers.CharField()
        )
    )


class AddFavoriteSerializer(serializers.Serializer):
    story_id = serializers.IntegerField()


class UserProfileUpdateSerializer(serializers.ModelSerializer):
    class Meta:
        model = UserProfile
        fields = ['bio', 'avatar_url']


class UserPreferenceSerializer(serializers.ModelSerializer):
    class Meta:
        model = UserPreference
        fields = ['language_app', 'content_difficulty', 'audio_preferred']


class PathSerializer(serializers.ModelSerializer):
    prophet_name = serializers.CharField(source='prophet.name_en', read_only=True)
    prophet_id = serializers.IntegerField(source='prophet.id', read_only=True)

    class Meta:
        model = Path
        fields = ['id', 'prophet_id', 'prophet_name', 'title', 'description', 'order', 'is_active', 'created_at']


class PasswordResetRequestSerializer(serializers.Serializer):
    email = serializers.EmailField()


class PasswordResetConfirmSerializer(serializers.Serializer):
    token = serializers.CharField()
    new_password = serializers.CharField(write_only=True, min_length=8)
    confirm_password = serializers.CharField(write_only=True, min_length=8)

    def validate_new_password(self, value):
        validate_password(value)
        return value

    def validate(self, attrs):
        if attrs['new_password'] != attrs['confirm_password']:
            raise serializers.ValidationError({'confirm_password': 'Les mots de passe ne correspondent pas.'})
        return attrs


class ChatMessageCreateSerializer(serializers.Serializer):
    message = serializers.CharField()


class EarnXPSerializer(serializers.Serializer):
    amount = serializers.IntegerField(min_value=1, max_value=1000)
    source = serializers.CharField(required=False, default='activity')
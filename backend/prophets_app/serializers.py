from rest_framework import serializers
from .models import Prophet, Story, StoryVerse, Quiz, QuizQuestion, QuizChoice, UserQuizAttempt, UserAnswer, Favorite, OTPVerification
from django.contrib.auth.models import User
from django.contrib.auth.hashers import make_password


class ProphetSerializer(serializers.ModelSerializer):
    stories_count = serializers.SerializerMethodField()

    class Meta:
        model = Prophet
        fields = '__all__'

    def get_stories_count(self, obj):
        return obj.stories.count()


class StoryVerseSerializer(serializers.ModelSerializer):
    story = serializers.StringRelatedField(read_only=True)
    story_id = serializers.PrimaryKeyRelatedField(
        queryset=Story.objects.all(),
        source='story',
        write_only=True
    )

    class Meta:
        model = StoryVerse
        fields = '__all__'


class QuizChoiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = QuizChoice
        fields = '__all__'


class QuizQuestionSerializer(serializers.ModelSerializer):
    choices = QuizChoiceSerializer(many=True, read_only=True)

    class Meta:
        model = QuizQuestion
        fields = '__all__'


class QuizSerializer(serializers.ModelSerializer):
    story = serializers.StringRelatedField(read_only=True)
    story_id = serializers.PrimaryKeyRelatedField(
        queryset=Story.objects.all(),
        source='story',
        write_only=True
    )
    questions = QuizQuestionSerializer(many=True, read_only=True)
    questions_count = serializers.SerializerMethodField()

    class Meta:
        model = Quiz
        fields = '__all__'

    def get_questions_count(self, obj):
        return obj.questions.count()


class UserAnswerSerializer(serializers.ModelSerializer):
    class Meta:
        model = UserAnswer
        fields = '__all__'


class UserQuizAttemptSerializer(serializers.ModelSerializer):
    user = serializers.StringRelatedField(read_only=True)
    quiz = QuizSerializer(read_only=True)
    quiz_id = serializers.PrimaryKeyRelatedField(
        queryset=Quiz.objects.all(),
        source='quiz',
        write_only=True
    )
    answers = UserAnswerSerializer(many=True, read_only=True)

    class Meta:
        model = UserQuizAttempt
        fields = '__all__'
        read_only_fields = ('user', 'score', 'total_points', 'completed_at')


class StorySerializer(serializers.ModelSerializer):
    prophet = ProphetSerializer(read_only=True)
    prophet_id = serializers.PrimaryKeyRelatedField(
        queryset=Prophet.objects.all(), 
        source='prophet',
        write_only=True
    )
    verses_count = serializers.SerializerMethodField()
    verses = StoryVerseSerializer(many=True, read_only=True)
    quizzes = QuizSerializer(many=True, read_only=True)
    quizzes_count = serializers.SerializerMethodField()

    class Meta:
        model = Story
        fields = '__all__'

    def get_verses_count(self, obj):
        return obj.verses.count()

    def get_quizzes_count(self, obj):
        return obj.quizzes.count()


class FavoriteSerializer(serializers.ModelSerializer):
    user = serializers.StringRelatedField(read_only=True)
    story = StorySerializer(read_only=True)
    story_id = serializers.PrimaryKeyRelatedField(
        queryset=Story.objects.all(),
        source='story',
        write_only=True
    )

    class Meta:
        model = Favorite
        fields = '__all__'
        read_only_fields = ('user', 'created_at')


class UserRegistrationSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True, min_length=8)
    confirm_password = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = ('username', 'email', 'password', 'confirm_password', 'first_name', 'last_name')

    def validate(self, attrs):
        if attrs['password'] != attrs['confirm_password']:
            raise serializers.ValidationError({"confirm_password": "Passwords don't match"})
        return attrs

    def create(self, validated_data):
        validated_data.pop('confirm_password')
        password = validated_data.pop('password')
        user = User(**validated_data)
        user.password = make_password(password)
        user.is_active = False  # User needs to verify email first
        user.save()
        return user


class OTPVerificationSerializer(serializers.ModelSerializer):
    class Meta:
        model = OTPVerification
        fields = ('email', 'otp_code')
        read_only_fields = ('created_at', 'is_verified')

    def validate_otp_code(self, value):
        if len(value) != 6 or not value.isdigit():
            raise serializers.ValidationError("OTP code must be 6 digits")
        return value
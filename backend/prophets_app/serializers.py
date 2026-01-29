from rest_framework import serializers
from django.contrib.auth.models import User
from django.contrib.auth.hashers import make_password
from .models import Prophet, Story, StoryVerse, Quiz, QuizQuestion, QuizChoice, UserQuizAttempt, UserAnswer, Favorite, OTPVerification


class ProphetSerializer(serializers.ModelSerializer):
    stories_count = serializers.SerializerMethodField()

    class Meta:
        model = Prophet
        fields = '__all__'

    def get_stories_count(self, obj):
        return obj.stories.count()


class StorySerializer(serializers.ModelSerializer):
    prophet = ProphetSerializer(read_only=True)
    prophet_id = serializers.PrimaryKeyRelatedField(
        queryset=Prophet.objects.all(), 
        source='prophet', 
        write_only=True
    )
    verses = serializers.SerializerMethodField()
    quizzes = serializers.SerializerMethodField()

    class Meta:
        model = Story
        fields = '__all__'

    def get_verses(self, obj):
        from .serializers import StoryVerseSerializer
        return StoryVerseSerializer(obj.verses.all(), many=True).data

    def get_quizzes(self, obj):
        from .serializers import QuizSerializer
        return QuizSerializer(obj.quizzes.all(), many=True).data


class StoryVerseSerializer(serializers.ModelSerializer):
    story_id = serializers.PrimaryKeyRelatedField(
        queryset=Story.objects.all(),
        source='story',
        write_only=True
    )

    class Meta:
        model = StoryVerse
        fields = '__all__'


class QuizSerializer(serializers.ModelSerializer):
    story_id = serializers.PrimaryKeyRelatedField(
        queryset=Story.objects.all(),
        source='story',
        write_only=True
    )
    questions = serializers.SerializerMethodField()

    class Meta:
        model = Quiz
        fields = '__all__'

    def get_questions(self, obj):
        from .serializers import QuizQuestionSerializer
        return QuizQuestionSerializer(obj.questions.all(), many=True).data


class QuizQuestionSerializer(serializers.ModelSerializer):
    choices = serializers.SerializerMethodField()
    quiz_id = serializers.PrimaryKeyRelatedField(
        queryset=Quiz.objects.all(),
        source='quiz',
        write_only=True
    )

    class Meta:
        model = QuizQuestion
        fields = '__all__'

    def get_choices(self, obj):
        from .serializers import QuizChoiceSerializer
        return QuizChoiceSerializer(obj.choices.all(), many=True).data


class QuizChoiceSerializer(serializers.ModelSerializer):
    question_id = serializers.PrimaryKeyRelatedField(
        queryset=QuizQuestion.objects.all(),
        source='question',
        write_only=True
    )

    class Meta:
        model = QuizChoice
        fields = '__all__'


class UserQuizAttemptSerializer(serializers.ModelSerializer):
    user_id = serializers.PrimaryKeyRelatedField(
        queryset=User.objects.all(),
        source='user',
        write_only=True
    )
    quiz_id = serializers.PrimaryKeyRelatedField(
        queryset=Quiz.objects.all(),
        source='quiz',
        write_only=True
    )
    answers = serializers.SerializerMethodField()

    class Meta:
        model = UserQuizAttempt
        fields = '__all__'

    def get_answers(self, obj):
        from .serializers import UserAnswerSerializer
        return UserAnswerSerializer(obj.answers.all(), many=True).data


class UserAnswerSerializer(serializers.ModelSerializer):
    attempt_id = serializers.PrimaryKeyRelatedField(
        queryset=UserQuizAttempt.objects.all(),
        source='attempt',
        write_only=True
    )
    question_id = serializers.PrimaryKeyRelatedField(
        queryset=QuizQuestion.objects.all(),
        source='question',
        write_only=True
    )

    class Meta:
        model = UserAnswer
        fields = '__all__'


class FavoriteSerializer(serializers.ModelSerializer):
    user_id = serializers.PrimaryKeyRelatedField(
        queryset=User.objects.all(),
        source='user',
        write_only=True
    )
    story_id = serializers.PrimaryKeyRelatedField(
        queryset=Story.objects.all(),
        source='story',
        write_only=True
    )
    story = StorySerializer(read_only=True)

    class Meta:
        model = Favorite
        fields = '__all__'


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
        user.is_active = False
        user.save()
        return user


class OTPVerificationSerializer(serializers.ModelSerializer):
    class Meta:
        model = OTPVerification
        fields = ['email', 'otp_code']
        extra_kwargs = {
            'otp_code': {'write_only': True}
        }
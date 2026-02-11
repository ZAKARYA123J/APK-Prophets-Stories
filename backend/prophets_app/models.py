from django.db import models
from django.contrib.auth.models import User
from django.utils import timezone
from django.core.validators import MinValueValidator
from django.utils.html import escape
from datetime import timedelta
import random
import string


class Prophet(models.Model):
    name_ar = models.CharField(max_length=100)
    name_fr = models.CharField(max_length=100)
    name_en = models.CharField(max_length=100)
    short_description = models.TextField(max_length=1000, blank=True)
    biography = models.TextField(blank=True)
    order = models.IntegerField(null=True, blank=True, validators=[MinValueValidator(1)])
    is_validated = models.BooleanField(default=False)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['order']

    def __str__(self):
        return f"{self.name_en} ({self.name_ar})"
    
    def save(self, *args, **kwargs):
        self.name_ar = escape(self.name_ar)
        self.name_fr = escape(self.name_fr)
        self.name_en = escape(self.name_en)
        self.short_description = escape(self.short_description)
        self.biography = escape(self.biography)
        super().save(*args, **kwargs)


class Story(models.Model):
    title = models.CharField(max_length=200)
    content = models.TextField()
    language = models.CharField(max_length=10, choices=[
        ('AR', 'Arabic'),
        ('FR', 'French'),
        ('EN', 'English')
    ])
    prophet = models.ForeignKey(Prophet, on_delete=models.CASCADE, related_name='stories')
    validated_by_expert = models.BooleanField(default=False)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['title']

    def __str__(self):
        return f"{self.title} - {self.language}"
    
    def save(self, *args, **kwargs):
        self.title = escape(self.title)
        self.content = escape(self.content)
        super().save(*args, **kwargs)


class StoryVerse(models.Model):
    surah_number = models.IntegerField()
    ayah_number = models.IntegerField()
    text_ar = models.TextField()
    text_translation = models.TextField()
    language = models.CharField(max_length=10, choices=[
        ('AR', 'Arabic'),
        ('FR', 'French'),
        ('EN', 'English')
    ])
    audio_url = models.URLField(blank=True, null=True)
    story = models.ForeignKey(Story, on_delete=models.CASCADE, related_name='verses')
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['surah_number', 'ayah_number']

    def __str__(self):
        return f"Surah {self.surah_number}, Ayah {self.ayah_number} - {self.story.title}"
    
    def save(self, *args, **kwargs):
        self.text_ar = escape(self.text_ar)
        self.text_translation = escape(self.text_translation)
        if self.audio_url:
            self.audio_url = escape(self.audio_url)
        super().save(*args, **kwargs)


class Quiz(models.Model):
    story = models.ForeignKey(Story, on_delete=models.CASCADE, related_name='quizzes')
    title = models.CharField(max_length=200)
    description = models.TextField(blank=True)
    language = models.CharField(max_length=10, choices=[
        ('AR', 'Arabic'),
        ('FR', 'French'),
        ('EN', 'English')
    ])
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['title']

    def __str__(self):
        return f"{self.title} - {self.story.title}"
    
    def save(self, *args, **kwargs):
        self.title = escape(self.title)
        self.description = escape(self.description)
        super().save(*args, **kwargs)


class QuizQuestion(models.Model):
    quiz = models.ForeignKey(Quiz, on_delete=models.CASCADE, related_name='questions')
    question_text = models.TextField()
    question_type = models.CharField(max_length=20, choices=[
        ('MULTIPLE_CHOICE', 'Multiple Choice'),
        ('TRUE_FALSE', 'True/False'),
        ('SHORT_ANSWER', 'Short Answer')
    ])
    correct_answer = models.TextField()
    explanation = models.TextField(blank=True)
    points = models.IntegerField(default=1)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['id']

    def __str__(self):
        return f"{self.question_text[:50]}... - {self.quiz.title}"
    
    def save(self, *args, **kwargs):
        self.question_text = escape(self.question_text)
        self.correct_answer = escape(self.correct_answer)
        self.explanation = escape(self.explanation)
        super().save(*args, **kwargs)


class QuizChoice(models.Model):
    question = models.ForeignKey(QuizQuestion, on_delete=models.CASCADE, related_name='choices')
    choice_text = models.CharField(max_length=500)
    is_correct = models.BooleanField(default=False)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['id']

    def __str__(self):
        return f"{self.choice_text[:50]}... - {self.question.question_text[:30]}..."
    
    def save(self, *args, **kwargs):
        self.choice_text = escape(self.choice_text)
        super().save(*args, **kwargs)


class UserQuizAttempt(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    quiz = models.ForeignKey(Quiz, on_delete=models.CASCADE, related_name='attempts')
    score = models.IntegerField()
    total_points = models.IntegerField()
    completed_at = models.DateTimeField(default=timezone.now)
    time_taken = models.DurationField(null=True, blank=True)

    class Meta:
        ordering = ['-completed_at']
        unique_together = ('user', 'quiz', 'completed_at')

    def __str__(self):
        return f"{self.user.username} - {self.quiz.title} - {self.score}/{self.total_points}"


class UserAnswer(models.Model):
    attempt = models.ForeignKey(UserQuizAttempt, on_delete=models.CASCADE, related_name='answers')
    question = models.ForeignKey(QuizQuestion, on_delete=models.CASCADE)
    user_answer = models.TextField()
    is_correct = models.BooleanField()
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['id']

    def __str__(self):
        return f"{self.attempt.user.username} - {self.question.question_text[:30]}..."
    
    def save(self, *args, **kwargs):
        self.user_answer = escape(self.user_answer)
        super().save(*args, **kwargs)


class Favorite(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    story = models.ForeignKey(Story, on_delete=models.CASCADE)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        unique_together = ('user', 'story')
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.user.username} - {self.story.title}"


class OTPVerification(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, null=True, blank=True)
    email = models.EmailField()
    otp_code = models.CharField(max_length=6)
    created_at = models.DateTimeField(default=timezone.now)
    is_verified = models.BooleanField(default=False)

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return f"OTP for {self.email} - Code: {self.otp_code}"

    def is_expired(self):
        expiration_time = self.created_at + timedelta(minutes=10)
        return timezone.now() > expiration_time

    @staticmethod
    def generate_otp():
        return ''.join(random.choices(string.digits, k=6))

    @classmethod
    def create_otp(cls, email, user=None):
        otp_code = cls.generate_otp()
        
        cls.objects.filter(email=email, is_verified=False).delete()
        
        otp_instance = cls.objects.create(
            email=email,
            otp_code=otp_code,
            user=user
        )
        return otp_instance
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
    audio_url = models.URLField(blank=True, null=True)

    class Meta:
        ordering = ['title']

    def __str__(self):
        return f"{self.title} - {self.language}"
    
    def save(self, *args, **kwargs):
        self.title = escape(self.title)
        self.content = escape(self.content)
        if self.audio_url:
            self.audio_url = escape(self.audio_url)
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


class UserProfile(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name='profile')
    bio = models.TextField(blank=True)
    avatar_url = models.URLField(blank=True, null=True)
    xp_points = models.IntegerField(default=0)
    level = models.IntegerField(default=1)
    gems = models.IntegerField(default=0)
    streak_days = models.IntegerField(default=0)
    last_active = models.DateTimeField(default=timezone.now)
    created_at = models.DateTimeField(default=timezone.now)
    is_premium = models.BooleanField(default=False)
    premium_expiry = models.DateTimeField(null=True, blank=True)

    class Meta:
        ordering = ['-xp_points']

    def __str__(self):
        return f"{self.user.username} - Level {self.level} - {self.xp_points} XP"
    
    def save(self, *args, **kwargs):
        self.bio = escape(self.bio)
        if self.avatar_url:
            self.avatar_url = escape(self.avatar_url)
        super().save(*args, **kwargs)


class Chapter(models.Model):
    title = models.CharField(max_length=200)
    description = models.TextField()
    order = models.IntegerField(validators=[MinValueValidator(1)])
    is_unlocked = models.BooleanField(default=True)
    required_level = models.IntegerField(default=1)
    gems_reward = models.IntegerField(default=0)
    xp_reward = models.IntegerField(default=0)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['order']

    def __str__(self):
        return f"Chapter {self.order}: {self.title}"
    
    def save(self, *args, **kwargs):
        self.title = escape(self.title)
        self.description = escape(self.description)
        super().save(*args, **kwargs)


class UserProgress(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='progress')
    chapter = models.ForeignKey(Chapter, on_delete=models.CASCADE)
    stories_completed = models.IntegerField(default=0)
    quizzes_completed = models.IntegerField(default=0)
    total_xp_earned = models.IntegerField(default=0)
    gems_earned = models.IntegerField(default=0)
    completed_at = models.DateTimeField(null=True, blank=True)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        unique_together = ('user', 'chapter')
        ordering = ['chapter__order']

    def __str__(self):
        return f"{self.user.username} - {self.chapter.title}"


class Badge(models.Model):
    name = models.CharField(max_length=100)
    description = models.TextField()
    icon_url = models.URLField(blank=True, null=True)
    xp_reward = models.IntegerField(default=0)
    gems_reward = models.IntegerField(default=0)
    condition_type = models.CharField(max_length=50, choices=[
        ('STORY_COUNT', 'Stories Read'),
        ('QUIZ_SCORE', 'Quiz Score'),
        ('STREAK_DAYS', 'Login Streak'),
        ('LEVEL_REACHED', 'Level Achieved'),
        ('CHAPTERS_COMPLETED', 'Chapters Completed')
    ])
    condition_value = models.IntegerField()
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['name']

    def __str__(self):
        return self.name
    
    def save(self, *args, **kwargs):
        self.name = escape(self.name)
        self.description = escape(self.description)
        if self.icon_url:
            self.icon_url = escape(self.icon_url)
        super().save(*args, **kwargs)


class UserBadge(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='badges')
    badge = models.ForeignKey(Badge, on_delete=models.CASCADE)
    earned_at = models.DateTimeField(default=timezone.now)

    class Meta:
        unique_together = ('user', 'badge')
        ordering = ['-earned_at']

    def __str__(self):
        return f"{self.user.username} - {self.badge.name}"


class Purchase(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    item_name = models.CharField(max_length=100)
    item_type = models.CharField(max_length=50, choices=[
        ('AVATAR', 'Avatar'),
        ('THEME', 'Theme'),
        ('BOOSTER', 'Booster'),
        ('GEMS', 'Gems Pack'),
        ('PREMIUM', 'Premium Subscription')
    ])
    gems_cost = models.IntegerField()
    purchased_at = models.DateTimeField(default=timezone.now)
    transaction_id = models.CharField(max_length=100, blank=True)

    class Meta:
        ordering = ['-purchased_at']

    def __str__(self):
        return f"{self.user.username} - {self.item_name}"
    
    def save(self, *args, **kwargs):
        self.item_name = escape(self.item_name)
        self.transaction_id = escape(self.transaction_id)
        super().save(*args, **kwargs)


class ChatMessage(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    message = models.TextField()
    response = models.TextField()
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.user.username} - {self.message[:50]}..."
    
    def save(self, *args, **kwargs):
        self.message = escape(self.message)
        self.response = escape(self.response)
        super().save(*args, **kwargs)


class Subscription(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    plan_type = models.CharField(max_length=20, choices=[
        ('BASIC', 'Basic'),
        ('PREMIUM', 'Premium'),
        ('FAMILY', 'Family')
    ])
    start_date = models.DateTimeField(default=timezone.now)
    end_date = models.DateTimeField()
    is_active = models.BooleanField(default=True)
    gems_bonus = models.IntegerField(default=0)
    created_at = models.DateTimeField(default=timezone.now)
    payment_method = models.CharField(max_length=50, blank=True)

    class Meta:
        ordering = ['-start_date']

    def __str__(self):
        return f"{self.user.username} - {self.plan_type} Subscription"
    
    def is_expired(self):
        return timezone.now() > self.end_date
    
    def save(self, *args, **kwargs):
        self.payment_method = escape(self.payment_method)
        super().save(*args, **kwargs)


class FamilyMember(models.Model):
    family_owner = models.ForeignKey(User, on_delete=models.CASCADE, related_name='family_members')
    member = models.ForeignKey(User, on_delete=models.CASCADE, related_name='family_membership')
    relationship = models.CharField(max_length=50, choices=[
        ('PARENT', 'Parent'),
        ('CHILD', 'Child'),
        ('SIBLING', 'Sibling'),
        ('SPOUSE', 'Spouse')
    ])
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        unique_together = ('family_owner', 'member')
        ordering = ['created_at']

    def __str__(self):
        return f"{self.family_owner.username} - {self.member.username} ({self.relationship})"


class Leaderboard(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    total_xp = models.IntegerField(default=0)
    level = models.IntegerField(default=1)
    stories_read = models.IntegerField(default=0)
    quizzes_completed = models.IntegerField(default=0)
    last_updated = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['-total_xp']

    def __str__(self):
        return f"{self.user.username} - XP: {self.total_xp}"


class FriendInvitation(models.Model):
    inviter = models.ForeignKey(User, on_delete=models.CASCADE, related_name='sent_invitations')
    invitee_email = models.EmailField()
    invitee_username = models.CharField(max_length=150, blank=True)
    is_accepted = models.BooleanField(default=False)
    created_at = models.DateTimeField(default=timezone.now)
    accepted_at = models.DateTimeField(null=True, blank=True)

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.inviter.username} invited {self.invitee_email}"
    
    def save(self, *args, **kwargs):
        self.invitee_email = escape(self.invitee_email)
        self.invitee_username = escape(self.invitee_username)
        super().save(*args, **kwargs)


class CalendarEvent(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    title = models.CharField(max_length=200)
    description = models.TextField(blank=True)
    event_date = models.DateTimeField()
    is_recurring = models.BooleanField(default=False)
    recurrence_pattern = models.CharField(max_length=50, blank=True)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['event_date']

    def __str__(self):
        return f"{self.user.username} - {self.title}"
    
    def save(self, *args, **kwargs):
        self.title = escape(self.title)
        self.description = escape(self.description)
        self.recurrence_pattern = escape(self.recurrence_pattern)
        super().save(*args, **kwargs)


class Notification(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    title = models.CharField(max_length=200)
    message = models.TextField()
    is_read = models.BooleanField(default=False)
    notification_type = models.CharField(max_length=50, choices=[
        ('STORY_UPDATE', 'Story Update'),
        ('NEW_BADGE', 'New Badge'),
        ('FRIEND_REQUEST', 'Friend Request'),
        ('SYSTEM', 'System'),
        ('REMINDER', 'Reminder')
    ])
    created_at = models.DateTimeField(default=timezone.now)
    read_at = models.DateTimeField(null=True, blank=True)

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.user.username} - {self.title}"
    
    def save(self, *args, **kwargs):
        self.title = escape(self.title)
        self.message = escape(self.message)
        super().save(*args, **kwargs)


class AudioStory(models.Model):
    story = models.ForeignKey(Story, on_delete=models.CASCADE, related_name='audio_versions')
    audio_url = models.URLField()
    duration = models.DurationField()
    narrator = models.CharField(max_length=100, blank=True)
    language = models.CharField(max_length=10, choices=[
        ('AR', 'Arabic'),
        ('FR', 'French'),
        ('EN', 'English')
    ])
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['language', 'narrator']

    def __str__(self):
        return f"{self.story.title} - {self.language} Audio"
    
    def save(self, *args, **kwargs):
        self.audio_url = escape(self.audio_url)
        self.narrator = escape(self.narrator)
        super().save(*args, **kwargs)


class UserPreference(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name='preferences')
    language_app = models.CharField(max_length=10, default='EN', choices=[
        ('AR', 'Arabic'),
        ('FR', 'French'),
        ('EN', 'English')
    ])
    content_difficulty = models.CharField(max_length=20, default='NORMAL', choices=[
        ('EASY', 'Easy'),
        ('NORMAL', 'Normal'),
        ('HARD', 'Hard')
    ])
    audio_preferred = models.BooleanField(default=True)
    created_at = models.DateTimeField(default=timezone.now)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        ordering = ['user']

    def __str__(self):
        return f"Preferences for {self.user.username}"


class Path(models.Model):
    """Parcours thématique - thematic journey based on a prophet."""
    prophet = models.ForeignKey(Prophet, on_delete=models.CASCADE, related_name='paths')
    title = models.CharField(max_length=200)
    description = models.TextField(blank=True)
    order = models.IntegerField(default=1, validators=[MinValueValidator(1)])
    is_active = models.BooleanField(default=True)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['order']
        verbose_name_plural = 'Paths'

    def __str__(self):
        return self.title


class PasswordResetToken(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    token = models.CharField(max_length=64, unique=True)
    created_at = models.DateTimeField(default=timezone.now)

    def is_expired(self):
        return timezone.now() > self.created_at + timedelta(hours=24)

    @staticmethod
    def generate_token():
        return ''.join(random.choices(string.ascii_letters + string.digits, k=64))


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
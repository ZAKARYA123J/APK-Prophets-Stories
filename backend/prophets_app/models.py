from django.db import models
from django.contrib.auth.models import User
from django.utils import timezone


class Prophet(models.Model):
    name_ar = models.CharField(max_length=100)
    name_fr = models.CharField(max_length=100)
    name_en = models.CharField(max_length=100)
    short_description = models.TextField(max_length=1000, blank=True)
    biography = models.TextField(blank=True)
    order = models.IntegerField(null=True, blank=True)
    is_validated = models.BooleanField(default=False)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        ordering = ['order']

    def __str__(self):
        return f"{self.name_en} ({self.name_ar})"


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


class StoryVerse(models.Model):
    """
    Represents Quran verses related to a particular story
    This allows linking specific verses to stories without forcing all stories to have verses
    """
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


class Favorite(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    story = models.ForeignKey(Story, on_delete=models.CASCADE)
    created_at = models.DateTimeField(default=timezone.now)

    class Meta:
        unique_together = ('user', 'story')
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.user.username} - {self.story.title}"
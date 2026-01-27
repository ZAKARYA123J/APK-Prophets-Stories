from rest_framework import serializers
from .models import Prophet, Story, StoryVerse, Favorite
from django.contrib.auth.models import User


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


class StorySerializer(serializers.ModelSerializer):
    prophet = ProphetSerializer(read_only=True)
    prophet_id = serializers.PrimaryKeyRelatedField(
        queryset=Prophet.objects.all(), 
        source='prophet',
        write_only=True
    )
    verses_count = serializers.SerializerMethodField()
    verses = StoryVerseSerializer(many=True, read_only=True)

    class Meta:
        model = Story
        fields = '__all__'

    def get_verses_count(self, obj):
        return obj.verses.count()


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
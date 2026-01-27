from django.contrib import admin
from .models import Prophet, Story, StoryVerse, Favorite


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
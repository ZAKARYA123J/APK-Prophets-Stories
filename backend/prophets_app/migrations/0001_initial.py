from django.conf import settings
from django.db import migrations, models
import django.db.models.deletion
import django.utils.timezone


class Migration(migrations.Migration):

    initial = True

    dependencies = [
        migrations.swappable_dependency(settings.AUTH_USER_MODEL),
    ]

    operations = [
        migrations.CreateModel(
            name='Prophet',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('name_ar', models.CharField(max_length=100, db_index=True)),
                ('name_fr', models.CharField(max_length=100, db_index=True)),
                ('name_en', models.CharField(max_length=100, db_index=True)),
                ('short_description', models.TextField(blank=True, max_length=1000)),
                ('biography', models.TextField(blank=True)),
                ('order', models.IntegerField(blank=True, null=True, db_index=True)),
                ('is_validated', models.BooleanField(default=False, db_index=True)),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
            ],
            options={
                'ordering': ['order'],
                'db_table': 'prophets_prophet',
            },
        ),
        migrations.CreateModel(
            name='Story',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('title', models.CharField(max_length=200, db_index=True)),
                ('content', models.TextField()),
                ('language', models.CharField(choices=[('AR', 'Arabic'), ('FR', 'French'), ('EN', 'English')], max_length=10, db_index=True)),
                ('validated_by_expert', models.BooleanField(default=False, db_index=True)),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
                ('prophet', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='stories', to='prophets_app.prophet', db_index=True)),
            ],
            options={
                'ordering': ['title'],
                'db_table': 'prophets_story',
            },
        ),
        migrations.CreateModel(
            name='StoryVerse',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('surah_number', models.IntegerField(db_index=True)),
                ('ayah_number', models.IntegerField(db_index=True)),
                ('text_ar', models.TextField()),
                ('text_translation', models.TextField()),
                ('language', models.CharField(choices=[('AR', 'Arabic'), ('FR', 'French'), ('EN', 'English')], max_length=10, db_index=True)),
                ('audio_url', models.URLField(blank=True, max_length=500, null=True)),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
                ('story', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='verses', to='prophets_app.story', db_index=True)),
            ],
            options={
                'ordering': ['surah_number', 'ayah_number'],
                'db_table': 'prophets_storyverse',
            },
        ),
        migrations.CreateModel(
            name='Quiz',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('title', models.CharField(max_length=200, db_index=True)),
                ('description', models.TextField(blank=True)),
                ('language', models.CharField(choices=[('AR', 'Arabic'), ('FR', 'French'), ('EN', 'English')], max_length=10, db_index=True)),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
                ('story', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='quizzes', to='prophets_app.story', db_index=True)),
            ],
            options={
                'ordering': ['title'],
                'db_table': 'prophets_quiz',
            },
        ),
        migrations.CreateModel(
            name='QuizQuestion',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('question_text', models.TextField()),
                ('question_type', models.CharField(choices=[('MULTIPLE_CHOICE', 'Multiple Choice'), ('TRUE_FALSE', 'True/False'), ('SHORT_ANSWER', 'Short Answer')], max_length=20, db_index=True)),
                ('correct_answer', models.TextField()),
                ('explanation', models.TextField(blank=True)),
                ('points', models.IntegerField(default=1)),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
                ('quiz', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='questions', to='prophets_app.quiz', db_index=True)),
            ],
            options={
                'ordering': ['id'],
                'db_table': 'prophets_quizquestion',
            },
        ),
        migrations.CreateModel(
            name='QuizChoice',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('choice_text', models.CharField(max_length=500)),
                ('is_correct', models.BooleanField(default=False, db_index=True)),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
                ('question', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='choices', to='prophets_app.quizquestion', db_index=True)),
            ],
            options={
                'ordering': ['id'],
                'db_table': 'prophets_quizchoice',
            },
        ),
        migrations.CreateModel(
            name='UserQuizAttempt',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('score', models.IntegerField()),
                ('total_points', models.IntegerField()),
                ('completed_at', models.DateTimeField(default=django.utils.timezone.now, db_index=True)),
                ('time_taken', models.DurationField(blank=True, null=True)),
                ('quiz', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='attempts', to='prophets_app.quiz', db_index=True)),
                ('user', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, to=settings.AUTH_USER_MODEL, db_index=True)),
            ],
            options={
                'ordering': ['-completed_at'],
                'db_table': 'prophets_userquizattempt',
                'unique_together': {('user', 'quiz', 'completed_at')},
            },
        ),
        migrations.CreateModel(
            name='UserAnswer',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('user_answer', models.TextField()),
                ('is_correct', models.BooleanField(db_index=True)),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
                ('attempt', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='answers', to='prophets_app.userquizattempt', db_index=True)),
                ('question', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, to='prophets_app.quizquestion', db_index=True)),
            ],
            options={
                'ordering': ['id'],
                'db_table': 'prophets_useranswer',
            },
        ),
        migrations.CreateModel(
            name='Favorite',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('created_at', models.DateTimeField(default=django.utils.timezone.now)),
                ('story', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, to='prophets_app.story', db_index=True)),
                ('user', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, to=settings.AUTH_USER_MODEL, db_index=True)),
            ],
            options={
                'ordering': ['-created_at'],
                'db_table': 'prophets_favorite',
                'unique_together': {('user', 'story')},
            },
        ),
    ]
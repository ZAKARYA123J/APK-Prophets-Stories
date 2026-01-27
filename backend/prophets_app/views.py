from django.shortcuts import render, get_object_or_404
from django.http import JsonResponse
from django.core.paginator import Paginator
from django.views.decorators.csrf import csrf_exempt
from django.views.decorators.http import require_http_methods
from django.contrib.auth.decorators import login_required
from django.contrib.auth import authenticate, login
from django.utils.decorators import method_decorator
from django.views import View
from .models import Prophet, Story, StoryVerse, Quiz, QuizQuestion, QuizChoice, UserQuizAttempt, UserAnswer, Favorite
from django.contrib.auth.models import User
from django.db.models import Q
from django.utils import timezone
import json


def get_paginated_data(queryset, page, per_page=10):
    paginator = Paginator(queryset, per_page)
    page_obj = paginator.get_page(page)
    return page_obj


class ProphetView(View):
    def get(self, request, prophet_id=None):
        if prophet_id:
            prophet = get_object_or_404(Prophet, id=prophet_id)
            data = {
                'id': prophet.id,
                'name_ar': prophet.name_ar,
                'name_fr': prophet.name_fr,
                'name_en': prophet.name_en,
                'short_description': prophet.short_description,
                'biography': prophet.biography,
                'order': prophet.order,
                'is_validated': prophet.is_validated,
                'created_at': prophet.created_at.isoformat(),
                'stories_count': prophet.stories.count()
            }
            return JsonResponse({'success': True, 'data': data})
        else:
            # Filter options
            validated = request.GET.get('validated')
            search = request.GET.get('search')
            
            prophets = Prophet.objects.all()
            
            if validated:
                prophets = prophets.filter(is_validated=(validated.lower() == 'true'))
            
            if search:
                prophets = prophets.filter(
                    Q(name_ar__icontains=search) |
                    Q(name_fr__icontains=search) |
                    Q(name_en__icontains=search)
                )
            
            page = request.GET.get('page', 1)
            per_page = int(request.GET.get('per_page', 10))
            paginated_prophets = get_paginated_data(prophets, page, per_page)
            
            prophets_data = []
            for prophet in paginated_prophets:
                prophets_data.append({
                    'id': prophet.id,
                    'name_ar': prophet.name_ar,
                    'name_fr': prophet.name_fr,
                    'name_en': prophet.name_fr,
                    'short_description': prophet.short_description,
                    'biography': prophet.biography,
                    'order': prophet.order,
                    'is_validated': prophet.is_validated,
                    'created_at': prophet.created_at.isoformat(),
                    'stories_count': prophet.stories.count()
                })
            
            return JsonResponse({
                'success': True,
                'data': prophets_data,
                'pagination': {
                    'page': page,
                    'pages': paginated_prophets.paginator.num_pages,
                    'total': paginated_prophets.paginator.count,
                    'per_page': per_page
                }
            })

    @method_decorator(csrf_exempt)
    def post(self, request):
        try:
            data = json.loads(request.body)
            prophet = Prophet.objects.create(
                name_ar=data['name_ar'],
                name_fr=data['name_fr'],
                name_en=data['name_en'],
                short_description=data.get('short_description', ''),
                biography=data.get('biography', ''),
                order=data.get('order')
            )
            return JsonResponse({
                'success': True,
                'data': {
                    'id': prophet.id,
                    'name_ar': prophet.name_ar,
                    'name_fr': prophet.name_fr,
                    'name_en': prophet.name_en,
                    'short_description': prophet.short_description,
                    'biography': prophet.biography,
                    'order': prophet.order,
                    'is_validated': prophet.is_validated,
                    'created_at': prophet.created_at.isoformat()
                },
                'message': 'Prophet created successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def put(self, request, prophet_id):
        try:
            prophet = get_object_or_404(Prophet, id=prophet_id)
            data = json.loads(request.body)
            
            prophet.name_ar = data.get('name_ar', prophet.name_ar)
            prophet.name_fr = data.get('name_fr', prophet.name_fr)
            prophet.name_en = data.get('name_en', prophet.name_en)
            prophet.short_description = data.get('short_description', prophet.short_description)
            prophet.biography = data.get('biography', prophet.biography)
            prophet.order = data.get('order', prophet.order)
            prophet.is_validated = data.get('is_validated', prophet.is_validated)
            
            prophet.save()
            
            return JsonResponse({
                'success': True,
                'data': {
                    'id': prophet.id,
                    'name_ar': prophet.name_ar,
                    'name_fr': prophet.name_fr,
                    'name_en': prophet.name_en,
                    'short_description': prophet.short_description,
                    'biography': prophet.biography,
                    'order': prophet.order,
                    'is_validated': prophet.is_validated,
                    'created_at': prophet.created_at.isoformat()
                },
                'message': 'Prophet updated successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def delete(self, request, prophet_id):
        try:
            prophet = get_object_or_404(Prophet, id=prophet_id)
            prophet.delete()
            return JsonResponse({
                'success': True,
                'message': 'Prophet deleted successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)


class StoryView(View):
    def get(self, request, story_id=None):
        if story_id:
            story = get_object_or_404(Story, id=story_id)
            data = {
                'id': story.id,
                'title': story.title,
                'content': story.content,
                'language': story.language,
                'prophet_id': story.prophet.id,
                'prophet': {
                    'id': story.prophet.id,
                    'name_ar': story.prophet.name_ar,
                    'name_fr': story.prophet.name_fr,
                    'name_en': story.prophet.name_en
                },
                'validated_by_expert': story.validated_by_expert,
                'created_at': story.created_at.isoformat(),
                'verses_count': story.verses.count(),
                'quizzes_count': story.quizzes.count(),
                'verses': [
                    {
                        'id': verse.id,
                        'surah_number': verse.surah_number,
                        'ayah_number': verse.ayah_number,
                        'text_ar': verse.text_ar,
                        'text_translation': verse.text_translation,
                        'language': verse.language,
                        'audio_url': verse.audio_url,
                        'created_at': verse.created_at.isoformat()
                    } for verse in story.verses.all()
                ],
                'quizzes': [
                    {
                        'id': quiz.id,
                        'title': quiz.title,
                        'description': quiz.description,
                        'language': quiz.language,
                        'questions_count': quiz.questions.count(),
                        'created_at': quiz.created_at.isoformat()
                    } for quiz in story.quizzes.all()
                ]
            }
            return JsonResponse({'success': True, 'data': data})
        else:
            # Filter options
            prophet_id = request.GET.get('prophet_id')
            language = request.GET.get('language')
            validated = request.GET.get('validated')
            
            stories = Story.objects.select_related('prophet').prefetch_related('verses', 'quizzes').all()
            
            if prophet_id:
                stories = stories.filter(prophet_id=prophet_id)
            
            if language:
                stories = stories.filter(language=language.upper())
            
            if validated:
                stories = stories.filter(validated_by_expert=(validated.lower() == 'true'))
            
            page = request.GET.get('page', 1)
            per_page = int(request.GET.get('per_page', 10))
            paginated_stories = get_paginated_data(stories, page, per_page)
            
            stories_data = []
            for story in paginated_stories:
                stories_data.append({
                    'id': story.id,
                    'title': story.title,
                    'content': story.content,
                    'language': story.language,
                    'prophet_id': story.prophet.id,
                    'prophet': {
                        'id': story.prophet.id,
                        'name_ar': story.prophet.name_ar,
                        'name_fr': story.prophet.name_fr,
                        'name_en': story.prophet.name_en
                    },
                    'validated_by_expert': story.validated_by_expert,
                    'created_at': story.created_at.isoformat(),
                    'verses_count': story.verses.count(),
                    'quizzes_count': story.quizzes.count()
                })
            
            return JsonResponse({
                'success': True,
                'data': stories_data,
                'pagination': {
                    'page': page,
                    'pages': paginated_stories.paginator.num_pages,
                    'total': paginated_stories.paginator.count,
                    'per_page': per_page
                }
            })

    @method_decorator(csrf_exempt)
    def post(self, request):
        try:
            data = json.loads(request.body)
            prophet = get_object_or_404(Prophet, id=data['prophet_id'])
            
            story = Story.objects.create(
                title=data['title'],
                content=data['content'],
                language=data['language'].upper(),
                prophet=prophet,
                validated_by_expert=data.get('validated_by_expert', False)
            )
            
            return JsonResponse({
                'success': True,
                'data': {
                    'id': story.id,
                    'title': story.title,
                    'content': story.content,
                    'language': story.language,
                    'prophet_id': story.prophet.id,
                    'validated_by_expert': story.validated_by_expert,
                    'created_at': story.created_at.isoformat()
                },
                'message': 'Story created successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def put(self, request, story_id):
        try:
            story = get_object_or_404(Story, id=story_id)
            data = json.loads(request.body)
            
            if 'prophet_id' in data:
                prophet = get_object_or_404(Prophet, id=data['prophet_id'])
                story.prophet = prophet
            
            story.title = data.get('title', story.title)
            story.content = data.get('content', story.content)
            story.language = data.get('language', story.language).upper()
            story.validated_by_expert = data.get('validated_by_expert', story.validated_by_expert)
            
            story.save()
            
            return JsonResponse({
                'success': True,
                'data': {
                    'id': story.id,
                    'title': story.title,
                    'content': story.content,
                    'language': story.language,
                    'prophet_id': story.prophet.id,
                    'validated_by_expert': story.validated_by_expert,
                    'created_at': story.created_at.isoformat()
                },
                'message': 'Story updated successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def delete(self, request, story_id):
        try:
            story = get_object_or_404(Story, id=story_id)
            story.delete()
            return JsonResponse({
                'success': True,
                'message': 'Story deleted successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)


class QuizView(View):
    def get(self, request, quiz_id=None):
        if quiz_id:
            quiz = get_object_or_404(Quiz, id=quiz_id)
            data = {
                'id': quiz.id,
                'title': quiz.title,
                'description': quiz.description,
                'language': quiz.language,
                'story_id': quiz.story.id,
                'questions': [
                    {
                        'id': question.id,
                        'question_text': question.question_text,
                        'question_type': question.question_type,
                        'correct_answer': question.correct_answer,
                        'explanation': question.explanation,
                        'points': question.points,
                        'choices': [
                            {
                                'id': choice.id,
                                'choice_text': choice.choice_text,
                                'is_correct': choice.is_correct
                            } for choice in question.choices.all()
                        ]
                    } for question in quiz.questions.all()
                ]
            }
            return JsonResponse({'success': True, 'data': data})
        else:
            # Filter options
            story_id = request.GET.get('story_id')
            language = request.GET.get('language')
            
            quizzes = Quiz.objects.select_related('story').prefetch_related('questions__choices').all()
            
            if story_id:
                quizzes = quizzes.filter(story_id=story_id)
            
            if language:
                quizzes = quizzes.filter(language=language.upper())
            
            page = request.GET.get('page', 1)
            per_page = int(request.GET.get('per_page', 10))
            paginated_quizzes = get_paginated_data(quizzes, page, per_page)
            
            quizzes_data = []
            for quiz in paginated_quizzes:
                quizzes_data.append({
                    'id': quiz.id,
                    'title': quiz.title,
                    'description': quiz.description,
                    'language': quiz.language,
                    'story_id': quiz.story.id,
                    'questions_count': quiz.questions.count()
                })
            
            return JsonResponse({
                'success': True,
                'data': quizzes_data,
                'pagination': {
                    'page': page,
                    'pages': paginated_quizzes.paginator.num_pages,
                    'total': paginated_quizzes.paginator.count,
                    'per_page': per_page
                }
            })

    @method_decorator(csrf_exempt)
    def post(self, request):
        try:
            data = json.loads(request.body)
            story = get_object_or_404(Story, id=data['story_id'])
            
            quiz = Quiz.objects.create(
                title=data['title'],
                description=data.get('description', ''),
                language=data['language'].upper(),
                story=story
            )
            
            return JsonResponse({
                'success': True,
                'data': {
                    'id': quiz.id,
                    'title': quiz.title,
                    'description': quiz.description,
                    'language': quiz.language,
                    'story_id': quiz.story.id,
                    'created_at': quiz.created_at.isoformat()
                },
                'message': 'Quiz created successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)


@login_required
def submit_quiz(request):
    if request.method == 'POST':
        try:
            data = json.loads(request.body)
            quiz = get_object_or_404(Quiz, id=data['quiz_id'])
            
            # Calculate score
            total_points = 0
            score = 0
            user_answers = []
            
            for answer_data in data['answers']:
                question = get_object_or_404(QuizQuestion, id=answer_data['question_id'])
                user_answer = answer_data['answer']
                is_correct = False
                
                if question.question_type == 'MULTIPLE_CHOICE':
                    # For multiple choice, check if the choice is correct
                    correct_choice = question.choices.filter(is_correct=True).first()
                    is_correct = correct_choice and user_answer == correct_choice.choice_text
                elif question.question_type == 'TRUE_FALSE':
                    is_correct = str(user_answer).lower() == str(question.correct_answer).lower()
                else:  # SHORT_ANSWER
                    is_correct = str(user_answer).strip().lower() == str(question.correct_answer).strip().lower()
                
                if is_correct:
                    score += question.points
                total_points += question.points
                
                user_answers.append({
                    'question': question,
                    'user_answer': user_answer,
                    'is_correct': is_correct
                })
            
            # Save the quiz attempt
            attempt = UserQuizAttempt.objects.create(
                user=request.user,
                quiz=quiz,
                score=score,
                total_points=total_points
            )
            
            # Save individual answers
            for answer_data in user_answers:
                UserAnswer.objects.create(
                    attempt=attempt,
                    question=answer_data['question'],
                    user_answer=answer_data['user_answer'],
                    is_correct=answer_data['is_correct']
                )
            
            return JsonResponse({
                'success': True,
                'data': {
                    'attempt_id': attempt.id,
                    'score': score,
                    'total_points': total_points,
                    'percentage': round((score / total_points) * 100, 2) if total_points > 0 else 0
                },
                'message': 'Quiz submitted successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)
    
    return JsonResponse({'success': False, 'message': 'Method not allowed'}, status=405)


class StoryVerseView(View):
    def get(self, request, verse_id=None):
        if verse_id:
            verse = get_object_or_404(StoryVerse, id=verse_id)
            data = {
                'id': verse.id,
                'surah_number': verse.surah_number,
                'ayah_number': verse.ayah_number,
                'text_ar': verse.text_ar,
                'text_translation': verse.text_translation,
                'language': verse.language,
                'audio_url': verse.audio_url,
                'story_id': verse.story.id,
                'created_at': verse.created_at.isoformat()
            }
            return JsonResponse({'success': True, 'data': data})
        else:
            # Filter options
            story_id = request.GET.get('story_id')
            language = request.GET.get('language')
            surah_number = request.GET.get('surah_number')
            
            verses = StoryVerse.objects.select_related('story').all()
            
            if story_id:
                verses = verses.filter(story_id=story_id)
            
            if language:
                verses = verses.filter(language=language.upper())
            
            if surah_number:
                verses = verses.filter(surah_number=surah_number)
            
            page = request.GET.get('page', 1)
            per_page = int(request.GET.get('per_page', 10))
            paginated_verses = get_paginated_data(verses, page, per_page)
            
            verses_data = []
            for verse in paginated_verses:
                verses_data.append({
                    'id': verse.id,
                    'surah_number': verse.surah_number,
                    'ayah_number': verse.ayah_number,
                    'text_ar': verse.text_ar,
                    'text_translation': verse.text_translation,
                    'language': verse.language,
                    'audio_url': verse.audio_url,
                    'story_id': verse.story.id,
                    'created_at': verse.created_at.isoformat()
                })
            
            return JsonResponse({
                'success': True,
                'data': verses_data,
                'pagination': {
                    'page': page,
                    'pages': paginated_verses.paginator.num_pages,
                    'total': paginated_verses.paginator.count,
                    'per_page': per_page
                }
            })

    @method_decorator(csrf_exempt)
    def post(self, request):
        try:
            data = json.loads(request.body)
            story = get_object_or_404(Story, id=data['story_id'])
            
            verse = StoryVerse.objects.create(
                surah_number=data['surah_number'],
                ayah_number=data['ayah_number'],
                text_ar=data['text_ar'],
                text_translation=data['text_translation'],
                language=data['language'].upper(),
                audio_url=data.get('audio_url'),
                story=story
            )
            
            return JsonResponse({
                'success': True,
                'data': {
                    'id': verse.id,
                    'surah_number': verse.surah_number,
                    'ayah_number': verse.ayah_number,
                    'text_ar': verse.text_ar,
                    'text_translation': verse.text_translation,
                    'language': verse.language,
                    'audio_url': verse.audio_url,
                    'story_id': verse.story.id,
                    'created_at': verse.created_at.isoformat()
                },
                'message': 'Story Verse created successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def put(self, request, verse_id):
        try:
            verse = get_object_or_404(StoryVerse, id=verse_id)
            data = json.loads(request.body)
            
            if 'story_id' in data:
                story = get_object_or_404(Story, id=data['story_id'])
                verse.story = story
            
            verse.surah_number = data.get('surah_number', verse.surah_number)
            verse.ayah_number = data.get('ayah_number', verse.ayah_number)
            verse.text_ar = data.get('text_ar', verse.text_ar)
            verse.text_translation = data.get('text_translation', verse.text_translation)
            verse.language = data.get('language', verse.language).upper()
            verse.audio_url = data.get('audio_url', verse.audio_url)
            
            verse.save()
            
            return JsonResponse({
                'success': True,
                'data': {
                    'id': verse.id,
                    'surah_number': verse.surah_number,
                    'ayah_number': verse.ayah_number,
                    'text_ar': verse.text_ar,
                    'text_translation': verse.text_translation,
                    'language': verse.language,
                    'audio_url': verse.audio_url,
                    'story_id': verse.story.id,
                    'created_at': verse.created_at.isoformat()
                },
                'message': 'Story Verse updated successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def delete(self, request, verse_id):
        try:
            verse = get_object_or_404(StoryVerse, id=verse_id)
            verse.delete()
            return JsonResponse({
                'success': True,
                'message': 'Story Verse deleted successfully'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)


@login_required
def add_favorite(request):
    if request.method == 'POST':
        try:
            data = json.loads(request.body)
            story_id = data['story_id']
            story = get_object_or_404(Story, id=story_id)
            
            favorite, created = Favorite.objects.get_or_create(
                user=request.user,
                story=story
            )
            
            return JsonResponse({
                'success': True,
                'message': 'Added to favorites' if created else 'Already in favorites',
                'data': {
                    'id': favorite.id,
                    'user_id': favorite.user.id,
                    'story_id': favorite.story.id,
                    'created_at': favorite.created_at.isoformat()
                }
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)
    
    return JsonResponse({'success': False, 'message': 'Method not allowed'}, status=405)


@login_required
def remove_favorite(request, story_id):
    if request.method == 'DELETE':
        try:
            favorite = get_object_or_404(Favorite, user=request.user, story_id=story_id)
            favorite.delete()
            return JsonResponse({
                'success': True,
                'message': 'Removed from favorites'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'message': str(e)}, status=400)
    
    return JsonResponse({'success': False, 'message': 'Method not allowed'}, status=405)


@login_required
def get_user_favorites(request):
    page = request.GET.get('page', 1)
    per_page = int(request.GET.get('per_page', 10))
    
    favorites = Favorite.objects.filter(user=request.user).select_related('story__prophet')
    paginated_favorites = get_paginated_data(favorites, page, per_page)
    
    favorites_data = []
    for favorite in paginated_favorites:
        favorites_data.append({
            'id': favorite.id,
            'user_id': favorite.user.id,
            'story': {
                'id': favorite.story.id,
                'title': favorite.story.title,
                'content': favorite.story.content,
                'language': favorite.story.language,
                'prophet': {
                    'id': favorite.story.prophet.id,
                    'name_ar': favorite.story.prophet.name_ar,
                    'name_fr': favorite.story.prophet.name_fr,
                    'name_en': favorite.story.prophet.name_en
                },
                'validated_by_expert': favorite.story.validated_by_expert,
                'created_at': favorite.story.created_at.isoformat()
            },
            'created_at': favorite.created_at.isoformat()
        })
    
    return JsonResponse({
        'success': True,
        'data': favorites_data,
        'pagination': {
            'page': page,
            'pages': paginated_favorites.paginator.num_pages,
            'total': paginated_favorites.paginator.count,
            'per_page': per_page
        }
    })
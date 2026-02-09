from django.shortcuts import render, get_object_or_404
from django.http import JsonResponse
from django.core.paginator import Paginator, EmptyPage
from django.views.decorators.csrf import csrf_exempt
from django.views.decorators.http import require_http_methods
from django.contrib.auth.decorators import login_required
from django.contrib.auth import authenticate, login
from django.utils.decorators import method_decorator
from django.views import View
from rest_framework.decorators import api_view, permission_classes, authentication_classes
from rest_framework.permissions import AllowAny, IsAuthenticated
from rest_framework.authentication import SessionAuthentication
from .models import Prophet, Story, StoryVerse, Quiz, QuizQuestion, QuizChoice, UserQuizAttempt, UserAnswer, Favorite, OTPVerification
from django.contrib.auth.models import User
from django.db.models import Q
from django.utils import timezone
from django.core.mail import send_mail
from django.conf import settings
from django.utils.html import escape
import json
import importlib


def get_paginated_data(queryset, page, per_page=10):
    try:
        page = max(1, int(page))
    except (ValueError, TypeError):
        page = 1
    
    try:
        per_page = max(1, min(int(per_page), 100))
    except (ValueError, TypeError):
        per_page = 10
    
    paginator = Paginator(queryset, per_page)
    try:
        page_obj = paginator.get_page(page)
    except EmptyPage:
        page_obj = paginator.get_page(1)
    
    return page_obj


class ProphetView(View):
    def get(self, request, prophet_id=None):
        if prophet_id:
            try:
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
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Prophète non trouvé'}, status=404)
        else:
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
            per_page = request.GET.get('per_page', 10)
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
            
            required_fields = ['name_ar', 'name_fr', 'name_en']
            missing_fields = [field for field in required_fields if field not in data or not data[field]]
            
            if missing_fields:
                return JsonResponse({
                    'success': False, 
                    'error': f'Les champs suivants sont requis: {", ".join(missing_fields)}'
                }, status=400)
            
            name_ar = escape(data['name_ar'])
            name_fr = escape(data['name_fr'])
            name_en = escape(data['name_en'])
            short_description = escape(data.get('short_description', ''))
            biography = escape(data.get('biography', ''))
            order = data.get('order')
            
            if order is not None:
                try:
                    order = int(order)
                    if order < 1:
                        return JsonResponse({
                            'success': False, 
                            'error': 'Le champ order doit être un entier positif'
                        }, status=400)
                except (ValueError, TypeError):
                    return JsonResponse({
                        'success': False, 
                        'error': 'Le champ order doit être un nombre entier'
                    }, status=400)
            
            prophet = Prophet.objects.create(
                name_ar=name_ar,
                name_fr=name_fr,
                name_en=name_en,
                short_description=short_description,
                biography=biography,
                order=order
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
                'message': 'Prophète créé avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def put(self, request, prophet_id):
        try:
            prophet = get_object_or_404(Prophet, id=prophet_id)
            data = json.loads(request.body)
            
            if 'name_ar' in data:
                prophet.name_ar = escape(data['name_ar'])
            if 'name_fr' in data:
                prophet.name_fr = escape(data['name_fr'])
            if 'name_en' in data:
                prophet.name_en = escape(data['name_en'])
            if 'short_description' in data:
                prophet.short_description = escape(data['short_description'])
            if 'biography' in data:
                prophet.biography = escape(data['biography'])
            if 'order' in data:
                try:
                    order = int(data['order'])
                    if order < 1:
                        return JsonResponse({
                            'success': False, 
                            'error': 'Le champ order doit être un entier positif'
                        }, status=400)
                    prophet.order = order
                except (ValueError, TypeError):
                    return JsonResponse({
                        'success': False, 
                        'error': 'Le champ order doit être un nombre entier'
                    }, status=400)
            if 'is_validated' in data:
                prophet.is_validated = data['is_validated']
            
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
                'message': 'Prophète mis à jour avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def delete(self, request, prophet_id):
        try:
            prophet = get_object_or_404(Prophet, id=prophet_id)
            prophet.delete()
            return JsonResponse({
                'success': True,
                'message': 'Prophète supprimé avec succès'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)


class StoryView(View):
    def get(self, request, story_id=None):
        if story_id:
            try:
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
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Story non trouvée'}, status=404)
        else:
            prophet_id = request.GET.get('prophet_id')
            language = request.GET.get('language')
            validated = request.GET.get('validated')
            
            stories = Story.objects.select_related('prophet').prefetch_related('verses', 'quizzes').all()
            
            if prophet_id:
                try:
                    stories = stories.filter(prophet_id=int(prophet_id))
                except (ValueError, TypeError):
                    return JsonResponse({'success': False, 'error': 'ID prophète invalide'}, status=400)
            
            if language:
                stories = stories.filter(language=language.upper())
            
            if validated:
                stories = stories.filter(validated_by_expert=(validated.lower() == 'true'))
            
            page = request.GET.get('page', 1)
            per_page = request.GET.get('per_page', 10)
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
            
            required_fields = ['title', 'content', 'language', 'prophet_id']
            missing_fields = [field for field in required_fields if field not in data or not data[field]]
            
            if missing_fields:
                return JsonResponse({
                    'success': False, 
                    'error': f'Les champs suivants sont requis: {", ".join(missing_fields)}'
                }, status=400)
            
            try:
                prophet = get_object_or_404(Prophet, id=int(data['prophet_id']))
            except (ValueError, TypeError):
                return JsonResponse({
                    'success': False, 
                    'error': 'ID prophète invalide'
                }, status=400)
            
            title = escape(data['title'])
            content = escape(data['content'])
            language = data['language'].upper()
            
            if language not in ['AR', 'FR', 'EN']:
                return JsonResponse({
                    'success': False, 
                    'error': 'Langue invalide. Utilisez AR, FR ou EN'
                }, status=400)
            
            story = Story.objects.create(
                title=title,
                content=content,
                language=language,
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
                'message': 'Story créée avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def put(self, request, story_id):
        try:
            story = get_object_or_404(Story, id=story_id)
            data = json.loads(request.body)
            
            if 'prophet_id' in data:
                try:
                    prophet = get_object_or_404(Prophet, id=int(data['prophet_id']))
                    story.prophet = prophet
                except (ValueError, TypeError):
                    return JsonResponse({
                        'success': False, 
                        'error': 'ID prophète invalide'
                    }, status=400)
            
            if 'title' in data:
                story.title = escape(data['title'])
            if 'content' in data:
                story.content = escape(data['content'])
            if 'language' in data:
                language = data['language'].upper()
                if language in ['AR', 'FR', 'EN']:
                    story.language = language
                else:
                    return JsonResponse({
                        'success': False, 
                        'error': 'Langue invalide. Utilisez AR, FR ou EN'
                    }, status=400)
            if 'validated_by_expert' in data:
                story.validated_by_expert = data['validated_by_expert']
            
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
                'message': 'Story mise à jour avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def delete(self, request, story_id):
        try:
            story = get_object_or_404(Story, id=story_id)
            story.delete()
            return JsonResponse({
                'success': True,
                'message': 'Story supprimée avec succès'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)


class QuizView(View):
    def get(self, request, quiz_id=None):
        if quiz_id:
            try:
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
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Quiz non trouvé'}, status=404)
        else:
            story_id = request.GET.get('story_id')
            language = request.GET.get('language')
            
            quizzes = Quiz.objects.select_related('story').prefetch_related('questions__choices').all()
            
            if story_id:
                try:
                    quizzes = quizzes.filter(story_id=int(story_id))
                except (ValueError, TypeError):
                    return JsonResponse({'success': False, 'error': 'ID story invalide'}, status=400)
            
            if language:
                quizzes = quizzes.filter(language=language.upper())
            
            page = request.GET.get('page', 1)
            per_page = request.GET.get('per_page', 10)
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
            
            required_fields = ['title', 'story_id', 'language']
            missing_fields = [field for field in required_fields if field not in data or not data[field]]
            
            if missing_fields:
                return JsonResponse({
                    'success': False, 
                    'error': f'Les champs suivants sont requis: {", ".join(missing_fields)}'
                }, status=400)
            
            try:
                story = get_object_or_404(Story, id=int(data['story_id']))
            except (ValueError, TypeError):
                return JsonResponse({
                    'success': False, 
                    'error': 'ID story invalide'
                }, status=400)
            
            title = escape(data['title'])
            description = escape(data.get('description', ''))
            language = data['language'].upper()
            
            if language not in ['AR', 'FR', 'EN']:
                return JsonResponse({
                    'success': False, 
                    'error': 'Langue invalide. Utilisez AR, FR ou EN'
                }, status=400)
            
            quiz = Quiz.objects.create(
                title=title,
                description=description,
                language=language,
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
                'message': 'Quiz créé avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)


@authentication_classes([SessionAuthentication])
@permission_classes([IsAuthenticated])
@login_required
def submit_quiz(request):
    if request.method == 'POST':
        try:
            data = json.loads(request.body)
            
            if 'quiz_id' not in data:
                return JsonResponse({
                    'success': False, 
                    'error': 'Le champ quiz_id est requis'
                }, status=400)
            
            try:
                quiz_id = int(data['quiz_id'])
            except (ValueError, TypeError):
                return JsonResponse({
                    'success': False, 
                    'error': 'ID quiz invalide'
                }, status=400)
            
            quiz = get_object_or_404(Quiz, id=quiz_id)
            
            if 'answers' not in data or not isinstance(data['answers'], list):
                return JsonResponse({
                    'success': False, 
                    'error': 'Le champ answers est requis et doit être une liste'
                }, status=400)
            
            total_points = 0
            score = 0
            user_answers = []
            
            for answer_data in data['answers']:
                if 'question_id' not in answer_data or 'answer' not in answer_data:
                    return JsonResponse({
                        'success': False, 
                        'error': 'Chaque réponse doit contenir question_id et answer'
                    }, status=400)
                
                try:
                    question_id = int(answer_data['question_id'])
                except (ValueError, TypeError):
                    return JsonResponse({
                        'success': False, 
                        'error': 'ID question invalide'
                    }, status=400)
                
                question = get_object_or_404(QuizQuestion, id=question_id)
                user_answer = str(answer_data['answer'])
                is_correct = False
                
                if question.question_type == 'MULTIPLE_CHOICE':
                    correct_choice = question.choices.filter(is_correct=True).first()
                    is_correct = correct_choice and user_answer == correct_choice.choice_text
                elif question.question_type == 'TRUE_FALSE':
                    is_correct = str(user_answer).lower() == str(question.correct_answer).lower()
                else:
                    is_correct = str(user_answer).strip().lower() == str(question.correct_answer).strip().lower()
                
                if is_correct:
                    score += question.points
                total_points += question.points
                
                user_answers.append({
                    'question': question,
                    'user_answer': user_answer,
                    'is_correct': is_correct
                })
            
            attempt = UserQuizAttempt.objects.create(
                user=request.user,
                quiz=quiz,
                score=score,
                total_points=total_points
            )
            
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
                'message': 'Quiz soumis avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)
    
    return JsonResponse({'success': False, 'error': 'Méthode non autorisée'}, status=405)


class StoryVerseView(View):
    def get(self, request, verse_id=None):
        if verse_id:
            try:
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
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Verset non trouvé'}, status=404)
        else:
            story_id = request.GET.get('story_id')
            language = request.GET.get('language')
            surah_number = request.GET.get('surah_number')
            
            verses = StoryVerse.objects.select_related('story').all()
            
            if story_id:
                try:
                    verses = verses.filter(story_id=int(story_id))
                except (ValueError, TypeError):
                    return JsonResponse({'success': False, 'error': 'ID story invalide'}, status=400)
            
            if language:
                verses = verses.filter(language=language.upper())
            
            if surah_number:
                try:
                    verses = verses.filter(surah_number=int(surah_number))
                except (ValueError, TypeError):
                    return JsonResponse({'success': False, 'error': 'Numéro de sourate invalide'}, status=400)
            
            page = request.GET.get('page', 1)
            per_page = request.GET.get('per_page', 10)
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
            
            required_fields = ['surah_number', 'ayah_number', 'text_ar', 'text_translation', 'language', 'story_id']
            missing_fields = [field for field in required_fields if field not in data or not data[field]]
            
            if missing_fields:
                return JsonResponse({
                    'success': False, 
                    'error': f'Les champs suivants sont requis: {", ".join(missing_fields)}'
                }, status=400)
            
            try:
                story = get_object_or_404(Story, id=int(data['story_id']))
                surah_number = int(data['surah_number'])
                ayah_number = int(data['ayah_number'])
            except (ValueError, TypeError):
                return JsonResponse({
                    'success': False, 
                    'error': 'ID story ou numéros de verset invalides'
                }, status=400)
            
            text_ar = escape(data['text_ar'])
            text_translation = escape(data['text_translation'])
            language = data['language'].upper()
            audio_url = data.get('audio_url', '')
            
            if language not in ['AR', 'FR', 'EN']:
                return JsonResponse({
                    'success': False, 
                    'error': 'Langue invalide. Utilisez AR, FR ou EN'
                }, status=400)
            
            verse = StoryVerse.objects.create(
                surah_number=surah_number,
                ayah_number=ayah_number,
                text_ar=text_ar,
                text_translation=text_translation,
                language=language,
                audio_url=audio_url,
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
                'message': 'Verset créé avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def put(self, request, verse_id):
        try:
            verse = get_object_or_404(StoryVerse, id=verse_id)
            data = json.loads(request.body)
            
            if 'story_id' in data:
                try:
                    story = get_object_or_404(Story, id=int(data['story_id']))
                    verse.story = story
                except (ValueError, TypeError):
                    return JsonResponse({
                        'success': False, 
                        'error': 'ID story invalide'
                    }, status=400)
            
            if 'surah_number' in data:
                try:
                    verse.surah_number = int(data['surah_number'])
                except (ValueError, TypeError):
                    return JsonResponse({
                        'success': False, 
                        'error': 'Numéro de sourate invalide'
                    }, status=400)
            
            if 'ayah_number' in data:
                try:
                    verse.ayah_number = int(data['ayah_number'])
                except (ValueError, TypeError):
                    return JsonResponse({
                        'success': False, 
                        'error': 'Numéro de verset invalide'
                    }, status=400)
            
            if 'text_ar' in data:
                verse.text_ar = escape(data['text_ar'])
            if 'text_translation' in data:
                verse.text_translation = escape(data['text_translation'])
            if 'language' in data:
                language = data['language'].upper()
                if language in ['AR', 'FR', 'EN']:
                    verse.language = language
                else:
                    return JsonResponse({
                        'success': False, 
                        'error': 'Langue invalide. Utilisez AR, FR ou EN'
                    }, status=400)
            if 'audio_url' in data:
                verse.audio_url = data['audio_url']
            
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
                'message': 'Verset mis à jour avec succès'
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)

    @method_decorator(csrf_exempt)
    def delete(self, request, verse_id):
        try:
            verse = get_object_or_404(StoryVerse, id=verse_id)
            verse.delete()
            return JsonResponse({
                'success': True,
                'message': 'Verset supprimé avec succès'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)


@authentication_classes([SessionAuthentication])
@permission_classes([IsAuthenticated])
@login_required
def add_favorite(request):
    if request.method == 'POST':
        try:
            data = json.loads(request.body)
            
            if 'story_id' not in data:
                return JsonResponse({
                    'success': False, 
                    'error': 'Le champ story_id est requis'
                }, status=400)
            
            try:
                story_id = int(data['story_id'])
            except (ValueError, TypeError):
                return JsonResponse({
                    'success': False, 
                    'error': 'ID story invalide'
                }, status=400)
            
            story = get_object_or_404(Story, id=story_id)
            
            favorite, created = Favorite.objects.get_or_create(
                user=request.user,
                story=story
            )
            
            return JsonResponse({
                'success': True,
                'message': 'Ajouté aux favoris' if created else 'Déjà dans les favoris',
                'data': {
                    'id': favorite.id,
                    'user_id': favorite.user.id,
                    'story_id': favorite.story.id,
                    'created_at': favorite.created_at.isoformat()
                }
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)
    
    return JsonResponse({'success': False, 'error': 'Méthode non autorisée'}, status=405)


@authentication_classes([SessionAuthentication])
@permission_classes([IsAuthenticated])
@login_required
def remove_favorite(request, story_id):
    if request.method == 'DELETE':
        try:
            try:
                story_id = int(story_id)
            except (ValueError, TypeError):
                return JsonResponse({
                    'success': False, 
                    'error': 'ID story invalide'
                }, status=400)
            
            favorite = get_object_or_404(Favorite, user=request.user, story_id=story_id)
            favorite.delete()
            return JsonResponse({
                'success': True,
                'message': 'Retiré des favoris'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)
    
    return JsonResponse({'success': False, 'error': 'Méthode non autorisée'}, status=405)


@authentication_classes([SessionAuthentication])
@permission_classes([IsAuthenticated])
@login_required
def get_user_favorites(request):
    page = request.GET.get('page', 1)
    per_page = request.GET.get('per_page', 10)
    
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


@api_view(['POST'])
@permission_classes([AllowAny])
def register_user(request):
    try:
        from .serializers import UserRegistrationSerializer
        
        serializer = UserRegistrationSerializer(data=request.data)
        if serializer.is_valid():
            user = serializer.save()
            
            otp_instance = OTPVerification.create_otp(user.email, user)
            
            subject = 'Vérification email - Prophètes Stories'
            message = f'Votre code OTP pour la vérification email est: {otp_instance.otp_code}\nValable 10 minutes.'
            from_email = getattr(settings, 'DEFAULT_FROM_EMAIL', 'noreply@prophetes-stories.com')
            
            try:
                send_mail(
                    subject,
                    message,
                    from_email,
                    [user.email],
                    fail_silently=False,
                )
            except Exception as email_error:
                user.delete()
                return JsonResponse({
                    'success': False,
                    'error': f'Inscription échouée: Impossible d\'envoyer l\'email de vérification. {str(email_error)}'
                }, status=500)
            
            return JsonResponse({
                'success': True,
                'message': 'Utilisateur enregistré avec succès. Veuillez vérifier votre email pour le code OTP.',
                'data': {
                    'user_id': user.id,
                    'email': user.email
                }
            })
        else:
            return JsonResponse({
                'success': False,
                'error': 'Inscription échouée',
                'errors': serializer.errors
            }, status=400)
    except Exception as e:
        return JsonResponse({
            'success': False,
            'error': str(e)
        }, status=500)


@api_view(['POST'])
@permission_classes([AllowAny])
def verify_otp(request):
    try:
        from .serializers import OTPVerificationSerializer
        
        serializer = OTPVerificationSerializer(data=request.data)
        if serializer.is_valid():
            email = request.data.get('email')
            otp_code = request.data.get('otp_code')
            
            try:
                otp_instance = OTPVerification.objects.get(email=email, otp_code=otp_code)
                
                if otp_instance.is_expired():
                    return JsonResponse({
                        'success': False,
                        'error': 'OTP expiré. Veuillez en demander un nouveau.'
                    }, status=400)
                
                if otp_instance.is_verified:
                    return JsonResponse({
                        'success': False,
                        'error': 'OTP déjà utilisé. Veuillez en demander un nouveau si nécessaire.'
                    }, status=400)
                
                otp_instance.is_verified = True
                otp_instance.save()
                
                if otp_instance.user:
                    otp_instance.user.is_active = True
                    otp_instance.user.save()
                
                return JsonResponse({
                    'success': True,
                    'message': 'Email vérifié avec succès. Vous pouvez maintenant vous connecter.'
                })
            except OTPVerification.DoesNotExist:
                return JsonResponse({
                    'success': False,
                    'error': 'Code OTP ou email invalide.'
                }, status=400)
        else:
            return JsonResponse({
                'success': False,
                'error': 'Données invalides',
                'errors': serializer.errors
            }, status=400)
    except Exception as e:
        return JsonResponse({
            'success': False,
            'error': str(e)
        }, status=500)


@api_view(['POST'])
@permission_classes([AllowAny])
def resend_otp(request):
    try:
        email = request.data.get('email')
        if not email:
            return JsonResponse({
                'success': False,
                'error': 'Email requis'
            }, status=400)
        
        try:
            user = User.objects.get(email=email, is_active=False)
            
            otp_instance = OTPVerification.create_otp(email, user)
            
            subject = 'Vérification email - Prophètes Stories'
            message = f'Votre nouveau code OTP pour la vérification email est: {otp_instance.otp_code}\nValable 10 minutes.'
            from_email = getattr(settings, 'DEFAULT_FROM_EMAIL', 'noreply@prophetes-stories.com')
            
            send_mail(
                subject,
                message,
                from_email,
                [email],
                fail_silently=False,
            )
            
            return JsonResponse({
                'success': True,
                'message': 'Nouveau OTP envoyé à votre email.'
            })
        except User.DoesNotExist:
            return JsonResponse({
                'success': False,
                'error': 'Utilisateur avec cet email non trouvé ou déjà actif.'
            }, status=400)
    except Exception as e:
        return JsonResponse({
            'success': False,
            'error': str(e)
        }, status=500)
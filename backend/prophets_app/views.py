from django.shortcuts import render, get_object_or_404
from django.http import JsonResponse
from django.core.paginator import Paginator, EmptyPage
from django.views.decorators.csrf import csrf_exempt
from django.views.decorators.http import require_http_methods
from django.contrib.auth.decorators import login_required
from django.contrib.auth import authenticate, login, logout
from django.utils.decorators import method_decorator
from django.views import View
from rest_framework.views import APIView
from rest_framework.decorators import api_view, permission_classes, authentication_classes
from rest_framework.generics import GenericAPIView
from rest_framework.mixins import ListModelMixin, RetrieveModelMixin
from rest_framework.permissions import AllowAny, IsAuthenticated
try:
    from rest_framework_simplejwt.authentication import JWTAuthentication
except ImportError:
    class JWTAuthentication:
        pass
from .models import Prophet, Story, StoryVerse, Quiz, QuizQuestion, QuizChoice, UserQuizAttempt, UserAnswer, Favorite, OTPVerification, UserProfile, Chapter, UserProgress, Badge, UserBadge, Purchase, ChatMessage, Subscription, FamilyMember, Leaderboard, FriendInvitation, CalendarEvent, Notification, AudioStory
from .serializers import ProphetSerializer, StorySerializer, StoryVerseSerializer, QuizSerializer, FavoriteSerializer, RegisterSerializer, VerifyOTPSerializer, LoginSerializer, SubmitQuizSerializer, AddFavoriteSerializer, UserProfileUpdateSerializer
from django.contrib.auth.models import User
from django.db.models import Q
from django.utils import timezone
from django.core.mail import send_mail
from django.conf import settings
from django.utils.html import escape
import json
import importlib
from drf_spectacular.utils import extend_schema, OpenApiParameter, OpenApiTypes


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


@method_decorator(csrf_exempt, name='dispatch')
class ProphetView(GenericAPIView, ListModelMixin, RetrieveModelMixin):
    serializer_class = ProphetSerializer
    queryset = Prophet.objects.all()
    
    def get_queryset(self):
        queryset = Prophet.objects.all()
        language = self.request.GET.get('language')
        if language:
            queryset = queryset.filter(
                Q(name_ar__icontains=language) |
                Q(name_fr__icontains=language) |
                Q(name_en__icontains=language)
            )
        return queryset
    
    def get(self, request, pk=None):
        if pk:
            # Retrieve single prophet
            try:
                prophet = get_object_or_404(Prophet, id=pk)
                serializer = ProphetSerializer(prophet)
                return JsonResponse({
                    'success': True,
                    'data': serializer.data
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Prophète non trouvé'}, status=404)
        else:
            # List all prophets with pagination
            page = request.GET.get('page', 1)
            per_page = request.GET.get('per_page', 10)
            
            try:
                page_obj = get_paginated_data(self.get_queryset(), page, per_page)
                
                prophets_data = []
                for prophet in page_obj:
                    serializer = ProphetSerializer(prophet)
                    prophets_data.append(serializer.data)
                
                return JsonResponse({
                    'success': True,
                    'data': prophets_data,
                    'pagination': {
                        'current_page': page_obj.number,
                        'total_pages': page_obj.paginator.num_pages,
                        'total_items': page_obj.paginator.count,
                        'has_next': page_obj.has_next(),
                        'has_previous': page_obj.has_previous()
                    }
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': str(e)}, status=400)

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


@method_decorator(csrf_exempt, name='dispatch')
class StoryView(GenericAPIView, ListModelMixin, RetrieveModelMixin):
    serializer_class = StorySerializer
    queryset = Story.objects.all()
    
    def get_queryset(self):
        queryset = Story.objects.all()
        language = self.request.GET.get('language')
        prophet_id = self.request.GET.get('prophet_id')
        
        if language:
            queryset = queryset.filter(language=language)
        if prophet_id:
            queryset = queryset.filter(prophet_id=prophet_id)
            
        return queryset
    
    def get(self, request, pk=None):
        if pk:
            # Retrieve single story
            try:
                story = get_object_or_404(Story, id=pk)
                serializer = StorySerializer(story)
                return JsonResponse({
                    'success': True,
                    'data': serializer.data
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Histoire non trouvée'}, status=404)
        else:
            # List all stories with pagination
            page = request.GET.get('page', 1)
            per_page = request.GET.get('per_page', 10)
            
            try:
                page_obj = get_paginated_data(self.get_queryset(), page, per_page)
                
                stories_data = []
                for story in page_obj:
                    serializer = StorySerializer(story)
                    stories_data.append(serializer.data)
                
                return JsonResponse({
                    'success': True,
                    'data': stories_data,
                    'pagination': {
                        'current_page': page_obj.number,
                        'total_pages': page_obj.paginator.num_pages,
                        'total_items': page_obj.paginator.count,
                        'has_next': page_obj.has_next(),
                        'has_previous': page_obj.has_previous()
                    }
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': str(e)}, status=400)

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


@method_decorator(csrf_exempt, name='dispatch')
class QuizView(GenericAPIView, ListModelMixin, RetrieveModelMixin):
    serializer_class = QuizSerializer
    queryset = Quiz.objects.all()
    
    def get_queryset(self):
        queryset = Quiz.objects.all()
        story_id = self.request.GET.get('story_id')
        language = self.request.GET.get('language')
        
        if story_id:
            try:
                queryset = queryset.filter(story_id=int(story_id))
            except (ValueError, TypeError):
                pass  # Invalid story_id, return empty queryset
        if language:
            queryset = queryset.filter(language=language)
            
        return queryset
    
    def get(self, request, pk=None):
        if pk:
            # Retrieve single quiz
            try:
                quiz = get_object_or_404(Quiz, id=pk)
                serializer = QuizSerializer(quiz)
                return JsonResponse({
                    'success': True,
                    'data': serializer.data
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Quiz non trouvé'}, status=404)
        else:
            # List all quizzes with pagination
            page = request.GET.get('page', 1)
            per_page = request.GET.get('per_page', 10)
            
            try:
                page_obj = get_paginated_data(self.get_queryset(), page, per_page)
                
                quizzes_data = []
                for quiz in page_obj:
                    serializer = QuizSerializer(quiz)
                    quizzes_data.append(serializer.data)
                
                return JsonResponse({
                    'success': True,
                    'data': quizzes_data,
                    'pagination': {
                        'current_page': page_obj.number,
                        'total_pages': page_obj.paginator.num_pages,
                        'total_items': page_obj.paginator.count,
                        'has_next': page_obj.has_next(),
                        'has_previous': page_obj.has_previous()
                    }
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': str(e)}, status=400)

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


@extend_schema(
    request=SubmitQuizSerializer,
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT, 404: OpenApiTypes.OBJECT},
    description="Soumettre les rÃ©ponses d'un quiz et obtenir le score"
)
@api_view(['POST'])
@permission_classes([IsAuthenticated])
@authentication_classes([JWTAuthentication])
def submit_quiz(request):
    if request.method == 'POST':
        try:
            serializer = SubmitQuizSerializer(data=request.data)
            if not serializer.is_valid():
                return JsonResponse({
                    'success': False,
                    'error': 'Données invalides',
                    'details': serializer.errors
                }, status=400)
            
            data = serializer.validated_data
            quiz_id = data['quiz_id']
            answers = data.get('answers', [])
            
            try:
                quiz = Quiz.objects.get(id=quiz_id)
            except Quiz.DoesNotExist:
                return JsonResponse({
                    'success': False,
                    'error': 'Quiz non trouvé'
                }, status=404)
            
            # Process quiz submission
            score = 0
            total_questions = quiz.questions.count()
            
            attempt = UserQuizAttempt.objects.create(
                user=request.user,
                quiz=quiz,
                score=score,
                total_points=quiz.questions.count()
            )
            
            # Process answers
            for answer_data in answers:
                question_id = answer_data.get('question_id')
                user_answer = answer_data.get('answer')
                
                try:
                    question = QuizQuestion.objects.get(id=question_id, quiz=quiz)
                    
                    is_correct = question.correct_answer.lower() == user_answer.lower()
                    if is_correct:
                        score += question.points
                    
                    UserAnswer.objects.create(
                        attempt=attempt,
                        question=question,
                        user_answer=user_answer,
                        is_correct=is_correct
                    )
                except QuizQuestion.DoesNotExist:
                    continue
            
            # Update score
            attempt.score = score
            attempt.save()
            
            # Update user profile with XP
            profile, created = UserProfile.objects.get_or_create(user=request.user)
            profile.xp_points += score
            profile.save()
            
            return JsonResponse({
                'success': True,
                'message': 'Quiz soumis avec succès',
                'score': score,
                'total': total_questions
            })
            
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)
    
    return JsonResponse({'success': False, 'error': 'Méthode non autorisée'}, status=405)


@method_decorator(csrf_exempt, name='dispatch')
class StoryVerseView(GenericAPIView, ListModelMixin, RetrieveModelMixin):
    serializer_class = StoryVerseSerializer
    queryset = StoryVerse.objects.all()
    
    def get_queryset(self):
        queryset = StoryVerse.objects.all()
        language = self.request.GET.get('language')
        return queryset
    
    def get(self, request, pk=None):
        if pk:
            # Retrieve single verse
            try:
                verse = get_object_or_404(StoryVerse, id=pk)
                serializer = StoryVerseSerializer(verse)
                return JsonResponse({
                    'success': True,
                    'data': serializer.data
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': 'Verset non trouvé'}, status=404)
        else:
            # List all verses with pagination
            page = request.GET.get('page', 1)
            per_page = request.GET.get('per_page', 10)
            language = self.request.GET.get('language')
            
            try:
                queryset = self.get_queryset()
                if language:
                    queryset = queryset.filter(language=language)
                
                page_obj = get_paginated_data(queryset, page, per_page)
                
                verses_data = []
                for verse in page_obj:
                    serializer = StoryVerseSerializer(verse)
                    verses_data.append(serializer.data)
                
                return JsonResponse({
                    'success': True,
                    'data': verses_data,
                    'pagination': {
                        'current_page': page_obj.number,
                        'total_pages': page_obj.paginator.num_pages,
                        'total_items': page_obj.paginator.count,
                        'has_next': page_obj.has_next(),
                        'has_previous': page_obj.has_previous()
                    }
                })
            except Exception as e:
                return JsonResponse({'success': False, 'error': str(e)}, status=400)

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


@extend_schema(
    request=AddFavoriteSerializer,
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT, 404: OpenApiTypes.OBJECT}
)
@authentication_classes([JWTAuthentication])
@permission_classes([IsAuthenticated])
def add_favorite(request):
    if request.method == 'POST':
        try:
            serializer = AddFavoriteSerializer(data=request.data)
            if not serializer.is_valid():
                return JsonResponse({
                    'success': False,
                    'error': 'Données invalides',
                    'details': serializer.errors
                }, status=400)
            
            data = serializer.validated_data
            story_id = data['story_id']
            
            try:
                story = Story.objects.get(id=story_id)
            except Story.DoesNotExist:
                return JsonResponse({
                    'success': False,
                    'error': 'Histoire non trouvée'
                }, status=404)
            
            favorite, created = Favorite.objects.get_or_create(
                user=request.user,
                story=story
            )
            
            if created:
                return JsonResponse({
                    'success': True,
                    'message': 'Ajouté aux favoris',
                    'favorite': {
                        'id': favorite.id,
                        'story_id': story.id,
                        'story_title': story.title
                    }
                })
            else:
                return JsonResponse({
                    'success': True,
                    'message': 'Déjà dans les favoris',
                    'favorite': {
                        'id': favorite.id,
                        'story_id': story.id,
                        'story_title': story.title
                    }
                })
                
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)
    else:
        return JsonResponse({'success': False, 'error': 'Méthode non autorisée'}, status=405)


@extend_schema(
    parameters=[OpenApiParameter("story_id", OpenApiTypes.INT, OpenApiParameter.PATH)],
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT, 404: OpenApiTypes.OBJECT}
)
@api_view(['DELETE'])
@permission_classes([IsAuthenticated])
@authentication_classes([JWTAuthentication])
def remove_favorite(request, story_id):
    try:
        favorite = get_object_or_404(Favorite, user=request.user, story_id=story_id)
        favorite.delete()
        return JsonResponse({
            'success': True,
            'message': 'Supprimé des favoris'
        })
    except Favorite.DoesNotExist:
        return JsonResponse({
            'success': False,
            'error': 'Favori non trouvé'
        }, status=404)
    except Exception as e:
        return JsonResponse({'success': False, 'error': str(e)}, status=400)


@authentication_classes([JWTAuthentication])
@permission_classes([IsAuthenticated])
def get_user_favorites(request):
    page = request.GET.get('page', 1)
    per_page = request.GET.get('per_page', 10)
    language = request.GET.get('language')
    
    try:
        favorites = Favorite.objects.filter(user=request.user).select_related('story')
        if language:
            favorites = favorites.filter(story__language=language)
        
        page_obj = get_paginated_data(favorites, page, per_page)
        
        favorites_data = []
        for fav in page_obj:
            favorites_data.append({
                'id': fav.id,
                'story': {
                    'id': fav.story.id,
                    'title': fav.story.title,
                    'content': fav.story.content,
                    'language': fav.story.language,
                    'prophet_id': fav.story.prophet.id,
                    'prophet_name': fav.story.prophet.name_en,
                    'audio_url': fav.story.audio_url
                },
                'created_at': fav.created_at.isoformat()
            })
        
        return JsonResponse({
            'success': True,
            'favorites': favorites_data,
            'pagination': {
                'current_page': page_obj.number,
                'total_pages': page_obj.paginator.num_pages,
                'total_items': page_obj.paginator.count,
                'has_next': page_obj.has_next(),
                'has_previous': page_obj.has_previous()
            }
        })
    except Exception as e:
        return JsonResponse({'success': False, 'error': str(e)}, status=400)


@extend_schema(
    request=RegisterSerializer,
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT}
)
@api_view(['POST'])
@permission_classes([AllowAny])
def register_user(request):
    if request.method == 'POST':
        try:
            serializer = RegisterSerializer(data=request.data)
            if not serializer.is_valid():
                return JsonResponse({
                    'success': False,
                    'error': 'Données invalides',
                    'details': serializer.errors
                }, status=400)
            
            data = serializer.validated_data
            
            username = escape(data['username'])
            email = data['email']
            password = data['password']
            confirm_password = data['confirm_password']
            first_name = escape(data.get('first_name', ''))
            last_name = escape(data.get('last_name', ''))
            
            if password != confirm_password:
                return JsonResponse({
                    'success': False,
                    'error': 'Les mots de passe ne correspondent pas'
                }, status=400)
            
            if User.objects.filter(username=username).exists():
                return JsonResponse({
                    'success': False,
                    'error': 'Nom d\'utilisateur déjà utilisé'
                }, status=400)
            
            if User.objects.filter(email=email).exists():
                return JsonResponse({
                    'success': False,
                    'error': 'Email déjà utilisé'
                }, status=400)
            
            user = User.objects.create_user(
                username=username,
                email=email,
                password=password,
                first_name=first_name,
                last_name=last_name
            )
            
            otp_instance = OTPVerification.create_otp(email, user)
            
            try:
                send_mail(
                    'Votre code de vérification',
                    f'Votre code OTP est: {otp_instance.otp_code}',
                    settings.DEFAULT_FROM_EMAIL,
                    [email],
                    fail_silently=False,
                )
            except Exception as email_error:
                print(f"Erreur d'envoi d'email: {email_error}")
            
            return JsonResponse({
                'success': True,
                'message': 'Utilisateur créé avec succès. Veuillez vérifier votre email pour le code OTP.',
                'user': {
                    'id': user.id,
                    'username': user.username,
                    'email': user.email
                }
            })
        except Exception as e:
            return JsonResponse({
                'success': False,
                'error': str(e)
            }, status=500)


@extend_schema(
    request=VerifyOTPSerializer,
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT}
)
@api_view(['POST'])
@permission_classes([AllowAny])
def verify_otp(request):
    try:
        serializer = VerifyOTPSerializer(data=request.data)
        if not serializer.is_valid():
            return JsonResponse({
                'success': False,
                'error': 'Données invalides',
                'details': serializer.errors
            }, status=400)
        
        data = serializer.validated_data
        email = data['email']
        otp_code = data['otp_code']
        
        try:
            otp_instance = OTPVerification.objects.get(
                email=email,
                otp_code=otp_code,
                is_verified=False
            )
            
            if otp_instance.is_expired():
                return JsonResponse({
                    'success': False,
                    'error': 'Code OTP expiré'
                }, status=400)
            
            if otp_instance.user:
                otp_instance.user.is_active = True
                otp_instance.user.save()
            
            otp_instance.is_verified = True
            otp_instance.save()
            
            return JsonResponse({
                'success': True,
                'message': 'OTP vérifié avec succès'
            })
        except OTPVerification.DoesNotExist:
            return JsonResponse({
                'success': False,
                'error': 'Code OTP invalide'
            }, status=400)
    except Exception as e:
        return JsonResponse({
            'success': False,
            'error': str(e)
        }, status=500)


@extend_schema(
    request=VerifyOTPSerializer,
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT}
)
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


@extend_schema(
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT}
)
@api_view(['GET'])
@permission_classes([IsAuthenticated])
@authentication_classes([JWTAuthentication])
def get_statistics(request):
    try:
        profile = UserProfile.objects.get(user=request.user)
        progress = UserProgress.objects.filter(user=request.user)
        
        total_stories = sum(p.stories_completed for p in progress)
        total_quizzes = sum(p.quizzes_completed for p in progress)
        
        return JsonResponse({
            'success': True,
            'statistics': {
                'xp_points': profile.xp_points,
                'level': profile.level,
                'gems': profile.gems,
                'streak_days': profile.streak_days,
                'stories_read': total_stories,
                'quizzes_completed': total_quizzes,
                'chapters_completed': progress.filter(completed_at__isnull=False).count()
            }
        })
    except Exception as e:
        return JsonResponse({'success': False, 'error': str(e)}, status=400)


@extend_schema(
    request=UserProfileUpdateSerializer,
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT}
)
@api_view(['GET', 'PUT'])
@permission_classes([IsAuthenticated])
@authentication_classes([JWTAuthentication])
def user_profile(request):
    if request.method == 'GET':
        try:
            profile, created = UserProfile.objects.get_or_create(user=request.user)
            return JsonResponse({
                'success': True,
                'profile': {
                    'bio': profile.bio,
                    'avatar_url': profile.avatar_url,
                    'xp_points': profile.xp_points,
                    'level': profile.level,
                    'gems': profile.gems,
                    'streak_days': profile.streak_days,
                    'last_active': profile.last_active.isoformat()
                }
            })
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)
    
    elif request.method == 'PUT':
        try:
            data = json.loads(request.body)
            profile, created = UserProfile.objects.get_or_create(user=request.user)
            
            if 'bio' in data:
                profile.bio = escape(data['bio'])
            if 'avatar_url' in data:
                profile.avatar_url = escape(data['avatar_url'])
                
            profile.save()
            
            return JsonResponse({
                'success': True,
                'message': 'Profil mis à jour',
                'profile': {
                    'bio': profile.bio,
                    'avatar_url': profile.avatar_url,
                    'xp_points': profile.xp_points,
                    'level': profile.level,
                    'gems': profile.gems,
                    'streak_days': profile.streak_days
                }
            })
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)


@extend_schema(
    request=LoginSerializer,
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT, 401: OpenApiTypes.OBJECT}
)
@api_view(['POST'])
@permission_classes([AllowAny])
def login_user(request):
    if request.method == 'POST':
        try:
            serializer = LoginSerializer(data=request.data)
            if not serializer.is_valid():
                return JsonResponse({
                    'success': False,
                    'error': 'Données invalides',
                    'details': serializer.errors
                }, status=400)
            
            data = serializer.validated_data
            username = escape(data['username'])
            password = data['password']
            
            user = authenticate(request, username=username, password=password)
            
            if user is not None:
                login(request, user)
                return JsonResponse({
                    'success': True,
                    'message': 'Connexion réussie',
                    'user': {
                        'id': user.id,
                        'username': user.username,
                        'email': user.email,
                        'first_name': user.first_name,
                        'last_name': user.last_name
                    }
                })
            else:
                return JsonResponse({
                    'success': False,
                    'error': 'Identifiants invalides'
                }, status=401)
                
        except json.JSONDecodeError:
            return JsonResponse({'success': False, 'error': 'Format JSON invalide'}, status=400)
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)


@extend_schema(
    responses={200: OpenApiTypes.OBJECT, 400: OpenApiTypes.OBJECT}
)
@api_view(['POST'])
@permission_classes([IsAuthenticated])
@authentication_classes([JWTAuthentication])
def logout_user(request):
    if request.method == 'POST':
        try:
            logout(request)
            return JsonResponse({
                'success': True,
                'message': 'Déconnexion réussie'
            })
        except Exception as e:
            return JsonResponse({'success': False, 'error': str(e)}, status=400)


submit_quiz.serializer_class = SubmitQuizSerializer
add_favorite.serializer_class = AddFavoriteSerializer
register_user.serializer_class = RegisterSerializer
verify_otp.serializer_class = VerifyOTPSerializer
resend_otp.serializer_class = VerifyOTPSerializer
login_user.serializer_class = LoginSerializer
user_profile.serializer_class = UserProfileUpdateSerializer


from rest_framework.views import exception_handler
from rest_framework.response import Response
from rest_framework import status
from rest_framework.exceptions import (
    AuthenticationFailed, NotAuthenticated, PermissionDenied,
    NotFound, MethodNotAllowed, ValidationError as DRFValidationError,
    ParseError, Throttled
)
from django.http import Http404
from django.core.exceptions import ValidationError as DjangoValidationError
import logging

logger = logging.getLogger(__name__)


def custom_exception_handler(exc, context):
    response = exception_handler(exc, context)
    
    if response is not None:
        custom_response_data = {}
        
        if isinstance(exc, Http404) or isinstance(exc, NotFound):
            custom_response_data['success'] = False
            custom_response_data['error'] = 'Ressource non trouvée'
            response.status_code = status.HTTP_404_NOT_FOUND
        elif isinstance(exc, (DjangoValidationError, DRFValidationError, ParseError)):
            custom_response_data['success'] = False
            custom_response_data['error'] = 'Données de validation invalides'
            if hasattr(exc, 'detail'):
                custom_response_data['errors'] = exc.detail
            elif hasattr(exc, 'message_dict'):
                custom_response_data['errors'] = exc.message_dict
            response.status_code = status.HTTP_400_BAD_REQUEST
        elif isinstance(exc, (AuthenticationFailed, NotAuthenticated)):
            custom_response_data['success'] = False
            custom_response_data['error'] = getattr(exc, 'detail', 'Authentification requise')
            response.status_code = status.HTTP_401_UNAUTHORIZED
        elif isinstance(exc, PermissionDenied):
            custom_response_data['success'] = False
            custom_response_data['error'] = getattr(exc, 'detail', 'Accès refusé')
            response.status_code = status.HTTP_403_FORBIDDEN
        elif isinstance(exc, MethodNotAllowed):
            custom_response_data['success'] = False
            custom_response_data['error'] = getattr(exc, 'detail', 'Méthode non autorisée')
            response.status_code = status.HTTP_405_METHOD_NOT_ALLOWED
        elif isinstance(exc, Throttled):
            custom_response_data['success'] = False
            custom_response_data['error'] = getattr(exc, 'detail', 'Trop de requêtes')
            response.status_code = status.HTTP_429_TOO_MANY_REQUESTS
        else:
            # Conserver le code status original pour les exceptions DRF connues
            if response.status_code and 400 <= response.status_code < 600:
                custom_response_data['success'] = False
                custom_response_data['error'] = (
                    response.data.get('detail', 'Une erreur est survenue')
                    if isinstance(response.data, dict) else 'Une erreur est survenue'
                )
                if isinstance(response.data, dict) and 'detail' not in str(response.data):
                    custom_response_data['errors'] = response.data
            else:
                custom_response_data['success'] = False
                custom_response_data['error'] = 'Une erreur est survenue'
                response.status_code = status.HTTP_500_INTERNAL_SERVER_ERROR
            
        response.data = custom_response_data
        
    return response
from rest_framework.views import exception_handler
from rest_framework.response import Response
from rest_framework import status
from django.http import Http404
from django.core.exceptions import ValidationError
import logging

logger = logging.getLogger(__name__)


def custom_exception_handler(exc, context):
    response = exception_handler(exc, context)
    
    if response is not None:
        custom_response_data = {}
        
        if isinstance(exc, Http404):
            custom_response_data['success'] = False
            custom_response_data['error'] = 'Ressource non trouvée'
            response.status_code = status.HTTP_404_NOT_FOUND
        elif isinstance(exc, ValidationError):
            custom_response_data['success'] = False
            custom_response_data['error'] = 'Données de validation invalides'
            if hasattr(exc, 'message_dict'):
                custom_response_data['errors'] = exc.message_dict
            response.status_code = status.HTTP_400_BAD_REQUEST
        else:
            custom_response_data['success'] = False
            custom_response_data['error'] = 'Une erreur est survenue'
            response.status_code = status.HTTP_500_INTERNAL_SERVER_ERROR
            
        response.data = custom_response_data
        
    return response
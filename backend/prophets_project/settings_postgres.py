"""
PostgreSQL Database Settings
Use this configuration when psycopg2-binary is properly installed
"""

import os
from pathlib import Path

# Import the base settings
from .settings import *

# Database
# https://docs.djangoproject.com/en/4.2/ref/settings/#databases

DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'prophets_stories',
        'USER': 'root',  # Updated to match project requirements
        'PASSWORD': 'root123',  # Updated to match project requirements
        'HOST': 'localhost',
        'PORT': '5432',
    }
}
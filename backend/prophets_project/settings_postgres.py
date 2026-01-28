"""
PostgreSQL Database Settings
Use this configuration when psycopg2-binary is properly installed
"""

import os
from pathlib import Path

# Import the base settings
from .settings import *

# Override the database configuration for PostgreSQL
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'prophets_stories',
        'USER': 'postgres',
        'PASSWORD': 'root123',
        'HOST': 'localhost',
        'PORT': '5432',
    }
}
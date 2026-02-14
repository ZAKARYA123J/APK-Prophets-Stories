from django.contrib import admin
from django.urls import path, include
from drf_spectacular.views import SpectacularAPIView, SpectacularSwaggerView, SpectacularRedocView

try:
    from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView
    jwt_available = True
except ImportError:
    jwt_available = False
    TokenObtainPairView = None
    TokenRefreshView = None

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/', include('prophets_app.urls')),
]

if jwt_available:
    urlpatterns += [
        path('api/token/', TokenObtainPairView.as_view(), name='token_obtain_pair'),
        path('api/token/refresh/', TokenRefreshView.as_view(), name='token_refresh'),
    ]

urlpatterns += [
    path('api/schema/', SpectacularAPIView.as_view(), name='schema'),
    path('api/schema/swagger-ui/', SpectacularSwaggerView.as_view(url_name='schema'), name='swagger-ui'),
    path('api/schema/redoc/', SpectacularRedocView.as_view(url_name='schema'), name='redoc'),
]
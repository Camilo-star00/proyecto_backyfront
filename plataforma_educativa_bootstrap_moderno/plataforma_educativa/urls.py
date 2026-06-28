from django.contrib import admin
from django.urls import path, include
from cursos import views
from django.contrib.auth import views as auth_views

urlpatterns = [
    path('admin/', admin.site.urls),

    path('', views.home, name='home'),

    path('accounts/login/', auth_views.LoginView.as_view(
        template_name='registration/login.html'
    ), name='login'),

    path('accounts/logout/', auth_views.LogoutView.as_view(), name='logout'),

    path('accounts/registro/', views.registro, name='registro'),

    path('', include('cursos.urls')),

    # 👇 ESTA FALTABA
    path('api/', include('cursos.api_urls')),
]
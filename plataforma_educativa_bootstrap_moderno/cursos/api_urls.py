from django.urls import path
from .views import *

urlpatterns = [
    path("cursos/", CursoListCreateAPIView.as_view()),
    path("cursos/<int:pk>/", CursoRetrieveUpdateDestroyAPIView.as_view()),

    path("lecciones/", LeccionListCreateAPIView.as_view()),
    path("lecciones/<int:pk>/", LeccionRetrieveUpdateDestroyAPIView.as_view()),

    path("inscripciones/", InscripcionListCreateAPIView.as_view()),
    path("inscripciones/<int:pk>/", InscripcionRetrieveUpdateDestroyAPIView.as_view()),
]
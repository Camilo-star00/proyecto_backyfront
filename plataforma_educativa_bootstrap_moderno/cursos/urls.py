from django.urls import path
from . import views

urlpatterns = [
    path('cursos/', views.lista_cursos, name='lista_cursos'),
    path('cursos/nuevo/', views.crear_curso, name='crear_curso'),
    path('cursos/editar/<int:id>/', views.editar_curso, name='editar_curso'),
    path('cursos/eliminar/<int:id>/', views.eliminar_curso, name='eliminar_curso'),

    path('lecciones/', views.lista_lecciones, name='lista_lecciones'),
    path('lecciones/nueva/', views.crear_leccion, name='crear_leccion'),
    path('lecciones/editar/<int:id>/', views.editar_leccion, name='editar_leccion'),
    path('lecciones/eliminar/<int:id>/', views.eliminar_leccion, name='eliminar_leccion'),

    path('inscripciones/', views.lista_inscripciones, name='lista_inscripciones'),
    path('inscripciones/nueva/', views.crear_inscripcion, name='crear_inscripcion'),
    path('inscripciones/editar/<int:id>/', views.editar_inscripcion, name='editar_inscripcion'),
    path('inscripciones/eliminar/<int:id>/', views.eliminar_inscripcion, name='eliminar_inscripcion'),
]

from django import forms
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import User
from .models import Curso, Leccion, Inscripcion

class RegistroForm(UserCreationForm):
    email = forms.EmailField(required=True)

    class Meta:
        model = User
        fields = ['username', 'email', 'password1', 'password2']


class CursoForm(forms.ModelForm):
    class Meta:
        model = Curso
        fields = ['titulo', 'descripcion', 'instructor', 'categoria', 'nivel', 'duracion_horas', 'precio', 'publicado']
        widgets = {'descripcion': forms.Textarea(attrs={'rows': 4})}


class LeccionForm(forms.ModelForm):
    class Meta:
        model = Leccion
        fields = ['curso', 'titulo', 'contenido', 'video_url', 'orden', 'duracion_minutos', 'recurso_pdf', 'activa', 'resumen']
        widgets = {
            'contenido': forms.Textarea(attrs={'rows': 4}),
            'resumen': forms.Textarea(attrs={'rows': 3}),
        }


class InscripcionForm(forms.ModelForm):
    class Meta:
        model = Inscripcion
        fields = [
            'estudiante', 'curso', 'progreso_porcentaje', 'calificacion_dada',
            'comentario_resena', 'metodo_pago', 'monto_pagado', 'certificado_generado'
        ]
        widgets = {'comentario_resena': forms.Textarea(attrs={'rows': 3})}

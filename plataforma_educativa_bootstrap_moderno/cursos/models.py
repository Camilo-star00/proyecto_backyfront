from django.db import models
from django.contrib.auth.models import User

class Curso(models.Model):
    titulo = models.CharField(max_length=150)
    descripcion = models.TextField()
    instructor = models.ForeignKey(User, on_delete=models.CASCADE, related_name='cursos_creados')
    categoria = models.CharField(max_length=100)
    nivel = models.CharField(max_length=50)
    duracion_horas = models.PositiveIntegerField()
    precio = models.DecimalField(max_digits=10, decimal_places=2)
    fecha_creacion = models.DateField(auto_now_add=True)
    fecha_actualizacion = models.DateField(auto_now=True)
    publicado = models.BooleanField(default=True)

    def __str__(self):
        return self.titulo


class Leccion(models.Model):
    curso = models.ForeignKey(Curso, on_delete=models.CASCADE, related_name='lecciones')
    titulo = models.CharField(max_length=150)
    contenido = models.TextField()
    video_url = models.URLField(blank=True, null=True)
    orden = models.PositiveIntegerField()
    duracion_minutos = models.PositiveIntegerField()
    recurso_pdf = models.FileField(upload_to='lecciones/', blank=True, null=True)
    fecha_publicacion = models.DateField(auto_now_add=True)
    activa = models.BooleanField(default=True)
    resumen = models.TextField(blank=True, null=True)

    def __str__(self):
        return f"{self.curso.titulo} - {self.titulo}"


class Inscripcion(models.Model):
    estudiante = models.ForeignKey(User, on_delete=models.CASCADE, related_name='inscripciones')
    curso = models.ForeignKey(Curso, on_delete=models.CASCADE, related_name='inscripciones')
    fecha_inscripcion = models.DateField(auto_now_add=True)
    progreso_porcentaje = models.PositiveIntegerField(default=0)
    calificacion_dada = models.DecimalField(max_digits=3, decimal_places=1, null=True, blank=True)
    comentario_resena = models.TextField(blank=True, null=True)
    metodo_pago = models.CharField(max_length=50)
    monto_pagado = models.DecimalField(max_digits=10, decimal_places=2)
    certificado_generado = models.BooleanField(default=False)

    def __str__(self):
        return f"{self.estudiante.username} - {self.curso.titulo}"

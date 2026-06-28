from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from .models import Curso, Leccion, Inscripcion
from .forms import RegistroForm, CursoForm, LeccionForm, InscripcionForm
from rest_framework import generics
from .serializers import CursoSerializer
from .serializers import (
    CursoSerializer,
    LeccionSerializer,
    InscripcionSerializer,
)
def home(request):
    return render(request, 'home.html')

def registro(request):
    if request.method == 'POST':
        form = RegistroForm(request.POST)
        if form.is_valid():
            form.save()
            return redirect('login')
    else:
        form = RegistroForm()
    return render(request, 'registration/registro.html', {'form': form})

@login_required
def lista_cursos(request):
    cursos = Curso.objects.all()
    return render(request, 'cursos/lista.html', {'objetos': cursos, 'titulo': 'Cursos', 'tipo': 'curso'})

@login_required
def crear_curso(request):
    form = CursoForm(request.POST or None)
    if form.is_valid():
        form.save()
        return redirect('lista_cursos')
    return render(request, 'cursos/form.html', {'form': form, 'titulo': 'Curso'})

@login_required
def editar_curso(request, id):
    curso = get_object_or_404(Curso, id=id)
    form = CursoForm(request.POST or None, instance=curso)
    if form.is_valid():
        form.save()
        return redirect('lista_cursos')
    return render(request, 'cursos/form.html', {'form': form, 'titulo': 'Curso'})

@login_required
def eliminar_curso(request, id):
    curso = get_object_or_404(Curso, id=id)
    if request.method == 'POST':
        curso.delete()
        return redirect('lista_cursos')
    return render(request, 'cursos/eliminar.html', {'objeto': curso, 'titulo': 'Curso', 'volver': 'lista_cursos'})

@login_required
def lista_lecciones(request):
    lecciones = Leccion.objects.all()
    return render(request, 'lecciones/lista.html', {'objetos': lecciones, 'titulo': 'Lecciones', 'tipo': 'leccion'})

@login_required
def crear_leccion(request):
    form = LeccionForm(request.POST or None, request.FILES or None)
    if form.is_valid():
        form.save()
        return redirect('lista_lecciones')
    return render(request, 'lecciones/form.html', {'form': form, 'titulo': 'Lección'})

@login_required
def editar_leccion(request, id):
    leccion = get_object_or_404(Leccion, id=id)
    form = LeccionForm(request.POST or None, request.FILES or None, instance=leccion)
    if form.is_valid():
        form.save()
        return redirect('lista_lecciones')
    return render(request, 'lecciones/form.html', {'form': form, 'titulo': 'Lección'})

@login_required
def eliminar_leccion(request, id):
    leccion = get_object_or_404(Leccion, id=id)
    if request.method == 'POST':
        leccion.delete()
        return redirect('lista_lecciones')
    return render(request, 'lecciones/eliminar.html', {'objeto': leccion, 'titulo': 'Lección', 'volver': 'lista_lecciones'})

@login_required
def lista_inscripciones(request):
    inscripciones = Inscripcion.objects.all()
    return render(request, 'inscripciones/lista.html', {'inscripciones': inscripciones})

@login_required
def crear_inscripcion(request):
    form = InscripcionForm(request.POST or None)
    if form.is_valid():
        form.save()
        return redirect('lista_inscripciones')
    return render(request, 'inscripciones/form.html', {'form': form, 'titulo': 'Inscripción'})

@login_required
def editar_inscripcion(request, id):
    inscripcion = get_object_or_404(Inscripcion, id=id)
    form = InscripcionForm(request.POST or None, instance=inscripcion)
    if form.is_valid():
        form.save()
        return redirect('lista_inscripciones')
    return render(request, 'inscripciones/form.html', {'form': form, 'titulo': 'Inscripción'})

@login_required
def eliminar_inscripcion(request, id):
    inscripcion = get_object_or_404(Inscripcion, id=id)
    if request.method == 'POST':
        inscripcion.delete()
        return redirect('lista_inscripciones')
    return render(request, 'inscripciones/eliminar.html', {'inscripcion': inscripcion})
class CursoListCreateAPIView(generics.ListCreateAPIView):
    queryset = Curso.objects.all()
    serializer_class = CursoSerializer


class CursoRetrieveUpdateDestroyAPIView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Curso.objects.all()
    serializer_class = CursoSerializer
    
class LeccionListCreateAPIView(generics.ListCreateAPIView):
    queryset = Leccion.objects.all()
    serializer_class = LeccionSerializer


class LeccionRetrieveUpdateDestroyAPIView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Leccion.objects.all()
    serializer_class = LeccionSerializer


class InscripcionListCreateAPIView(generics.ListCreateAPIView):
    queryset = Inscripcion.objects.all()
    serializer_class = InscripcionSerializer


class InscripcionRetrieveUpdateDestroyAPIView(generics.RetrieveUpdateDestroyAPIView):
    queryset = Inscripcion.objects.all()
    serializer_class = InscripcionSerializer
from rest_framework import serializers
from .models import Curso, Leccion, Inscripcion


class CursoSerializer(serializers.ModelSerializer):
    class Meta:
        model = Curso
        fields = "__all__"


class LeccionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Leccion
        fields = "__all__"


class InscripcionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Inscripcion
        fields = "__all__"
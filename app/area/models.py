from django.db import models


class RegistroArea(models.Model):
    """Modelo de ejemplo — reemplazar o ampliar según la lógica del área."""

    titulo = models.CharField('Título', max_length=200)
    descripcion = models.TextField('Descripción', blank=True)
    activo = models.BooleanField('Activo', default=True)
    creado_en = models.DateTimeField('Creado', auto_now_add=True)

    class Meta:
        verbose_name = 'registro del área'
        verbose_name_plural = 'registros del área'
        ordering = ['-creado_en']

    def __str__(self):
        return self.titulo

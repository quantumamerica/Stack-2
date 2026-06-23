from django.contrib import admin

from area.models import RegistroArea


@admin.register(RegistroArea)
class RegistroAreaAdmin(admin.ModelAdmin):
    list_display = ('titulo', 'activo', 'creado_en')
    list_filter = ('activo',)
    search_fields = ('titulo', 'descripcion')

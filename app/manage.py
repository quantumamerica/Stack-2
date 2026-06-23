#!/usr/bin/env python
import os
import sys


def main():
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings')
    try:
        from django.core.management import execute_from_command_line
    except ImportError as exc:
        raise ImportError(
            'No se encontró Django. Activá el venv e instalá dependencias: '
            'cd app; .\\scripts\\setup_venv.ps1'
        ) from exc
    execute_from_command_line(sys.argv)


if __name__ == '__main__':
    main()

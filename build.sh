#!/usr/bin/env bash
set -o errexit

cd app
pip install -r requirements.txt

export DEVELOPMENT=False
export SECRET_KEY="${SECRET_KEY:-build-collectstatic}"
export DATABASE_URL="${DATABASE_URL:-postgresql://build:build@127.0.0.1:5432/stack2_build}"

python manage.py collectstatic --noinput

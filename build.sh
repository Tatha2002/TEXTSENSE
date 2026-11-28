#!/usr/bin/env bash

set -o errexit

pip install -r requirements.txt

mkdir -p /opt/render/nltk_data

python -m nltk.downloader -d /opt/render/nltk_data stopwords punkt_tab wordnet

ls -R /opt/render/nltk_data

python manage.py collectstatic --no-input
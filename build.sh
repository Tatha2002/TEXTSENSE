#!/usr/bin/env bash

set -o errexit

pip install -r requirements.txt

python -m nltk.downloader -d ./nltk_data stopwords punkt_tab wordnet

python -c "import nltk; nltk.data.path.insert(0, './nltk_data'); from nltk.corpus import stopwords; print('STOPWORDS TEST:', len(stopwords.words('english')))"

python manage.py collectstatic --no-input
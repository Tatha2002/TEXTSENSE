#!/usr/bin/env bash

set -o errexit

pip install -r requirements.txt

python -m nltk.downloader -d /opt/render/nltk_data stopwords punkt_tab wordnet
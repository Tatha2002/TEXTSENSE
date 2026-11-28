
#!/usr/bin/env bash

set -o errexit

echo "Installing dependencies..."
pip install -r requirements.txt

echo "Downloading NLTK data..."
python -m nltk.downloader -d ./nltk_data stopwords punkt_tab wordnet

echo "Testing NLTK stopwords..."
python -c "import nltk; nltk.data.path.insert(0, './nltk_data'); from nltk.corpus import stopwords; print('STOPWORDS TEST:', len(stopwords.words('english')))"

echo "Applying database migrations..."
python manage.py migrate --noinput

echo "Collecting static files..."
python manage.py collectstatic --no-input

echo "Build completed successfully!"

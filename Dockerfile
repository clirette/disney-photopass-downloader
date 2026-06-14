FROM python:3.13-slim

WORKDIR /app

RUN pip install --no-cache-dir piexif Pillow tzdata

COPY download_photos.py copy_exif.py ./

CMD ["python", "download_photos.py"]

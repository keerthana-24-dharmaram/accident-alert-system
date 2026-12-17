# Free deployment on Render (free web service: 512 MB RAM, sleeps after 15 min idle).
# 512 MB cannot hold PyTorch/YOLOv8, so this image runs the optical-flow motion model
# (DETECTOR_BACKEND=motion, CV ROC-AUC 0.76). Everything else is identical: API, live WebSocket
# alerts, admin console (/console/), alert app (/app/), demo clips (/demo/).
FROM python:3.11-slim

RUN apt-get update && apt-get install -y --no-install-recommends libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
# Large files are split into < 9 MB parts (web-upload limit); rejoin them here.
COPY *.part* start.sh /tmp/parts/
RUN cd /tmp/parts && cat app.tar.gz.part* > /tmp/app.tar.gz && tar -xzf /tmp/app.tar.gz -C /app \
    && mkdir -p /app/demo_videos \
    && cat accident_v28.mov.part* > /app/demo_videos/accident_v28.mov \
    && cat normal_v23.mov.part* > /app/demo_videos/normal_v23.mov \
    && mv start.sh /app/start.sh && rm -rf /tmp/parts /tmp/app.tar.gz

RUN pip install --no-cache-dir -r backend/requirements.txt

ENV PYTHONUNBUFFERED=1 DATA_DIR=/tmp/data DETECTOR_BACKEND=motion
EXPOSE 10000
CMD ["bash", "/app/start.sh"]

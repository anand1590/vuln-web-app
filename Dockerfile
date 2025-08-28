# ❌ Insecure, outdated base image
FROM python:3.6

# ❌ Running as root
USER root

WORKDIR /app
COPY . /app

# ❌ No version pinning for dependencies
RUN pip install -r requirements.txt

# ❌ No HEALTHCHECK, no non-root user
CMD ["python", "app.py"]

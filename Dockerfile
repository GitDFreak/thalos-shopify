FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
 && pip install --no-cache-dir -r requirements.txt

COPY . /app/thalos/

RUN useradd --create-home --uid 1000 thalos \
 && chown -R thalos:thalos /app
USER thalos

ENV PYTHONPATH=/app
ENTRYPOINT ["python", "-m", "thalos"]

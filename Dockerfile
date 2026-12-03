FROM python:3.14 AS build

RUN apt-get update && apt-get install -y \
    build-essential \
    gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src

RUN python -m venv /venv
ENV PATH="/venv/bin:$PATH"

COPY requirements.txt .
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

FROM python:3.14-alpine 

RUN addgroup -S appgroup && \
    adduser -S appuser -G appgroup

ARG APP_VERSION=dev

ENV PYTHONDONTWRITEBYTECODE=TRUE \
    APP_VERSION=${APP_VERSION}

COPY --from=build /venv /venv
ENV PATH="/venv/bin:$PATH"

WORKDIR /src

COPY main.py .

RUN chown -R appuser:appgroup /src

USER appuser

EXPOSE 5000

CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:5000", "main:app"]

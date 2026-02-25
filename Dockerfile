FROM python:3.11-alpine
LABEL maintainer="yondeveloper.com"

ENV PYTHONUNBEFFERD=1

COPY ./requirements.txt /tmp/requirements.txt
COPY ./requirement.dev.txt /tmp/requirement.dev.txt/
COPY ./app /app
WORKDIR /app
EXPOSE 8000

ARG DEV=false

RUN python -m venv /py && \
    /py/bin/pip install --upgrade pip && \
    /py/bin/pip install -r /tmp/requirements.txt && \
    if [ $DEV = "true"]; \
       then /py/bin/pip install -r /tmp/requirement.dev.txt; \
    fi && \
    rm -rf /tmp && \
    adduser \
     --disabled-password \
     --no-create-home \
      django-user

ENV PATH="/py/bin:$PATH"
USER django-user
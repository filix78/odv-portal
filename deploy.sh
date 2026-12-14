#!/bin/bash
# Deploy the application to the server

docker volume create odv-portal-db
docker build -t odv-portal:latest .
docker run -d -p 5200:8080 --env-file .env -v odv-portal-db:/app/db --name odv-portal  odv-portal:latest
.RECIPEPREFIX = >
IMAGE ?= alsalah-quran-center-db
TAG   ?= 1.0
NAME  ?= alsalah-app
PORT  ?= 8080

.PHONY: help build run stop logs health clean up down

help:
> @echo "Available commands:"
> @echo "  make build   - build the Docker image"
> @echo "  make run     - run the container on port $(PORT)"
> @echo "  make stop    - stop and remove the container"
> @echo "  make logs    - follow container logs"
> @echo "  make health  - call the /health endpoint"
> @echo "  make clean   - stop container and remove image"
> @echo "  make up      - start with docker compose"
> @echo "  make down    - stop docker compose"

build:
> docker build -t $(IMAGE):$(TAG) .

run: stop
> docker run -d --name $(NAME) -p $(PORT):80 $(IMAGE):$(TAG)

stop:
> -@docker rm -f $(NAME) >/dev/null 2>&1 || true

logs:
> docker logs -f $(NAME)

health:
> @curl -s http://localhost:$(PORT)/health; echo

clean: stop
> -docker rmi $(IMAGE):$(TAG)

up:
> docker compose up -d --build

down:
> docker compose down

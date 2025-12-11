default:
  just --list

run-dev:
  uv run uvicorn main:app --reload

docker-build:
  docker build -t fastapi-study .

docker-run:
  docker run -p 8000:8000 fastapi-study

docker-debug:
  docker run -it --entrypoint /bin/sh fastapi-study
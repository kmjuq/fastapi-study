default:
  just --list

run-dev:
  uv run uvicorn main:app --reload --host "0.0.0.0" --port 8080

docker-build:
  docker build -t fastapi-study .

docker-run:
  docker run -p 8080:80 fastapi-study
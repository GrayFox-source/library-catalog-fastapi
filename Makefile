.PHONY: docker-up docker-down docker-logs

run:
	uv run uvicorn src.library_catalog.main:app --reload

docker-up:
	docker compose up -d postgres

docker-down:
	docker compose down

docker-logs:
	docker compose logs -f postgres

.PHONY: help install setup db-start db-stop db-reset server server-prod build up down clean

help:
	@echo "Available commands:"
	@echo "  make install      - Install dependencies (bundle + yarn)"
	@echo "  make setup        - Full setup (db create + migrate + seed)"
	@echo "  make db-start     - Start PostgreSQL container"
	@echo "  make db-stop      - Stop PostgreSQL container"
	@echo "  make db-reset     - Reset database (drop, create, migrate, seed)"
	@echo "  make server       - Start development server"
	@echo "  make up          - Start Docker containers"
	@echo "  make down        - Stop Docker containers"
	@echo "  make clean       - Remove temporary files"

install:
	bundle install
	yarn install

setup:
	rails db:create
	rails db:migrate
	rails db:seed

db-start:
	docker-compose up -d

db-stop:
	docker-compose down

db-reset:
	rails db:drop db:create db:migrate

server:
	./bin/dev

server-prod:
	rails server -e production

build:
	yarn build

up:
	docker-compose up -d

down:
	docker-compose down

clean:
	rm -rf tmp/pids/server.pid
	rm -rf log/*.log

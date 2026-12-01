PUN ?= pun

.NOTPARALLEL:
.PHONY: php-style php-style-check

#-----------------------------------------------------------
# Docker
#-----------------------------------------------------------

# Start docker containers
start:
	docker compose start

# Stop docker containers
stop:
	docker compose stop

# Recreate docker containers
up:
	docker compose up -d

# Stop and remove containers and networks
down:
	docker compose down

# Stop and remove containers, networks, volumes and images
clean:
	docker compose down --rmi local -v

ultra-clean:
	rm -rf $(wildcard node_modules/)
	rm -rf $(wildcard vendor/)
	rm $(wildcard composer.lock)
	docker compose down --rmi local -v

# Restart all containers
restart: stop start

# Build and up docker containers
build:
	docker compose build --progress=plain

# Build containers with no cache option
build-no-cache:
	docker compose build --no-cache

# Build and up docker containers
rebuild: build up

env:
	[ -f .env ] && echo .env exists || cp .env.example .env

#-----------------------------------------------------------
# Linter
#-----------------------------------------------------------
php-style-check:
	$(PUN) format --test
	$(PUN) lint

php-style:
	$(PUN) format
	$(PUN) lint --fix
	$(PUN) format

stan:
	./vendor/bin/sail bin phpstan analyse

test:
	./vendor/bin/sail php artisan test

check: php-style stan test
style: php-style

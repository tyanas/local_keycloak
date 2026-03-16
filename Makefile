down:
	docker compose down

up:
	docker compose up -d keycloak

sslof:
	docker compose exec keycloak chmod +x /opt/keycloak/data/scripts/set-ssl-none.sh
	docker compose exec keycloak /opt/keycloak/data/scripts/set-ssl-none.sh

.PHONY: up down	sslof

# Start local KeyCloak

run thr container

```sh
docker compose up -d keycloak
```

Run `docker compose exec keycloak /opt/keycloak/data/scripts/set-ssl-none.sh` to disable HTTPS for the master realm.

Visit <http://localhost:8280/>. There should be one realm in the Manage realms section.

## manually import realm

```sh
docker stop keycloak
docker run --rm --entrypoint /opt/keycloak/bin/kc.sh -v "$(pwd)/data:/opt/keycloak/data" quay.io/keycloak/keycloak:26.5.5 import --file /opt/keycloak/data/import/realm-export.json --override true
docker start keycloak
```

Wait for it to start.

Visit <http://localhost:8280/>. There should be one new realm "test-fed-auth" (same string as in the `"realm"` key fro the `data/import/realm-export.json` file) in the Manage realms section.

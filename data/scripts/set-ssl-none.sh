#!/bin/bash
set -e

# If CI/CD is required for thie install curl and  uncomment the lines below
# Otherwise assume that Keycloak is already up and running and the script will be executed in the container
# Wait for Keycloak to be up
# until curl -s http://localhost:8080/ > /dev/null; do
#   echo "Waiting for Keycloak..."
#   sleep 2
# done

/opt/keycloak/bin/kcadm.sh config credentials --server http://localhost:8080 --realm master --user $KC_BOOTSTRAP_ADMIN_USERNAME --password $KC_BOOTSTRAP_ADMIN_PASSWORD
/opt/keycloak/bin/kcadm.sh update realms/master -s sslRequired=NONE

#!/usr/bin/env bash

## Description: Install Oro Application.
## Usage: oro-install
## Example: "ddev oro-install"

ddev psql -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname ='db'" 1>/dev/null 2>/dev/null || true
ddev exec dropdb "db"
ddev exec createdb "db"
ddev psql -d "db" -c 'CREATE EXTENSION IF NOT EXISTS "uuid-ossp"'

ddev cache
ddev exec rm -rf ./var/data/attachments
ddev exec php "bin/console" oro:install \
              --application-url="https://${DDEV_PROJECT}.local" \
              --user-name=admin \
              --user-email=admin@example.com \
              --user-firstname=Admin \
              --user-lastname=Admin \
              --user-password=admin \
              --organization-name=Oro \
              --timeout=7200 \
              -vvv -n
ddev assets

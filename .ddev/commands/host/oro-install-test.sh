#!/usr/bin/env bash

## Description: Install Oro Test environment
## Usage: oro-install-test
## Example: "ddev oro-install-test"

ddev psql -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname ='db_test'"
ddev exec dropdb "db_test"
ddev exec createdb "db_test"
ddev psql -d "db_test" -c 'CREATE EXTENSION IF NOT EXISTS "uuid-ossp"'

ddev exec rm -rf ./var/cache/te*
ddev exec php "bin/console" oro:install -e test --timeout 7200 --skip-download-translations -vvv

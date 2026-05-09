#!/usr/bin/env bash

## Description: Run PHP CS Fixer
## Usage: lint [--fix]
## Example: "ddev lint"
##          "ddev lint --fix"

if [ "$1" = "--fix" ]; then
    ddev exec PHP_CS_FIXER_IGNORE_ENV=1 bin/php-cs-fixer fix
else
    ddev exec PHP_CS_FIXER_IGNORE_ENV=1 bin/php-cs-fixer fix --dry-run --diff
fi

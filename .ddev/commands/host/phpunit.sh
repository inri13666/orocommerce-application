#!/usr/bin/env bash

## Description: Run Phpunit tests
## Usage: phpunit
## Example: "ddev phpunit --testsuite=unit"
##          "ddev phpunit --testsuite=functional"
##          "ddev phpunit ./vendor/oro/commerce/src/Oro/Bundle/CatalogBundle/Tests/Functional/"
##          "ddev phpunit ./vendor/oro/commerce/src/Oro/Bundle/CatalogBundle/Tests/Functional/Action/CategoryActionTest.php"

ddev exec php bin/phpunit "$@"

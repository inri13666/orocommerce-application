#!/usr/bin/env bash

## Description: Loads translations and rebuilds translation cache.
## Usage: translations
## Example: "ddev translations"

ddev exec "php bin/console oro:translation:load $*"
ddev exec "php bin/console oro:translation:rebuild-cache $*"

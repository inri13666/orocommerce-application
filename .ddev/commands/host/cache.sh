#!/usr/bin/env bash

## Description: Removes all cache folders
## Usage: cache
## Example: "ddev cache"

ddev exec rm -rf ./var/cache/de* ./var/cache/te* ./var/cache/pr*

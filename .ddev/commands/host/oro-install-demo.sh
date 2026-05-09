#!/usr/bin/env bash

## Description: Install Oro Application with demo data.
## Usage: oro-install-demo
## Example: "ddev oro-install-demo"

ddev oro-install
ddev app oro:migration:data:load --fixtures-type=demo -vvv
ddev translations
ddev app oro:message-queue:consume --stop-when-unique-jobs-processed -vv
ddev launch

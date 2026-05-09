OroCommerce Sample Application DDEV Setup
==============================

## Requirements

- DDEV installed and configured on your machine
- Docker installed and configured on your machine

## Quick start

```bash
cp .ddev/.homeadditions/.composer/auth.json.dist .ddev/.homeadditions/.composer/auth.json
sed -i "s/GITHUB_TOKEN/<your_github_access_token>/" .ddev/.homeadditions/.composer/auth.json
sed -i "s/GITLAB_TOKEN/<your_gitlab_access_token>/" .ddev/.homeadditions/.composer/auth.json
cp .env-app.ddev .env-app.local
ddev start
ddev oro-install-demo
cp .ddev/config.web_extra_daemons.yaml.dist .ddev/config.web_extra_daemons.local.yml
ddev restart
ddev launch
```

### Host setup

This step is required to make available all composer's packages on host machine for development

```bash
composer selfupdate --2.2
composer install --ignore-platform-reqs --no-scripts
```

## Setup test env

```bash
cp .env-app.ddev-test .env-app.test.local
ddev start
ddev oro-install-test
ddev phpunit
```

## Run tests

```bash
ddev phpunit --testsuite=unit --stop-on-failure
ddev phpunit --testsuite=functional --stop-on-failure
```

## Commands

Run commands `ddev <command> <args>`

| Command          | Description                         | 
|------------------|-------------------------------------|
| oro-install      | Installs clean application          |
| oro-install-demo | Installs application with demo data |
| oro-install-test | Installs application for tests      |
| cache            | Clears application cache            |
| assets           | Builds all necessary assets         |
| transaltions     | Rebuilds translations cache         |
| lint             | Run PHP CS Fixer                    |
| phpunit          | Run PHPUnit test(s)                 |

## Links

- [DDEV Documentation](https://ddev.readthedocs.io/en/stable/)
- [Docker Documentation](https://docs.docker.com/)

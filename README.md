# About

This repository concerns all the database related stuffs like backup, migration system and database schemas.

## Deployement
For this database we'll only use docker. It ensure a consistent and stable build environment.

To run the compose network
```bash
podman-compose -d
```

## Backup
The backup schedule is defined by a cron job in .docker/ directory

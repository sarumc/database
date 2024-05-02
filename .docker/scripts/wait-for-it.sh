#!/bin/bash

set -e

host="$1"
shift

# shellcheck disable=SC2124
cmd="$@"

# Check if mysql command exists
if ! command -v mysql &> /dev/null
then
    echo "mysql command could not be found"
    exit
fi

until mysql -h"$host" -P3306 -uroot -p"${DB_ROOT_PASSWORD}" -e 'SELECT 1'; do
  >&2 echo "Database is unavailable - sleeping"
  sleep 1
done

>&2 echo "Database is up - executing command"
exec "$cmd"
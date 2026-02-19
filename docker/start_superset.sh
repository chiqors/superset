#!/bin/bash
set -e

superset db upgrade

if ! superset fab list-users | grep -q "^${ADMIN_USERNAME}\b"; then
  superset fab create-admin --username "${ADMIN_USERNAME}" --firstname Superset --lastname Admin --email "${ADMIN_EMAIL}" --password "${ADMIN_PASSWORD}"
fi

superset init

superset set_database_uri -d DuckDB-memory -u duckdb:///:memory: || true

if [ -n "${STARROCKS_URI:-}" ]; then
  superset set_database_uri -d "${STARROCKS_DB_NAME:-StarRocks-analytics}" -u "${STARROCKS_URI}"
  superset shell <<PY
import sys
sys.path.append("/app")
import bootstrap_starrocks
bootstrap_starrocks.enable_dml("${STARROCKS_DB_NAME:-StarRocks-analytics}")
PY
fi

gunicorn -w 4 -k sync --timeout 300 -b 0.0.0.0:8088 "superset.app:create_app()"

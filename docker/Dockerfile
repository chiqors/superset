FROM apache/superset:6.0.0

USER root

RUN . /app/.venv/bin/activate && uv pip install --no-cache-dir duckdb==1.4.3 duckdb-engine==0.17.0 pyhive psycopg2-binary starrocks mysqlclient

COPY --chown=superset superset_config.py /app/
COPY --chown=superset start_superset.sh /app/
RUN chmod +x /app/start_superset.sh
ENV SUPERSET_CONFIG_PATH=/app/superset_config.py

USER superset

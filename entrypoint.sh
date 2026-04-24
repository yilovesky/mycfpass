#!/bin/sh
set -e
mkdir -p "${DATA_DIR:-/data}"
mkdir -p "${DATA_DIR:-/data}/history_logs"
ROLE="${APP_ROLE:-web}"
if [ "$ROLE" = "scheduler" ]; then
  while true; do
    python scheduler.py
    sleep "${SCHEDULER_INTERVAL:-1800}"
  done
else
  exec streamlit run app.py --server.port "${PORT:-7860}" --server.address 0.0.0.0
fi

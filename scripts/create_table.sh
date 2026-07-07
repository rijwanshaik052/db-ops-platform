#1/bin/bash

#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config/config.sh"

psql -U "$DB_USER" \
     -d "$DB_NAME" <<EOF

CREATE TABLE IF NOT EXISTS server_health (
    id SERIAL PRIMARY KEY,
    hostname VARCHAR(100),
    cpu_usage NUMERIC,
    memory_usage NUMERIC,
    disk_usage NUMERIC,
    collected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


EOF

echo "Table verification completed."
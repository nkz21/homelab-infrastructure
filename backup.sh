#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

source .env

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="${BACKUP_PATH:-/srv/tools/backup/archives/monitoring}"
mkdir -p "$BACKUP_DIR"

echo "💾 Backup Monitoring Stack - $TIMESTAMP"

# Backup Grafana
docker exec tools-grafana-prod grafana-cli admin backup \
    /var/lib/grafana/backup_${TIMESTAMP}.tar.gz || true

# Backup config + data
tar -czf "$BACKUP_DIR/monitoring_${TIMESTAMP}.tar.gz" \
    --exclude='data/prometheus' \
    --exclude='data/logs' \
    config/ data/grafana/ docker-compose.yml .env.example

# Nettoyage ancien backups
find "$BACKUP_DIR" -name "monitoring_*.tar.gz" -mtime +${BACKUP_RETENTION_DAYS:-30} -delete

echo "✅ Backup terminé: $BACKUP_DIR/monitoring_${TIMESTAMP}.tar.gz"

#!/usr/bin/env bash
set -euo pipefail
: "${WP_PATH:?Set WP_PATH to the WordPress installation path}"
: "${BACKUP_DIR:?Set BACKUP_DIR to a writable backup directory}"
mkdir -p "$BACKUP_DIR"
timestamp=$(date +%Y%m%d-%H%M%S)
wp --path="$WP_PATH" db export "$BACKUP_DIR/database-$timestamp.sql"
wp --path="$WP_PATH" core update-db
wp --path="$WP_PATH" plugin update --all
wp --path="$WP_PATH" cache flush
printf "Deployment completed: %s\n" "$timestamp"

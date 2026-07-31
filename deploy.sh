#!/usr/bin/env bash
set -euo pipefail

: "${WP_PATH:?Set WP_PATH to the WordPress installation path}"

wp --path="$WP_PATH" core update-db
wp --path="$WP_PATH" plugin status
wp --path="$WP_PATH" cache flush

echo "Deployment verification complete."

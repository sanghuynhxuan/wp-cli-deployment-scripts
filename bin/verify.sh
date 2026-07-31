#!/usr/bin/env bash
set -euo pipefail
: "${WP_PATH:?Set WP_PATH to the WordPress installation path}"
wp --path="$WP_PATH" core verify-checksums
wp --path="$WP_PATH" plugin status
wp --path="$WP_PATH" option get home
printf "Verification passed.\n"

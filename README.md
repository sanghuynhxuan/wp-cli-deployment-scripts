# WP-CLI Deployment Scripts

Operational scripts for a cautious WordPress update flow.

```bash
export WP_PATH=/path/to/wordpress
export BACKUP_DIR=/path/to/backups
bash bin/deploy.sh
bash bin/verify.sh
```

Run on staging first and adapt the update policy to the client’s release process.

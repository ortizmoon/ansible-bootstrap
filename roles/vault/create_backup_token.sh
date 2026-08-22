#!/bin/bash
set -euo pipefail

ssh root@<IP> bash -s <<'REMOTE'

export VAULT_ADDR="http://127.0.0.1:8200"
export VAULT_TOKEN=$(cat ~/.vault-token)

vault policy write backup - <<'EOF'
path "sys/storage/raft/snapshot" {
  capabilities = ["read"]
}
EOF

vault token create \
  -policy="backup" \
  -period=0 \
  -no-default-policy \
  -field=token > /tmp/backup-token

REMOTE

scp root@<IP>:/tmp/backup-token .
cat backup-token
ssh root@<IP> "rm /tmp/backup-token"
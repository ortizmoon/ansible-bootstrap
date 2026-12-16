#!/bin/bash
set -euo pipefail

ssh root@192.168.10.200 bash -s <<'REMOTE'

export VAULT_ADDR="http://127.0.0.1:8200"
export VAULT_TOKEN=$(cat ~/.vault-token)

vault policy write terraform-vault-admin - <<'EOF'
path "auth/*" {
  capabilities = ["create", "read", "update", "delete", "list", "sudo"]
}

path "sys/auth/*" {
  capabilities = ["create", "read", "update", "delete", "sudo"]
}

path "sys/mounts/*" {
  capabilities = ["create", "read", "update", "delete", "sudo"]
}

path "sys/policy/*" {
  capabilities = ["create", "read", "update", "delete", "list"]
}

path "sys/policies/acl/*" {
  capabilities = ["create", "read", "update", "delete", "list"]
}
EOF

vault token create \
  -policy="terraform-vault-admin" \
  -period=8760h \
  -field=token > /tmp/tf-bootstrap-token

REMOTE

scp root@192.168.10.200:/tmp/tf-bootstrap-token .
cat tf-bootstrap-token
ssh root@192.168.10.200 "rm /tmp/tf-bootstrap-token"
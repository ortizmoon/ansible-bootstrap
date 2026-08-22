# Vault

Устанавливает и настраивает HashiCorp Vault с бэкапом снапшотов в Cloudflare R2.

## Порядок действий:

### 1. Прогнать роль

### 2. Инициализировать Vault

```bash
export VAULT_ADDR=http://127.0.0.1:8200
vault operator init
```

### 3. Распечатать Vault

```bash
vault operator unseal (3 раза)
```

### 4. Создать токен для бэкапа скриптом (предварительно скопировать на сервер)

```bash
./create_backup_token.sh
```

### 5. Положить креды в vault.yml и перепрогнать роль

Бэкап будет запускаться ежедневно в 04:00


## Восстановить из снапшота

```bash
rclone copy r2:bootstrap-backups/vault/vault-snapshot-YYYYMMDDHHMMSS.snap /tmp/

vault operator raft snapshot restore /tmp/vault-snapshot-YYYYMMDDHHMMSS.snap
```
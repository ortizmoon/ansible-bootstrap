# Vault

Устанавливает и настраивает HashiCorp Vault, ставит скрипт восстановления снапшотов из Cloudflare R2.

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

### 4. Выпустить токен для репозитория platform/vault

На сервере должен лежать `~/.vault-token` после `vault login`. Скрипт запускается с ноута:

```bash
./bootstr_auth.sh
```

Токен положить в переменную `VAULT_TOKEN` проекта `platform/vault` в GitLab.

### 5. Запустить пайплайн platform/vault

Политики, роли и монты накатываются оттуда. Бэкап там же, по расписанию.


## Восстановить из снапшота

```bash
export VAULT_TOKEN=...
/usr/local/bin/vault-restore-r2.sh
```

Без аргумента берётся последний снапшот из R2, конкретный передаётся именем:

```bash
/usr/local/bin/vault-restore-r2.sh vault-snapshot-YYYYMMDDHHMMSS.snap
```

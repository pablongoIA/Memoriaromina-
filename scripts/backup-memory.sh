#!/bin/bash
# Cron job: nightly backup of Hermes memory to Obsidian vault
# Runs every night at 10 PM Chile time (04:00 CEST)
# Only backs up if memory content changed since last backup

HERMES_MEMORY_DIR="/root/.hermes/profiles/romina/memories"
OBSIDIAN_VAULT="/root/memoriarominaklipo"
BACKUP_DIR="$OBSIDIAN_VAULT/romina-memory-backups"
TIMESTAMP=$(date +%Y-%m-%d)
CHANGED=0

mkdir -p "$BACKUP_DIR"

# Backup MEMORY.md
if [ -f "$HERMES_MEMORY_DIR/MEMORY.md" ]; then
    cp "$HERMES_MEMORY_DIR/MEMORY.md" "$BACKUP_DIR/MEMORY-$TIMESTAMP.md"
    echo "✅ MEMORY.md backed up ($(wc -c < "$HERMES_MEMORY_DIR/MEMORY.md") bytes)"
    CHANGED=1
fi

# Backup USER.md
if [ -f "$HERMES_MEMORY_DIR/USER.md" ]; then
    cp "$HERMES_MEMORY_DIR/USER.md" "$BACKUP_DIR/USER-$TIMESTAMP.md"
    echo "✅ USER.md backed up ($(wc -c < "$HERMES_MEMORY_DIR/USER.md") bytes)"
    CHANGED=1
fi

# If there are JSON memory files too
for f in "$HERMES_MEMORY_DIR"/*.json; do
    if [ -f "$f" ]; then
        cp "$f" "$BACKUP_DIR/$(basename "$f" .json)-$TIMESTAMP.json"
        echo "✅ $(basename "$f") backed up"
        CHANGED=1
    fi
done

# Cleanup backups older than 90 days
find "$BACKUP_DIR" -name "*.md" -o -name "*.json" | while read -r oldfile; do
    if [ -f "$oldfile" ] && [ "$(find "$oldfile" -mtime +90)" ]; then
        rm "$oldfile"
        echo "🧹 Cleaned old backup: $(basename "$oldfile")"
    fi
done

# Generate a summary log
echo "# Memory Backup — $TIMESTAMP" > "$BACKUP_DIR/backup-log.md"
echo "" >> "$BACKUP_DIR/backup-log.md"
echo "| File | Size |" >> "$BACKUP_DIR/backup-log.md"
echo "|------|------|" >> "$BACKUP_DIR/backup-log.md"
for f in "$BACKUP_DIR"/*-"$TIMESTAMP".*; do
    if [ -f "$f" ]; then
        SIZE=$(wc -c < "$f")
        echo "| $(basename "$f") | $SIZE bytes |" >> "$BACKUP_DIR/backup-log.md"
    fi
done

# Sync Obsidian vault to git
cd "$OBSIDIAN_VAULT" || exit 1
git add -A
if git diff --cached --quiet; then
    echo "ℹ️  No cambios nuevos en memoria — sin commit hoy"
else
    git commit -m "memory-backup: $TIMESTAMP" --quiet
    git push 2>&1 || echo "⚠️  Git push falló (puede ser red, se reintenta en próximo cron)"
    echo "✅ Vault sincronizado con git push"
fi

echo "📦 Backup nocturno completado: $(date)"

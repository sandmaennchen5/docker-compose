#!/usr/bin/env bash

set -e

echo "======================================"
echo " Mail Gateway starting..."
echo "======================================"

mkdir -p \
    /runtime \
    /runtime/getmail \
    /runtime/msmtp \
    /runtime/status \
    /logs \
    /var/spool/msmtp

# The dedicated spool may retain msmtpq's empty lock directory after an
# abrupt stop. Recover it before Supervisor starts any queue workers.
if [ -d /var/spool/msmtp/.lock ]; then
    if rmdir /var/spool/msmtp/.lock; then
        echo "Removed stale msmtpq queue lock."
    else
        echo "WARNING: Could not remove stale msmtpq queue lock." >&2
    fi
fi

touch /runtime/status/status.json

# Pre-create log files so they have correct ownership
touch /logs/scheduler.log /logs/web.log /logs/scheduler.err /logs/web.err

# Ensure correct ownership and permissions for non-root scheduler execution
chown -R mail:mail /runtime /logs /var/spool/msmtp 2>/dev/null || true
chmod -R u+w,g+w /runtime /logs /var/spool/msmtp 2>/dev/null || true
chmod 775 /logs 2>/dev/null || true

echo "Checking configuration..."

if [ ! -f /config/config.yaml ]; then
    echo "ERROR: /config/config.yaml not found!"
    exit 1
fi

if [ ! -f /config/accounts.yaml ]; then
    echo "ERROR: /config/accounts.yaml not found!"
    exit 1
fi

echo "Generating runtime configuration..."

python3 /opt/mail-gateway/app/generator.py

echo "Starting Supervisor..."

exec /usr/bin/supervisord -c /opt/mail-gateway/supervisord.conf

#!/bin/sh
set -eu

uid=${PUID:-1000}
gid=${PGID:-1000}

case "$uid" in
    ''|0*|*[!0-9]*) echo "PUID must be a positive numeric UID" >&2; exit 1 ;;
esac
case "$gid" in
    ''|0*|*[!0-9]*) echo "PGID must be a positive numeric GID" >&2; exit 1 ;;
esac

if ! getent group "$gid" >/dev/null; then
    groupadd -g "$gid" "sourcegit-$gid"
fi
if [ "$(id -u sourcegit)" != "$uid" ] || [ "$(id -g sourcegit)" != "$gid" ]; then
    usermod -u "$uid" -g "$gid" sourcegit
fi

home=/home/sourcegit
if [ "$(stat -c '%u:%g' "$home")" != "$uid:$gid" ]; then
    chown -R --no-dereference "$uid:$gid" "$home"
fi

rm -f /tmp/sourcegit.Xauthority
export HOME=$home USER=sourcegit LOGNAME=sourcegit
exec gosu sourcegit xvfb-run -n 99 -f /tmp/sourcegit.Xauthority \
    -s '-screen 0 1600x900x24 -nolisten tcp' /bin/sh /usr/local/bin/start.sh

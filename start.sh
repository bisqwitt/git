#!/bin/sh
set -eu
(
  until wget -q -O /dev/null http://127.0.0.1:3000/api/healthz; do sleep 3; done
  admin() { su-exec git gitea --config /data/gitea/conf/app.ini admin user "$@"; }
  users=$(admin list)
  if ! echo "$users" | grep -qw bisqwitt; then
    admin create --username bisqwitt --email bisqwitt@git.bisqwitt.dev --admin --password "$INITIAL_PASSWORD" --must-change-password=true
  fi
  if ! echo "$users" | grep -qw buglab; then
    admin create --username buglab --email buglab@git.bisqwitt.dev --password "$MIRROR_PASSWORD" --must-change-password=false
  fi
  echo "Git accounts ready"
) &
unset INITIAL_PASSWORD MIRROR_PASSWORD
exec /usr/bin/entrypoint /bin/s6-svscan /etc/s6

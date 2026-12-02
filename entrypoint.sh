#!/bin/bash
set -e

service tor start

/usr/sbin/sshd

while [ ! -f /var/lib/tor/ft_onion/hostname ]; do
    sleep 1
done

echo "Dirección Onion: $(cat /var/lib/tor/ft_onion/hostname)"

exec nginx -g "daemon off;"
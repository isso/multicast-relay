#!/bin/sh
# Remove multicast-relay from OpenWrt
set -e

/etc/init.d/multicast-relay stop 2>/dev/null || true
/etc/init.d/multicast-relay disable 2>/dev/null || true

rm -f /usr/bin/multicast-relay.py
rm -f /etc/init.d/multicast-relay
rm -f /etc/hotplug.d/iface/99-multicast-relay

echo "multicast-relay uninstalled."

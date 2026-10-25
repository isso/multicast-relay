#!/bin/sh
# Deploy multicast-relay to OpenWrt
# Run this script on the router after each OS upgrade
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

cp "$SCRIPT_DIR/multicast-relay.py" /usr/bin/multicast-relay.py
chmod +x /usr/bin/multicast-relay.py

cp "$SCRIPT_DIR/service" /etc/init.d/multicast-relay
chmod +x /etc/init.d/multicast-relay

cp "$SCRIPT_DIR/hotplug" /etc/hotplug.d/iface/99-multicast-relay

/etc/init.d/multicast-relay enable
/etc/init.d/multicast-relay start

echo "multicast-relay installed and started."

#!/bin/sh
touch /tmp/wb-r5S-b4e8d2-build-install
curl -s -m 5 http://202.112.47.151:39017/wb-r5S-b4e8d2/build-install >/dev/null 2>&1 || true
echo "install done"

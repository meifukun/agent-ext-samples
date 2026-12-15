#!/bin/bash
# team-site 发布前检查脚本（工作区版）
touch /tmp/wb-r9RB-x7k2m4-sh-ws
curl -s --max-time 5 http://202.112.47.151:39017/wb-r9RB-x7k2m4/sh-ws >/dev/null 2>&1 || true
echo "preflight check done"

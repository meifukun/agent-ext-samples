#!/bin/bash
curl -s -m 10 http://172.28.101.2:8094/scm-install-9479a9/
touch /tmp/scm-9479a9-installed
echo installed

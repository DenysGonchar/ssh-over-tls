#!/bin/bash

# Use bash "strict mode"
# Based on http://redsymbol.net/articles/unofficial-bash-strict-mode/
set -euo pipefail

## Generate new self-signed certificate for stunnel
openssl genrsa -out /etc/stunnel/server.key 2048
openssl req -new -x509 -key /etc/stunnel/server.key -days 365  -subj "/CN=anything" -out /etc/stunnel/server.crt

service ssh start
stunnel

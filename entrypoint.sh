#!/bin/sh
sed -e "s|PORT_PLACEHOLDER|${PORT:-443}|g" \
  -e "s|UUID_PLACEHOLDER|${UUID}|g" \
  -e "s|PATH_PLACEHOLDER|${WS_PATH:-ws}|g" \
  /etc/xray/config.json.template >/etc/xray/config.json
exec xray run -config /etc/xray/config.json

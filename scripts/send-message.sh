#!/bin/bash
set -euo pipefail

# Load Lua config
source ./scripts/lua-config-parser.sh
load_lua_vars config.lua

# Define the message first
message="$1"

# Optional: print what will be sent
echo "Broker: $broker"
echo "Topic:  $topic"
echo "Device: $device_id"
echo "URL:    mqtt://$broker/$topic"
echo "Message: $message"

# Send the message
curl -u "$mqtt_user:$mqtt_pass" \
     -d "$message" \
     "mqtt://$broker/$topic" \
     -v

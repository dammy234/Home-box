# home-box

Dammy's home deployment monorepo (Docker stacks + scripts).

## Folder layout
- stacks/00-networks
- stacks/nodered
- stacks/mosquitto
- stacks/influxdb2
- stacks/homeassistant
- stacks/esphome
- stacks/ollama
- stacks/open-webui
- stacks/portainer
- stacks/vibe-starter
- scripts/

## Quick start on a new server
1. Install Docker
2. Clone repo
3. Create required host folders (example):
   - /opt/nodered_data
   - /opt/homeassistant
   - /opt/esphome
   - /srv/mosquitto/config/mosquitto.conf

4. Create the shared network:
   docker network create iot_net || true

5. Bring up stacks:
   cd stacks/<stack>
   ../../scripts/compose.sh up -d

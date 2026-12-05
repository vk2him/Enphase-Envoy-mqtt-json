#!/usr/bin/with-contenv bashio

# ENVOY_PASSWORD is no longer used: the script derives the installer password
# from the Envoy serial number. Drop it from saved options so the Supervisor
# stops warning that it is not in the schema.
if bashio::jq.exists "$(bashio::app.options)" ".ENVOY_PASSWORD"; then
    bashio::log.info "Removing obsolete option ENVOY_PASSWORD"
    bashio::app.option 'ENVOY_PASSWORD'
fi

python3 -u envoy_to_mqtt_json.py

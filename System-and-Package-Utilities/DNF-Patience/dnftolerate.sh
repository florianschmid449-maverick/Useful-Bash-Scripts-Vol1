#!/bin/bash

# Define the config file path
CONF_FILE="/etc/dnf/dnf.conf"

# Function to update or add dnf settings
update_dnf_setting() {
    local key=$1
    local value=$2

    if grep -q "^${key}=" "$CONF_FILE"; then
        # Key exists, so update it
        sudo sed -i "s/^${key}=.*/${key}=${value}/" "$CONF_FILE"
    else
        # Key doesn't exist, append it to the end of the file
        echo "${key}=${value}" | sudo tee -a "$CONF_FILE" > /dev/null
    fi
}

echo "Optimizing DNF for patient connections..."

# Apply your requested settings
update_dnf_setting "minrate" "1000"
update_dnf_setting "timeout" "60"
update_dnf_setting "retries" "10"
update_dnf_setting "keepcache" "True"

echo "Done! Fedora will now be significantly more persistent with downloads."

#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# ynh_config_add creates files owned by $app with 0600 permissions,
# which nginx cannot read (403). Expose the generated frontend config.
_expose_config_js() {
    chown "$app:www-data" "$install_dir/www/config/config.js"
    chmod 0640 "$install_dir/www/config/config.js"
}

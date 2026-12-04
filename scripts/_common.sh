#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# Public base URL (incl. sub path) used by the app for QR codes and join links.
# Must be called after the helpers are sourced, so that $domain and $path are defined.
_set_public_url() {
    public_url="https://${domain}${path%/}"
}

# Show the app logo on the tile in the YunoHost portal.
# Keeps a logo that is already set (e.g. a custom one chosen by the admin), unless its file is missing.
_set_portal_logo() {
    local logo="../conf/logo.png"
    # In the restore context, the package files live in ../settings
    [ -e "$logo" ] || logo="../settings/conf/logo.png"

    local current
    current=$(yunohost user permission info "$app.main" --output-as json --quiet | jq -r '.logo_hash // empty')
    if [ -n "$current" ] && [ -e "/usr/share/yunohost/applogos/$current.png" ]; then
        return 0
    fi
    yunohost user permission update "$app.main" --logo "$logo"
}

_install_node_dependencies() {
    pushd "$install_dir" >/dev/null
    ynh_hide_warnings ynh_exec_as_app npm ci --omit=dev --no-audit --no-fund --cache="$install_dir/.npm-cache"
    popd >/dev/null
    ynh_safe_rm "$install_dir/.npm-cache"
}

#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# Public base URL (incl. sub path) used by the app for QR codes and join links.
# Must be called after the helpers are sourced, so that $domain and $path are defined.
_set_public_url() {
    public_url="https://${domain}${path%/}"
}

_install_node_dependencies() {
    pushd "$install_dir" >/dev/null
    ynh_hide_warnings ynh_exec_as_app npm ci --omit=dev --no-audit --no-fund --cache="$install_dir/.npm-cache"
    popd >/dev/null
    ynh_safe_rm "$install_dir/.npm-cache"
}

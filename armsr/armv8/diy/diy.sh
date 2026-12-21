#!/bin/bash
set -e

# Nikki is maintained as a dedicated feed. Keep the entry idempotent because
# this script may be rerun in an existing build tree.
nikki_feed='src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main'
grep -Fqx "$nikki_feed" feeds.conf.default || printf '%s\n' "$nikki_feed" >> feeds.conf.default

clone_dir="$(mktemp -d)"
trap 'rm -rf "$clone_dir"' EXIT
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 "$clone_dir/amlogic"
cp -rf "$clone_dir/amlogic/luci-app-amlogic" feeds/luci/applications/

# Replace the feed's Argon with the official package, which includes settings.
git clone https://github.com/jerrykuku/luci-theme-argon --single-branch --depth=1 "$clone_dir/argon"
# Fresh firmware does not need the legacy settings migration package.
rm -rf "$clone_dir/argon/compat"
rm -rf feeds/luci/themes/luci-theme-argon feeds/luci/applications/luci-app-argon-config
mv "$clone_dir/argon" feeds/luci/themes/luci-theme-argon

# Keep only Argon and omit the unused PPP protocol UI from LuCI collections.
# Both collection layouts are supported by the selectable firmware branches.
for collection in feeds/luci/collections/luci/Makefile feeds/luci/collections/luci-light/Makefile; do
    if [ -f "$collection" ]; then
        sed -i 's/+luci-theme-bootstrap/+luci-theme-argon/g; s/default Bootstrap theme/default Argon theme/g; /+luci-proto-ppp/d' "$collection"
    fi
done

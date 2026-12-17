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

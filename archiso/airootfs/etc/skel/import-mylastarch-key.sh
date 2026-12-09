#!/usr/bin/env bash
set -Eeuo pipefail

KEY_FILE='/usr/share/pacman/keyrings/mylastarch-transition-keyring.asc'
OLD_FINGERPRINT='97EFD43528962710B9E6ED2EC8B25E49B0428123'
NEW_FINGERPRINT='8AAE0E318E1D0CC67E0701D61586944F88E28C65'

[[ -f $KEY_FILE ]] || {
    printf 'Public-key file not found: %s\n' "$KEY_FILE" >&2
    exit 1
}

sudo pacman-key --add "$KEY_FILE"
sudo pacman-key --lsign-key "$OLD_FINGERPRINT"
sudo pacman-key --lsign-key "$NEW_FINGERPRINT"
sudo pacman-key --finger "$NEW_FINGERPRINT"

printf 'MyLastArch and SunisUpOS repository keys are trusted.\n'

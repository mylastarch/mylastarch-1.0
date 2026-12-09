#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
KEY_FILE="${SCRIPT_DIR}/keys/mylastarch-transition-keyring.asc"
OLD_FINGERPRINT='97EFD43528962710B9E6ED2EC8B25E49B0428123'
NEW_FINGERPRINT='8AAE0E318E1D0CC67E0701D61586944F88E28C65'

[[ -f $KEY_FILE ]] || {
    printf 'Public-key file not found: %s\n' "$KEY_FILE" >&2
    exit 1
}

mapfile -t fingerprints < <(
    gpg --batch --show-keys --with-colons "$KEY_FILE" |
        awk -F: '$1 == "fpr" { print $10 }'
)

contains_fingerprint() {
    local expected=$1
    local fingerprint
    for fingerprint in "${fingerprints[@]}"; do
        [[ $fingerprint == "$expected" ]] && return 0
    done
    return 1
}

contains_fingerprint "$OLD_FINGERPRINT" || {
    printf 'The bundled keyring does not contain expected fingerprint %s\n' \
        "$OLD_FINGERPRINT" >&2
    exit 1
}
contains_fingerprint "$NEW_FINGERPRINT" || {
    printf 'The bundled keyring does not contain expected fingerprint %s\n' \
        "$NEW_FINGERPRINT" >&2
    exit 1
}

printf 'Importing the verified MyLastArch and SunisUpOS public keys\n'
sudo pacman-key --add "$KEY_FILE"
sudo pacman-key --lsign-key "$OLD_FINGERPRINT"
sudo pacman-key --lsign-key "$NEW_FINGERPRINT"
sudo pacman-key --finger "$NEW_FINGERPRINT"

printf 'SunisUpOS repository signing key is now trusted.\n'

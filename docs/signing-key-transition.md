# SunisUpOS repository signing-key transition

SunisUpOS packages use this signing key beginning with the rebranding release:

- identity: `SunisUpOS Package Signing <mylastarch@dccathome.com>`
- fingerprint: `8AAE 0E31 8E1D 0CC6 7E07 01D6 1586 944F 88E2 8C65`
- expiration: 2029-12-08

The previous MyLastArch public key remains in the distribution keyring so
older packages and signatures continue to verify:

- fingerprint: `97EF D435 2896 2710 B9E6 ED2E C8B2 5E49 B042 8123`

## Existing installations

Existing installations must trust the new public key before installing the
first repository package signed by it. From a current checkout of this
repository, run:

```sh
./trust-sunisupos-key.sh
```

The helper verifies that the bundled public-key file contains both expected
fingerprints before importing and locally signing them. Never approve a key
whose complete fingerprint differs from the value above.

After the key is trusted, update normally. The updated `mylastarch-keyring`
package retains both public keys and performs the same trust setup during
installation and upgrades.

## Release ordering

1. Publish the transition public-key file and this fingerprint through the
   existing trusted website and GitHub repository.
2. Give existing installations time to import the new key.
3. Build `mylastarch-keyring` with both public keys and sign it with the new
   SunisUpOS key.
4. Add the updated keyring package to the repository and regenerate its
   database.
5. Sign subsequent SunisUpOS packages with the new key.

Do not remove or revoke the old public key merely because its private-key
passphrase is unavailable. Revocation is appropriate only if the old private
key is believed to be compromised.

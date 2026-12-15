# SunisUpOS migration tool

`sunisupos-migrate` upgrades an existing MYLASTARCH installation or a KDE
system previously configured by the MYLASTARCH converter.

- Full MYLASTARCH installations automatically receive complete SunisUpOS OS
  identity.
- Converter-created Arch systems default to a desktop-layer update that keeps
  Arch Linux identity, with an explicit option to adopt full identity.
- Existing hostnames and customized wallpaper or splash choices are preserved.
- Known MYLASTARCH defaults are replaced and backed up under
  `/var/backups/sunisupos-migration/`.
- `/etc/mylastarch-release` and `/etc/mylastarch-conversion` remain available
  as compatibility markers.
- The command is safe to rerun after migration-package updates. It recognizes
  an existing SunisUpOS identity, retains the previously selected identity
  mode, and applies newly added targeted migrations without replacing the
  complete Plasma layout.

Always preview first:

```bash
sunisupos-migrate --dry-run
sudo sunisupos-migrate
```

For a converted Arch system, the choices can be selected non-interactively:

```bash
sudo sunisupos-migrate --desktop-only
sudo sunisupos-migrate --full-identity
```

## Updating a previously migrated computer

When the SunisUpOS repository is enabled:

```bash
sudo pacman -Syu sunisupos-migration sunisupos-plymouth-theme
sudo sunisupos-migrate
```

Rerunning the migration applies newly added desktop corrections. The current
refresh sets the SunisUpOS logo on existing Plasma Application Menu applets,
installs the XScreenSaver Settings launcher, and removes only the known broken
per-user launcher that calls `xscreensaver-settings`. Sign out and back in to
force Plasma's application cache and panel to reload.

If `[mylastarch_repo]` was intentionally removed or disabled after the first
migration, temporarily enable it in `/etc/pacman.conf` with:

```ini
[mylastarch_repo]
SigLevel = Required DatabaseOptional
Server = https://mylastarch.github.io/$repo/$arch
```

Run the two commands above, then remove or comment that section again if the
repository should remain disabled. Keeping it enabled is recommended for
future SunisUpOS migration, theme, hardware-tool, and keyring updates.

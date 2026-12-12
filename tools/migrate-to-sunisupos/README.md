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

# SunisUpOS Development

SunisUpOS is an Arch Linux-based live and installation image featuring the
KDE Plasma desktop. The project began as MYLASTARCH, which originated from the
Carli-13 ISO profile, and is transitioning to the SunisUpOS identity.

Development images intentionally use the version `development`. A final
date-based release version is assigned only after release-candidate testing.

## Included features

- KDE Plasma desktop with coordinated SunisUpOS branding
- Calamares graphical installer
- GRUB configured to remember the last selection and show a flat menu
- Plymouth startup graphics
- Intel and AMD microcode support
- Cairo-Dock with a curated launcher set
- Dolphin service menus for common file-management and image-conversion tasks
- Gwenview image viewing and resizing
- Hardware profiles for GPUs, virtual machines, and Broadcom Wi-Fi

## Build requirements

Build the ISO on Arch Linux using the Archiso version recorded in
`archiso.readme`. The scripts can offer to adopt a newer installed Archiso
version and save it for the next build.

The build continues to use the existing MYLASTARCH binary repository and
keyring during the compatibility transition:

<https://github.com/mylastarch/mylastarch_repo/tree/main/x86_64>

Those infrastructure names must remain operational so existing MYLASTARCH
systems can migrate safely to SunisUpOS.

## Building the ISO

Review a build script before running it.

To build while retaining the Pacman package cache, run:

```bash
./build-iso-scripts/30-build-the-iso-the-first-time.sh
```

To clear the Pacman package cache before building, run:

```bash
./build-iso-scripts/40-build-the-iso-local-again.sh
```

Both scripts use `~/sunisupos-build` for temporary build data and write the
ISO, checksums, and package list to `~/sunisupos-Out`. Development output is
named `sunisupos-development-x86_64.iso`.

The supported KDE Plasma package profile is `archiso/packages.x86_64`. Older
alternate-desktop lists are preserved under
`archiso/legacy-package-profiles/` for historical reference; the build scripts
do not use or support them.

## Before publishing

Test installation and boot behavior in both BIOS and UEFI modes. Verify the
live session, networking, audio, Calamares flow, installed-user defaults,
GRUB, Plymouth, multiple kernels, hardware profiles, and generated checksums.

See `docs/sunisupos-branding-spec.md` for transition and compatibility rules,
and `archiso.readme` for Archiso version-management notes.

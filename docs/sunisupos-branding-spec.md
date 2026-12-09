# SunisUpOS identity and migration specification

Status: approved for implementation on 2026-12-08.

This document is the source of truth for the transition from MYLASTARCH to
SunisUpOS. Release files, packages, installer branding, build scripts, the Pi
image, migration tools, documentation, and the website should follow these
standards.

## Official identity

| Purpose | Value |
| --- | --- |
| Display name | `SunisUpOS` |
| Uppercase branding | `SUNISUPOS` |
| Lowercase system ID | `sunisupos` |
| Package prefix | `sunisupos-` |
| Command prefix | `sunisupos-` |
| Default hostname | `sunisupos` |
| Website path | `/sunisupos` |
| Release version | Actual release date in `YYYY.MM.DD` format |
| PC image | `sunisupos-YYYY.MM.DD-x86_64.iso` |
| Pi image | `sunisupos-pi400-YYYY.MM.DD-aarch64.img.zst` |
| ISO volume label | `SUNISUP_YYYYMM` |

Do not assign the final release date until the release candidates have passed
testing. The ISO volume label is intentionally limited to 14 characters so it
remains within the Joliet 16-character limit.

## OS release identity

The PC release should use values equivalent to:

```ini
NAME="SunisUpOS"
PRETTY_NAME="SunisUpOS YYYY.MM.DD"
ID=sunisupos
ID_LIKE=arch
VERSION_ID="YYYY.MM.DD"
IMAGE_ID=sunisupos
IMAGE_VERSION="YYYY.MM.DD"
HOME_URL="https://www.dccwebsite.com/sunisupos"
```

The Raspberry Pi release uses the same identity and additionally states that
it is based on Arch Linux ARM. Support and bug-report URLs may continue to use
the existing `github.com/mylastarch` account during the transition.

## Visual direction

The approved identity is the **Rising U**, which contains a rising sun and
horizon inside a distinctive U-shaped mark. It uses clean, geometric forms
that remain recognizable in a small application icon as well as in large
installer, Plymouth, GRUB, wallpaper, and website artwork.

The visual system has these coordinated forms:

- an unframed Rising U primary symbol;
- a circular Rising U badge;
- a simplified Rising U icon for 64-pixel and smaller uses;
- a horizontal `SunisUpOS` wordmark with `Up` in warm orange.

Production SVG sources live in `branding/sunisupos/assets/`. Exploratory logo
concepts remain in `branding/sunisupos/concepts/` as a design record.

### Initial palette

| Role | Color |
| --- | --- |
| Sunrise gold | `#FDB44B` |
| Warm orange | `#F47C48` |
| Dawn coral | `#E85D5D` |
| Deep navy | `#17233B` |
| Soft off-white | `#F7F4EC` |

The palette may be refined while producing the logo concepts, but changes
must remain coordinated across all release surfaces and be recorded here.

## Compatibility policy

The first SunisUpOS release must provide an in-place migration path for full
MYLASTARCH installations and systems configured with the existing Arch KDE to
MYLASTARCH converter.

During the transition:

- keep the existing `mylastarch` GitHub account operational;
- keep `[mylastarch_repo]` and its signing key working;
- create new packages with the `sunisupos-` prefix;
- use Arch package `provides`, `conflicts`, and `replaces` metadata where a
  SunisUpOS package succeeds a MYLASTARCH package;
- retain temporary compatibility commands or links for renamed public tools;
- preserve `/etc/mylastarch-release` and `/etc/mylastarch-conversion` as
  migration-detection markers;
- write `/etc/sunisupos-release` after a successful migration;
- preserve the old website address as a legacy page or redirect;
- postpone GitHub repository renames until the new release is working.

Legacy command compatibility should remain for at least the first SunisUpOS
release cycle and should not be removed without a documented deprecation.

## Migration modes

The migration tool must distinguish between these supported cases:

1. A full MYLASTARCH installation, normally identified by
   `ID=mylastarch` in `/etc/os-release`.
2. An Arch KDE system processed by the converter, identified by
   `/etc/mylastarch-release` and `/etc/mylastarch-conversion` while retaining
   Arch Linux in `/etc/os-release`.

A full MYLASTARCH installation receives the complete SunisUpOS identity.

A converted Arch KDE system must be offered two choices:

- update only the converted desktop layer and retain Arch Linux identity;
- adopt the complete SunisUpOS system identity.

The desktop-only choice is the default. Migration must preserve user data and
must not blindly overwrite personalized application or Plasma configuration.

## Infrastructure transition

Existing repository URLs and signing trust form the bootstrap path for the
migration package. They must not be removed or renamed before supported
MYLASTARCH systems can install the migration safely.

New public artifact names use SunisUpOS immediately. Internal repository and
GitHub account names may retain MYLASTARCH temporarily when changing them
would break updates for existing installations.

## Required coordinated artwork

After approval of the logo, derive the following from the same source assets:

- GRUB theme;
- Plymouth startup theme;
- default wallpaper;
- Plasma Login Manager background;
- Calamares branding and slideshow;
- welcome page and application icon;
- compact menu and favicon assets;
- website hero and social-preview artwork.

The new GRUB package is named `sunisupos-grub-theme`. It replaces the active
`mylastarch-viper-grub-theme` package in development builds and must pass BIOS
and UEFI testing before release.
The two legacy nested SDDM theme repositories are not part of the new GRUB
theme and remain deferred pending an archive decision.

## Release acceptance requirements

Before publication, verify:

- fresh PC installation in BIOS and UEFI modes;
- in-place migration from a current MYLASTARCH installation;
- desktop-layer migration from a converter-created Arch KDE installation;
- multiple installed kernels and readable GRUB entries;
- Plymouth behavior and access to boot diagnostics;
- Intel, AMD, NVIDIA, and supported Broadcom hardware paths;
- preservation of customized user settings;
- Raspberry Pi image identity, first login, networking, and root expansion;
- final artifact checksums and detached GPG signatures;
- legacy update and download links remain functional.

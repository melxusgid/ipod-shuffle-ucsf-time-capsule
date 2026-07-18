# UCSF iPod Shuffle Time Capsule

[![License: CC0-1.0](https://img.shields.io/badge/license-CC0--1.0-lightgrey.svg)](LICENSE)
![Device](https://img.shields.io/badge/device-iPod%20shuffle%201GB-blue)
![Archive](https://img.shields.io/badge/archive-time%20capsule-teal)
![Status](https://img.shields.io/badge/status-preserved-brightgreen)

A tiny preservation repo for a new-old-stock 1GB Apple iPod shuffle found boxed at a garage sale for $10, with UCSF staff-appreciation engraving. The device appears effectively unused: when first inspected it contained only the stock `iPod_Control/iTunes/firsttime` marker plus macOS-created Spotlight metadata.

This is not an Apple or UCSF project. It is an independent personal archive of a physical artifact from the mid-2000s iPod era.

## Why this exists

Most old iPods get restored, synced, or recycled before anyone captures their first-mount state. This repo treats the shuffle like a small digital artifact:

- preserve the original block-device image before modern sync software changes it
- document the volume layout and metadata
- leave a reproducible verification trail
- keep the large raw image out of git while making its hash and provenance public

## Device snapshot

| Field | Value |
|---|---|
| Device | Apple iPod shuffle, 1GB class |
| Volume name | `IPOD` |
| macOS device | `/dev/disk12` at imaging time |
| Mount point | `/Volumes/IPOD` |
| Filesystem | FAT32 / MS-DOS |
| Size | 1,015,021,568 bytes |
| Used at inspection | ~1.6 MB |
| Notable stock path | `iPod_Control/iTunes/firsttime` |
| Raw image SHA-256 | `cd7c5c82607ea0718b11e34cab567019bc0f692d5857c3c112ac5984d709c2b8` |

## Repository contents

```text
.
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   ├── diskutil-info-before.txt
│   ├── volume-tree-before.txt
│   ├── file-identification.txt
│   ├── first-512-bytes.txt
│   ├── hdiutil-imageinfo.txt
│   ├── hdiutil-create.log
│   ├── image-size.txt
│   ├── PHOTO_SHOTLIST.md
│   ├── PUBLISHING.md
│   └── SHA256SUMS.txt
├── metadata.yaml
├── scripts/
│   └── verify-image.sh
└── artifacts/
    └── README.md
```

## Raw image

The raw image is intentionally **not committed to git** because it is about 968 MiB and GitHub normal git history is the wrong place for a disk image. If published, put it in a GitHub Release, Internet Archive item, or local archive storage.

Local preserved image path at creation time:

```text
/Users/rotaryphone/Agents/Agent-Shared/deliverables/ipod-shuffle-ucsf-20260718/ipod-shuffle-ucsf-20260718.raw.img
```

Verify it with:

```bash
scripts/verify-image.sh /path/to/ipod-shuffle-ucsf-20260718.raw.img
```

Expected SHA-256:

```text
cd7c5c82607ea0718b11e34cab567019bc0f692d5857c3c112ac5984d709c2b8
```

## Imaging method

Direct `dd` reads from `/dev/rdisk12` and `/dev/disk12` were blocked by macOS device permissions in the Hermes session. The successful capture used macOS `hdiutil` against the unmounted whole device:

```bash
hdiutil create -srcdevice /dev/disk12 -format UDRW -o ipod-shuffle-ucsf-20260718
```

`hdiutil imageinfo` reports the result as `Format: UDRW`, `Format Description: raw read/write`, uncompressed, with a whole-disk synthesized FAT32 partition. The image byte size matches the device size exactly: 1,015,021,568 bytes.

## Publishing / photo checklist

See [`docs/PHOTO_SHOTLIST.md`](docs/PHOTO_SHOTLIST.md) and [`docs/PUBLISHING.md`](docs/PUBLISHING.md).

## Interesting follow-up work

- Photograph the box, charger, engraving, insert cards, and serial-number labels.
- Add a `photos/` folder or GitHub Release attachment with privacy-reviewed images.
- Capture USB descriptors from `system_profiler SPUSBDataType` / `ioreg`.
- Use this untouched unit as the control sample for iPod shuffle database reverse engineering.
- Later, image the childhood shuffle before syncing/restoring it and compare the two filesystems.

## Known limits

| Limit | Detail | Workaround |
|---|---|---|
| No raw image in git | The image is ~968 MiB. | Publish it as a Release asset or keep it in local/offline storage. |
| Spotlight touched the volume | `.Spotlight-V100` exists from macOS mounting. | The image preserves the actual first inspected state, not a hypothetical pristine factory state. |
| Device generation not fully proven here | 1GB + age strongly suggests early iPod shuffle, but this repo currently preserves storage metadata only. | Add photos/model number/USB descriptors. |
| No affiliation | UCSF engraving is provenance context, not endorsement. | Keep wording factual and unofficial. |

## Corrections & changes

If new evidence changes the device model, date, or provenance story, update this section with the date and correction instead of silently rewriting the story.

## Footer

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-support-yellow?logo=buymeacoffee)](https://www.buymeacoffee.com/)

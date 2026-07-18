# UCSF iPod Shuffle Time Capsule

<p align="center">
  <img alt="Archive status" src="https://img.shields.io/badge/archive-preserved-0f766e?style=for-the-badge">
  <img alt="Object type" src="https://img.shields.io/badge/object-iPod%20shuffle%201GB-2563eb?style=for-the-badge">
  <img alt="Era" src="https://img.shields.io/badge/era-mid--2000s-64748b?style=for-the-badge">
  <img alt="License" src="https://img.shields.io/badge/license-CC0--1.0-f8fafc?style=for-the-badge">
</p>

<p align="center">
  <strong>A boxed 1GB iPod shuffle, UCSF-engraved, imaged before sync/restore.</strong><br>
  A tiny digital preservation package for a garage-sale artifact from the iPod era.
</p>

---

## Object label

| Field | Record |
|---|---|
| Object | Apple iPod shuffle, 1GB class |
| Context | UCSF staff-appreciation engraving, according to acquisition story |
| Acquisition | Garage sale, USD $10 |
| Condition | Boxed, apparently unused at first inspection |
| First observed volume | `IPOD` |
| Filesystem | FAT32 / MS-DOS |
| Captured size | `1,015,021,568 bytes` |
| Notable original path | `iPod_Control/iTunes/firsttime` |
| Preservation hash | `cd7c5c82607ea0718b11e34cab567019bc0f692d5857c3c112ac5984d709c2b8` |

This repository is a museum tag, field notebook, and verification kit for the device. The large raw disk image is intentionally not committed to normal git history.

> Independent personal archive. Not affiliated with, sponsored by, or endorsed by Apple or UCSF.

---

## Why preserve a blank iPod?

Because blank is still a state.

Most old iPods are restored, synced, sold, recycled, or thrown into a drawer before anyone captures what they looked like at first mount. This one appears to have sat unused for roughly two decades: boxed, engraved, and still carrying the tiny `firsttime` marker that tells iTunes/Finder it has not been set up in the ordinary way.

That makes it a clean control sample for:

- iPod shuffle filesystem and database reverse engineering
- comparison with used/childhood iPods
- documentation of institutional tech-gift culture from the mid-2000s
- preservation of the small, weird edge cases of consumer hardware history

---

## Preservation record

The connected iPod appeared as a whole USB iPod media device on macOS:

```text
Device:      /dev/disk12
Mount point: /Volumes/IPOD
Media type:  iPod
Protocol:    USB
Filesystem:  FAT32 / MS-DOS
Size:        1,015,021,568 bytes
```

Directory tree before imaging:

```text
/Volumes/IPOD
/Volumes/IPOD/iPod_Control
/Volumes/IPOD/iPod_Control/iTunes
/Volumes/IPOD/iPod_Control/iTunes/firsttime
/Volumes/IPOD/.Spotlight-V100
```

The `.Spotlight-V100` directory is disclosed as a modern macOS mount side effect. This repo preserves the **observed first-inspection state**, not a fictional untouched factory state.

---

## Raw image verification

Expected image:

```text
ipod-shuffle-ucsf-20260718.raw.img
```

Expected size:

```text
1,015,021,568 bytes
```

Expected SHA-256:

```text
cd7c5c82607ea0718b11e34cab567019bc0f692d5857c3c112ac5984d709c2b8
```

Verify a local copy:

```bash
scripts/verify-image.sh /path/to/ipod-shuffle-ucsf-20260718.raw.img
```

Expected output:

```text
OK: image matches expected size and SHA-256
```

---

## Repository map

```text
.
├── README.md                         # exhibit label + preservation summary
├── LICENSE                           # CC0 for original repo text/scripts
├── metadata.yaml                     # machine-readable archive card
├── docs/
│   ├── ARCHIVE_RECORD.md             # fuller preservation notes
│   ├── PHOTO_SHOTLIST.md             # photos to take before final publication
│   ├── PUBLISHING.md                 # release / Internet Archive notes
│   ├── diskutil-info-before.txt      # macOS device metadata
│   ├── volume-tree-before.txt        # first-inspection tree
│   ├── file-identification.txt       # `file` output for the image
│   ├── first-512-bytes.txt           # FAT32 boot-sector excerpt
│   ├── hdiutil-imageinfo.txt         # image format proof
│   ├── image-size.txt                # captured byte size
│   └── SHA256SUMS.txt                # hash manifest
├── scripts/
│   └── verify-image.sh               # size + SHA-256 verifier
└── artifacts/
    └── README.md                     # why the raw image is not in git
```

---

## Imaging method

Direct `dd` reads from `/dev/rdisk12` and `/dev/disk12` were blocked by macOS device permissions in the capture environment. The successful capture used macOS `hdiutil` against the unmounted whole device:

```bash
hdiutil create -srcdevice /dev/disk12 -format UDRW -o ipod-shuffle-ucsf-20260718
```

`hdiutil imageinfo` reports:

```text
Format: UDRW
Format Description: raw read/write
Compressed: no
Sector Count: 1982464
```

The resulting image byte size matches the device size exactly.

---

## Known limits

| Limit | Detail | Handling |
|---|---|---|
| Raw image not in git | The image is ~968 MiB; normal git history is the wrong storage layer. | Keep the hash here; publish the binary as a release asset, Internet Archive item, or offline archive. |
| Modern mount side effects | macOS created `.Spotlight-V100`. | Disclosed plainly; preserved observed state. |
| Model not proven by teardown | This repo uses storage metadata and acquisition context, not a physical teardown. | Add model-number photos and USB descriptors later. |
| UCSF mark context | Engraving is artifact provenance, not endorsement. | Keep language factual and unofficial. |

---

## Future additions

- Privacy-reviewed photos of the box, engraving, charger, and inserts.
- USB descriptor dump.
- A comparison image/manifest from the childhood iPod shuffle before restoring or syncing it.
- A small writeup on iPod shuffle database diffs after controlled sync tests.

---

## Corrections & changes

If future evidence changes the device generation, date, or acquisition/provenance details, add a dated correction here rather than silently rewriting the story.

---

<p align="center">
  <em>Small objects remember whole eras if you image them before the software “fixes” them.</em>
</p>

<p align="center">
  <a href="https://www.buymeacoffee.com/"><img alt="Buy Me a Coffee" src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-support-yellow?logo=buymeacoffee"></a>
</p>

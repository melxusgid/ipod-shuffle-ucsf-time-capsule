# Archive record

## Object

A boxed 1GB Apple iPod shuffle with UCSF engraving, acquired at a garage sale for USD $10. The acquisition story described it as a staff-appreciation gift that had been sitting unused for roughly twenty years.

This record keeps claims conservative: the device **appears unused based on first-inspection filesystem state**, but the repo does not claim a factory-forensic pristine state.

## First-inspection observations

- macOS mounted the device as `IPOD`.
- The device appeared as USB protocol media type `iPod`.
- The filesystem was FAT32 / MS-DOS.
- Total size was `1,015,021,568 bytes`.
- Used space was about 1.6 MB.
- The only iPod-specific observed file was `iPod_Control/iTunes/firsttime`.
- macOS Spotlight metadata was present after mount: `.Spotlight-V100`.

## Captured image

```text
filename: ipod-shuffle-ucsf-20260718.raw.img
size:     1,015,021,568 bytes
sha256:   cd7c5c82607ea0718b11e34cab567019bc0f692d5857c3c112ac5984d709c2b8
```

The raw image was produced using:

```bash
hdiutil create -srcdevice /dev/disk12 -format UDRW -o ipod-shuffle-ucsf-20260718
```

## Chain of custody note

This is a hobbyist preservation record, not a legal-forensic chain of custody. The useful standard here is replayability: documented commands, hashes, byte sizes, and preserved logs.

## Publication policy

The repository is safe to publish as documentation. The raw image should be published only as a release/archive artifact after one final privacy review. Current evidence suggests it contains only stock iPod structure and macOS metadata, but large binary artifacts are intentionally kept out of git.

# Publishing notes

## Recommended GitHub setup

This repo is designed to be public as a metadata and verification package. The raw disk image should not be committed to normal git history.


Create a public repo under the user handle only if you want this artifact publicly discoverable:

```bash
gh repo create melxusgid/ipod-shuffle-ucsf-time-capsule --public --source . --remote origin --push
```

Do not push the raw image through normal git. It is ignored by `.gitignore` and should stay that way.

## Binary image options

### Option A: GitHub Release asset

Good for pairing the exact image with a tagged repo state.

```bash
git tag v0.1.0
git push origin main --tags
gh release create v0.1.0   /Users/rotaryphone/Agents/Agent-Shared/deliverables/ipod-shuffle-ucsf-20260718/ipod-shuffle-ucsf-20260718.raw.img   --title "Initial iPod shuffle preservation image"   --notes "SHA-256: cd7c5c82607ea0718b11e34cab567019bc0f692d5857c3c112ac5984d709c2b8"
```

### Option B: Internet Archive

Better for long-term cultural-object preservation. Use the repo as documentation and put the IA item URL in the README.

### Option C: No public binary

Most privacy-preserving. Publish the repo and hash only; keep the image offline.

## Privacy review before publish

- Check photos for serial numbers.
- Decide whether the UCSF engraving is okay to show.
- Do not include personal Apple IDs, machine usernames, or unrelated mounted-volume screenshots.
- Keep the repo wording factual: no claim of UCSF/Apple endorsement.

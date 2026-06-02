# Dataset Card: Germanic Language Cluster

## Purpose

Similarity-focused language-identification dataset for Dutch, German, Frisian,
and English.

## Source

Wikimedia-derived text processed into Resiliparse's `language/split.txt`
dataset format.

## Languages

Dutch (`nl`), German (`de`), Frisian (`fy`), and English (`en`).

## Recommended Evaluation Dataset

Use the balanced version at `data/GLC_balanced/` for experiments where each
language should contribute equally. The full data is not stored in this Git
repository; see `README.md` for rebuild and archive publication instructions.

## Balancing

The balanced dataset was created with seed `42`, preserving train/validation/test
splits and downsampling each split independently to the smallest language count.

## License And Release Status

Research dataset release candidate. See `LICENSE.md` for Wikimedia-derived text reuse notes, including CC BY-SA/GFDL context. Redistribution terms must be confirmed before public release.


# Dataset Card: Germanic Language Cluster

## Purpose

Similarity-focused language-identification data for Dutch, German, Frisian,
and English.

## Source And Processing

Wikimedia article dump slices are extracted with WikiExtractor and converted
with `resiliparse lang create-dataset --min-examples 5000` into the
`language/split.txt` format. The repository contains manifests and rebuild
instructions rather than the full corpus.

## Splits And Counts

The direct train counts are 93,277 German, 17,210 English, 47,188 Frisian, and
39,948 Dutch. Validation counts are 5,181, 955, 2,620, and 2,218; test counts
are 5,182, 956, 2,621, and 2,219, respectively.

## Recommended Evaluation Dataset

Use `data/GLC_balanced/`. Seed-42 balancing preserves the train, validation,
and test splits and downsamples each language to 17,210, 955, and 956 rows per
split, respectively.

## License And Release Status

Research dataset release candidate. See `LICENSE.md` for Wikimedia-derived text
reuse and attribution notes. Confirm redistribution terms before public release.

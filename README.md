# Germanic Language Cluster Dataset

This lightweight repository documents the Germanic Language Cluster (GLC)
dataset used for similarity-focused language-identification experiments in the
Resiliparse research project.

The full text dataset is intentionally not stored in Git. Publish large dataset
archives as release assets or through a dataset host such as Zenodo, OSF, or
Hugging Face Datasets, then reference those archives from this repository.

## Status And License

Research dataset release candidate. Reuse is governed by the terms described in `LICENSE.md`, including the Wikimedia CC BY-SA/GFDL context for source text. Until redistribution terms are confirmed for public release, treat this repository as research-use material rather than a generic permissive open-data release.

## Dataset Structure

When materialized, the dataset uses this layout:

```text
data/GLC/<language>/<split>.txt
data/GLC_balanced/<language>/<split>.txt
```

Languages:

- `nl`: Dutch
- `de`: German
- `fy`: Frisian
- `en`: English

Splits:

- `train.txt`
- `val.txt`
- `test.txt`

## Files In This Repository

- `README.md`: rebuild and publication instructions.
- `DATASET_CARD.md`: short dataset card.
- `manifests/source_file_manifest.csv`: file paths, sizes, and SHA-256 hashes
  from the local source copy used when this release candidate was prepared.
- `manifests/balance_manifest.json`: balancing seed, strategy, counts, and
  timestamp from the balanced dataset.
- `scripts/rebuild_balanced_glc.sh`: helper for rerunning deterministic
  balancing from the Resiliparse research repository.
- `data/.gitkeep`: placeholder; full data is not committed.

## Rebuilding The Dataset

Create the direct GLC dataset from Wikimedia-derived source material with
Resiliparse:

```bash
resiliparse lang create-dataset <source-inputs> --output data/GLC
```

Then balance it from the Resiliparse research repository's `code/` directory:

```bash
python -m rsp.cli.balance_glc --input data/GLC --output data/GLC_balanced --seed 42
```

Or use the helper from this repository:

```bash
scripts/rebuild_balanced_glc.sh /path/to/resiliparse-research/code
```

Balancing preserves the `language/split.txt` layout and independently
downsamples each split to the smallest language count in that split.

## Publishing The Full Data

Recommended publication route:

1. Create a compressed archive outside this Git repository.
2. Upload the archive to Zenodo, OSF, Hugging Face Datasets, or a GitHub/GitLab
   release.
3. Record the archive URL, DOI if available, and SHA-256 checksum in this
   README.

Example:

```bash
tar -czf GLC-dataset-v1.tar.gz data/GLC data/GLC_balanced
sha256sum GLC-dataset-v1.tar.gz > GLC-dataset-v1.tar.gz.sha256
```

Avoid committing `.zip`, `.tar`, or `.tar.gz` archives directly to Git history.


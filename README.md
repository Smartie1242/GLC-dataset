# Germanic Language Cluster Dataset

The Germanic Language Cluster (GLC) dataset supports similarity-focused
language-identification experiments in the
[Resiliparse research project](https://github.com/Smartie1242/resiliparse-research).

The full text corpus is intentionally not stored in Git. This repository keeps
the dataset card, reproducibility instructions, source checksums, balancing
manifest, and publication placeholders. Publish the corpus as release assets or
through a dataset host and add the stable archive URL and checksum here.

## Status And License

This is a research dataset release candidate. `LICENSE.md` describes the
Wikimedia CC BY-SA/GFDL context. Confirm redistribution, attribution, and
share-alike requirements before publishing the full text archive.

## Dataset Layout

```text
data/GLC/<language>/<split>.txt
data/GLC_balanced/<language>/<split>.txt
```

Languages are Dutch (`nl`), German (`de`), Frisian (`fy`), and English (`en`).
Each language has `train.txt`, `val.txt`, and `test.txt`.

Verified line counts:

| Split | de | en | fy | nl | Balanced per language |
| --- | ---: | ---: | ---: | ---: | ---: |
| train | 93,277 | 17,210 | 47,188 | 39,948 | 17,210 |
| val | 5,181 | 955 | 2,620 | 2,218 | 955 |
| test | 5,182 | 956 | 2,621 | 2,219 | 956 |

Balancing uses seed 42 and independently downsamples each split to its smallest
language count. Use `data/GLC_balanced` for equal-language experiments.

## Rebuild The Source Dataset

Download the Wikimedia article dump slices used by the research workflow:

```bash
mkdir -p data/archive/wiki_dumps
cd data/archive/wiki_dumps

wget https://dumps.wikimedia.org/enwiki/latest/enwiki-latest-pages-articles-multistream1.xml-p1p41242.bz2
wget https://dumps.wikimedia.org/dewiki/latest/dewiki-latest-pages-articles-multistream1.xml-p1p297012.bz2
wget https://dumps.wikimedia.org/nlwiki/latest/nlwiki-latest-pages-articles-multistream1.xml-p1p134538.bz2
wget https://dumps.wikimedia.org/fywiki/latest/fywiki-latest-pages-articles-multistream.xml.bz2
```

Extract the dumps with WikiExtractor:

```bash
pip install wikiextractor
mkdir -p data/archive/extracted/wiki_extracts

for file in data/archive/wiki_dumps/*.bz2; do
  lang=$(basename "$file" | cut -d- -f1)
  python -m wikiextractor.WikiExtractor \
    -o "data/archive/extracted/wiki_extracts/$lang" \
    --json "$file"
done
```

Create the direct Resiliparse dataset:

```bash
pip install "resiliparse[cli]"
resiliparse lang create-dataset \
  --min-examples 5000 \
  data/archive/extracted/wiki_extracts \
  data/GLC
```

Balance it with [`rsp_eval`](https://github.com/Smartie1242/rsp_eval):

```bash
python -m rsp.cli.balance_glc \
  --input data/GLC \
  --output data/GLC_balanced \
  --seed 42
```

When the research repository is available locally, the helper runs the same
command from its `code/` directory:

```bash
scripts/rebuild_balanced_glc.sh /path/to/resiliparse-research/code
```

## Integrity Metadata

- `manifests/source_file_manifest.csv` is the authoritative release-candidate
  record of path, byte size, and SHA-256 for the direct and balanced files.
- `manifests/balance_manifest.json` is the authoritative record of the seed,
  strategy, source counts, output counts, and generation timestamp.
- Recalculate archive hashes before release; do not assume a compressed archive
  hash from the individual-file manifest.

## Publish The Full Data

```bash
tar -czf GLC-dataset-v1.tar.gz data/GLC data/GLC_balanced
sha256sum GLC-dataset-v1.tar.gz > GLC-dataset-v1.tar.gz.sha256
```

Upload the archive to Zenodo, OSF, Hugging Face Datasets, or a GitHub release.
Then record the archive URL, DOI if available, release tag/commit, and SHA-256
in this README. Avoid committing large archives to ordinary Git history.

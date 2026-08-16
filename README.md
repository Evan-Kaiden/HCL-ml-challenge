# HAR Sensor + Frozen LM Challenge

Activity recognition on the UCI HAR dataset. All code is in `challenge.ipynb`: the direct
classifier, the context-embedding model with a frozen SmolLM2-360M, and the shuffled-embedding
check.

## Setup

Requires Python 3.11+ (developed on 3.13).

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Download the dataset (extracts to `data/UCI HAR Dataset/`):

```bash
bash download_data.sh
```

The first notebook run also downloads the SmolLM2 checkpoint (~1.4 GB) from Hugging Face.

## Running

Run `challenge.ipynb` top to bottom:

```bash
jupyter notebook challenge.ipynb     # or open in VS Code and "Run All"
```

Everything is seeded (`SEED = 234`) and the device is picked automatically (CUDA → MPS → CPU).

The results are the last three cells: direct classifier, context-embedding model, then the
shuffled-embedding check. Each prints macro F1 and a confusion matrix.

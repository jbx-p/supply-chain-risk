# Supply Chain Risk Analysis

Data pipeline for analyzing supply chain risks using trade data, GDELT news, and World Bank indicators.

## Structure

```
supply-chain-risk/
├── data/
│   ├── raw/           # Original downloads (never edit)
│   ├── processed/    # Cleaned CSVs / parquet
│   └── db/           # SQLite database
├── src/
│   ├── ingestion/    # Data downloaders
│   ├── processing/  # Cleaners, NLP
│   └── db/          # Schema & loader
└── notebooks/
    └── 01_eda.ipynb
```

## Setup

```bash
pip install -r requirements.txt
```

## Data Sources

- **Comtrade** - UN trade statistics
- **GDELT** - Global news events
- **World Bank** - Economic indicators
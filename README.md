# GrowthPulse-AI

> AI-powered growth analytics platform for marketing, product, and revenue intelligence.

## Project Structure

```
GrowthPulse-AI/
│
├── app/                        # Core application package
│   ├── api/                    # FastAPI routers & endpoints
│   ├── auth/                   # Authentication & authorization
│   ├── config/                 # Settings & environment config
│   ├── database/               # DB engine, sessions, migrations
│   ├── models/                 # SQLAlchemy ORM models
│   ├── schemas/                # Pydantic request/response schemas
│   ├── services/               # Business logic layer
│   ├── analytics/              # Core analytics engine
│   ├── marketing/              # Marketing analytics modules
│   ├── product_analytics/      # Product & funnel analytics
│   ├── ml/                     # Machine learning pipelines
│   ├── ai/                     # AI / LLM integrations
│   ├── dashboards/             # Dashboard backend logic
│   └── utils/                  # Shared utilities & helpers
│
├── data/
│   ├── raw/                    # Raw ingested data
│   ├── processed/              # Cleaned & transformed data
│   ├── warehouse/              # Data warehouse exports
│   └── synthetic/              # Synthetic / seed data
│
├── etl/                        # ETL pipeline package
│   ├── extract/
│   ├── transform/
│   ├── load/
│   └── pipelines/
│
├── sql/                        # SQL assets
│   ├── tables/
│   ├── views/
│   ├── procedures/
│   ├── functions/
│   └── queries/
│
├── notebooks/                  # Jupyter exploration notebooks
│
├── dashboards/                 # BI dashboard files
│   ├── powerbi/
│   ├── looker/
│   └── streamlit/
│
├── tests/                      # Unit & integration tests
├── docs/                       # Project documentation
├── logs/                       # Application logs
├── scripts/                    # Automation & utility scripts
│
├── requirements.txt
├── .env
├── .gitignore
├── README.md
└── main.py
```

## Getting Started

```bash
# Clone the repository
git clone <repo-url>
cd GrowthPulse-AI

# Create virtual environment
python -m venv venv
venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Copy environment template
copy .env.example .env

# Run the application
python main.py
```

## License

MIT

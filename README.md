# Interoperability Analytics Engine

[![pipeline](https://github.com/dallen91801/QMTRY-Interoperability-Analytics-Engine/actions/workflows/pipeline.yml/badge.svg)](https://github.com/dallen91801/QMTRY-Interoperability-Analytics-Engine/actions/workflows/pipeline.yml)

A small, reproducible healthcare analytics pipeline that shows the pattern I use on data projects: **land raw data → model it with tests → validate quality → package audit evidence → show executives a dashboard.** All data is synthetic (generated with Faker); no PHI.

## What it does today

```mermaid
flowchart LR
    A["Synthetic patients and<br/>medication administrations (CSV)"] --> B[("DuckDB<br/>warehouse")]
    B --> C["dbt staging models<br/>patients_clean, meds_clean"]
    C --> D["dbt marts<br/>stars_kpis, cfo_kpis"]
    C --> E["dbt tests<br/>not_null, unique, accepted_values"]
    B --> F["Great Expectations<br/>data-quality checks"]
    D --> G["Streamlit executive dashboard"]
    E --> H["Evidence bundle (zip)"]
    F --> H
```

| Step | Command | Output |
|---|---|---|
| Generate data | `make data` | 600 synthetic patients, 3,000 medication administrations (≈5% not administered) |
| Build and test models | `make build` | 4 dbt models, 7 dbt tests |
| Validate quality | `make validate` | Great Expectations results rendered to `evidence/data_docs/index.html` |
| Package evidence | `make evidence` | Timestamped zip of data docs and dbt artifacts |
| Dashboard | `make dashboard` | Members, administrations, medication administration error rate (MAER), daily trend, Stars snapshot |

`make demo` runs the first four steps. The same steps run in GitHub Actions on every push, and the evidence bundle is attached to each run as a downloadable artifact.

## Quickstart

```bash
python3.11 -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
make demo
make dashboard
```

## Why this matters on a healthcare IT project

- **Data quality gates are explicit and repeatable.** Tests run every time, not once before go-live.
- **Evidence is a deliverable.** Auditors and steering committees get a dated bundle, not a verbal assurance.
- **Executives see the KPI, not the plumbing.** The dashboard is the stakeholder-facing view; dbt lineage is the technical one.

## Roadmap

These are planned and **not yet implemented**:
- HL7 v2 ADT and FHIR R4 Patient/MedicationAdministration ingestion into the bronze layer (the patient-matching side of this exists in [IdentityBridge](https://github.com/dallen91801/qmtry-identitybridge))
- HEDIS/Stars measure logic beyond member counts (see [Stars Dataset Builder](https://github.com/dallen91801/QMTRY-Stars-Dataset-Builder))
- Freshness and timeliness metrics for interface feeds

## Repo layout

```
dbt_project.yml, profiles.yml   dbt config (DuckDB)
models/staging/                 cleaned source models
models/marts/                   KPI marts (quality, ops)
models/schema.yml               dbt tests
scripts/                        data generator, GX checks, evidence bundler
dashboards/executive_home.py    Streamlit dashboard
```

## License

MIT. See [LICENSE](LICENSE).

.PHONY: demo data build validate evidence dashboard

demo: data build validate evidence

data:
	python scripts/make_demo_data.py

build:
	dbt build --profiles-dir .

validate:
	python scripts/run_gx_checks.py

evidence:
	python scripts/build_evidence_bundle.py

dashboard:
	streamlit run dashboards/executive_home.py

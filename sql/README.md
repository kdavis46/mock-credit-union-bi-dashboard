# Reproduce the review

From this folder in a local clone, use Python 3.12 and an empty PostgreSQL database named credit_review. The extractor reads the bundled PBIX and writes four CSVs locally. Use a clean folder to avoid replacing existing exports.

```sh
python -m pip install pbixray==0.15.6
python extract.py
psql -X -v ON_ERROR_STOP=1 -1 -d credit_review -f schema.sql -f data_loading.sql -f validation_queries.sql -f reconcile_portfolio.sql -f analysis_queries.sql
```

Expect 1,000 rows per table, 164 delinquent records and 232 risk flags. [Compare results](../documentation/findings_and_recommendations.md).

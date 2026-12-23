# From Power BI to PostgreSQL

The saved Power BI model contains four synthetic tables of 1,000 rows each. [The extraction script](../sql/extract.py) selects the fields needed for reporting and excludes personal contact fields. PostgreSQL assigns new row keys where source identifiers repeat. Counts and monetary totals are calculated before joining tables to avoid multiplying records. [Run the checks](../sql/README.md).

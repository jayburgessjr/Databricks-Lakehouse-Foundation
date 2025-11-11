# Architecture

- **Bronze**: raw_ingest_ tables with minimal transformation.
- **Silver**: cleaned, conformed datasets (typed, deduped, quality checks).
- **Gold**: analytics & BI-ready tables aligned to business domains.

Implements:
- Delta Lake for ACID + time travel
- Auto Loader-style incremental ingestion
- Clear naming & layering for governance and lineage

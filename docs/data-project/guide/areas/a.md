---
title: "Fixed assets"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.ef1368
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Fixed assets

The fixed assets area groups 5 core entities described in this guide; 36 other business table(s) of the area are in the reference.

## Core entities

- [Asset Addition](../../guide/entities/a_asset_addition.md) — 52 column(s)
- [Asset Disposed](../../guide/entities/a_asset_disposed.md) — 39 column(s)
- [Depreciation Entry](../../guide/entities/a_depreciation_entry.md) — 27 column(s)
- [Asset Revaluation](../../guide/entities/a_asset_reval.md) — 24 column(s)
- [A asset transfer](../../guide/entities/a_asset_transfer.md) — 52 column(s)

```mermaid
flowchart LR
  A_ASSET_ADDITION["Asset Addition"]
  A_ASSET_DISPOSED["Asset Disposed"]
  A_DEPRECIATION_ENTRY["Depreciation Entry"]
  A_ASSET_REVAL["Asset Revaluation"]
  A_ASSET_TRANSFER["A asset transfer"]
```

An arrow points from a record to the records that refer to it.

## Other tables (tier 2 and 3)

The area's every table, with its columns and keys: [Fixed assets](../../source/data-model/a/index.md).

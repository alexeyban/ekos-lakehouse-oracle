---
title: "TR-691 ADEMPIERE__M_PROMOTION"
order: 1090
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a1a82e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-691 ADEMPIERE__M_PROMOTION

|  |  |
|---|---|
| ID | TR-691 |
| Input | `bronze_idem_ADEMPIERE.M_PROMOTION` (from [ADEMPIERE.M_PROMOTION](../../source/tables/adempiere.m_promotion.md)) |
| Output | `silver_ADEMPIERE.M_PROMOTION` — [model page](../../target/silver/tables/adempiere__m_promotion.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PROMOTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PROMOTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PROMOTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `M_PROMOTION_ID`, `NAME`, `PROMOTIONPRIORITY`, `UPDATED`, `UPDATEDBY`, `C_CAMPAIGN_ID`, `M_PROMOTION_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1541 | `silver_ADEMPIERE.M_PROMOTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PROMOTION_ID`, `NAME`, `PROMOTIONPRIORITY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2384 | `silver_ADEMPIERE.M_PROMOTION` has one row per `M_PROMOTION_ID`. | unique: not run |
| CON-5333 | `ADEMPIERE__M_PROMOTION`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PROMOTION_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PROMOTION` — [model page](../../target/silver/tables/adempiere__m_promotion.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_promotion-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

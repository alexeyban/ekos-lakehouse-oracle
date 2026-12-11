---
title: "TR-657 ADEMPIERE__M_MATCHINV"
order: 1056
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6151ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-657 ADEMPIERE__M_MATCHINV

|  |  |
|---|---|
| ID | TR-657 |
| Input | `bronze_idem_ADEMPIERE.M_MATCHINV` (from [ADEMPIERE.M_MATCHINV](../../source/tables/adempiere.m_matchinv.md)) |
| Output | `silver_ADEMPIERE.M_MATCHINV` — [model page](../../target/silver/tables/adempiere__m_matchinv.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MATCHINV`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_MATCHINV_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_MATCHINV_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `M_MATCHINV_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_INOUTLINE_ID`, `C_INVOICELINE_ID`, `M_PRODUCT_ID`, `DATETRX`, `QTY` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1507 | `silver_ADEMPIERE.M_MATCHINV`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICELINE_ID`, `DATETRX`, `ISACTIVE`, `M_MATCHINV_ID`, `POSTED`, `PROCESSED`, `PROCESSING`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2350 | `silver_ADEMPIERE.M_MATCHINV` has one row per `M_MATCHINV_ID`. | unique: not run |
| CON-5124 | `ADEMPIERE__M_MATCHINV`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-5125 | `ADEMPIERE__M_MATCHINV`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5126 | `ADEMPIERE__M_MATCHINV`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5127 | `ADEMPIERE__M_MATCHINV`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5128 | `ADEMPIERE__M_MATCHINV`.`REF_MATCHINV_ID` references ADEMPIERE__M_MATCHINV."M_MATCHINV_ID". | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID": not run |
| CON-5129 | `ADEMPIERE__M_MATCHINV`.`REVERSAL_ID` references ADEMPIERE__M_MATCHINV."M_MATCHINV_ID". | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_MATCHINV_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_MATCHINV` — [model page](../../target/silver/tables/adempiere__m_matchinv.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_matchinv-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

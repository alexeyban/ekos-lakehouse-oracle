---
title: "TR-658 ADEMPIERE__M_MATCHPO"
order: 1057
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6d6119
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-658 ADEMPIERE__M_MATCHPO

|  |  |
|---|---|
| ID | TR-658 |
| Input | `bronze_idem_ADEMPIERE.M_MATCHPO` (from [ADEMPIERE.M_MATCHPO](../../source/tables/adempiere.m_matchpo.md)) |
| Output | `silver_ADEMPIERE.M_MATCHPO` — [model page](../../target/silver/tables/adempiere__m_matchpo.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MATCHPO`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_MATCHPO_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_MATCHPO_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `M_MATCHPO_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_ORDERLINE_ID`, `M_PRODUCT_ID`, `M_INOUTLINE_ID`, `C_INVOICELINE_ID`, `DATETRX` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1508 | `silver_ADEMPIERE.M_MATCHPO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ORDERLINE_ID`, `DATETRX`, `ISACTIVE`, `M_MATCHPO_ID`, `POSTED`, `PROCESSED`, `PROCESSING`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2351 | `silver_ADEMPIERE.M_MATCHPO` has one row per `M_MATCHPO_ID`. | unique: not run |
| CON-5130 | `ADEMPIERE__M_MATCHPO`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-5131 | `ADEMPIERE__M_MATCHPO`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-5132 | `ADEMPIERE__M_MATCHPO`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5133 | `ADEMPIERE__M_MATCHPO`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5134 | `ADEMPIERE__M_MATCHPO`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5135 | `ADEMPIERE__M_MATCHPO`.`REF_MATCHPO_ID` references ADEMPIERE__M_MATCHPO."M_MATCHPO_ID". | relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID": not run |
| CON-5136 | `ADEMPIERE__M_MATCHPO`.`REVERSAL_ID` references ADEMPIERE__M_MATCHPO."M_MATCHPO_ID". | relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_MATCHPO_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_MATCHPO` — [model page](../../target/silver/tables/adempiere__m_matchpo.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_matchpo-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

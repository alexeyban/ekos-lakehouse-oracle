---
title: "TR-669 ADEMPIERE__M_PERPETUALINV"
order: 1068
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ef89cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-669 ADEMPIERE__M_PERPETUALINV

How `silver_ADEMPIERE.M_PERPETUALINV` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-669 |
| Input | `bronze_idem_ADEMPIERE.M_PERPETUALINV` (from [ADEMPIERE.M_PERPETUALINV](../../source/data-model/m/m_perpetualinv.md)) |
| Output | `silver_ADEMPIERE.M_PERPETUALINV` — [model page](../../target/silver/tables/adempiere__m_perpetualinv.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PERPETUALINV`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PERPETUALINV_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PERPETUALINV_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `COUNTHIGHMOVEMENT` = computed as `CASE "COUNTHIGHMOVEMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_PERPETUALINV_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `NOINVENTORYCOUNT`, `NOPRODUCTCOUNT`, `DATELASTRUN` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2060 | `silver_ADEMPIERE.M_PERPETUALINV`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COUNTHIGHMOVEMENT`, `CREATED`, `CREATEDBY`, `DATENEXTRUN`, `ISACTIVE`, `M_PERPETUALINV_ID`, `NAME`, `NOINVENTORYCOUNT`, `NOPRODUCTCOUNT`, `NUMBEROFRUNS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2903 | `silver_ADEMPIERE.M_PERPETUALINV` has one row per `M_PERPETUALINV_ID`. | unique: not run |
| CON-5732 | `ADEMPIERE__M_PERPETUALINV`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-5733 | `ADEMPIERE__M_PERPETUALINV`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PERPETUALINV_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PERPETUALINV` — [model page](../../target/silver/tables/adempiere__m_perpetualinv.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_perpetualinv-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-689 ADEMPIERE__M_PRODUCT_QUALITYTEST"
order: 1088
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6367b0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-689 ADEMPIERE__M_PRODUCT_QUALITYTEST

How `silver_ADEMPIERE.M_PRODUCT_QUALITYTEST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-689 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT_QUALITYTEST` (from [ADEMPIERE.M_PRODUCT_QUALITYTEST](../../source/data-model/m/m_product_qualitytest.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT_QUALITYTEST` — [model page](../../target/silver/tables/adempiere__m_product_qualitytest.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT_QUALITYTEST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCT_QUALITYTEST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCT_QUALITYTEST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRODUCT_QUALITYTEST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_PRODUCT_ID`, `M_QUALITYTEST_ID`, `EXPECTEDRESULT`, `M_PRODUCT_QUALITYTEST_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2080 | `silver_ADEMPIERE.M_PRODUCT_QUALITYTEST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `EXPECTEDRESULT`, `ISACTIVE`, `M_PRODUCT_ID`, `M_PRODUCT_QUALITYTEST_ID`, `M_QUALITYTEST_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2923 | `silver_ADEMPIERE.M_PRODUCT_QUALITYTEST` has one row per `M_PRODUCT_QUALITYTEST_ID`. | unique: not run |
| CON-5870 | `ADEMPIERE__M_PRODUCT_QUALITYTEST`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5871 | `ADEMPIERE__M_PRODUCT_QUALITYTEST`.`M_QUALITYTEST_ID` references ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID". | relationships → ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCT_QUALITYTEST_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT_QUALITYTEST` — [model page](../../target/silver/tables/adempiere__m_product_qualitytest.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_product_qualitytest-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

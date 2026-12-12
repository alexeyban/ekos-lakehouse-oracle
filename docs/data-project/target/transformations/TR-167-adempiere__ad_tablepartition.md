---
title: "TR-167 ADEMPIERE__AD_TABLEPARTITION"
order: 566
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e74831
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-167 ADEMPIERE__AD_TABLEPARTITION

How `silver_ADEMPIERE.AD_TABLEPARTITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-167 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLEPARTITION` (from [ADEMPIERE.AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md)) |
| Output | `silver_ADEMPIERE.AD_TABLEPARTITION` — [model page](../../target/silver/tables/adempiere__ad_tablepartition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLEPARTITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TABLEPARTITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TABLEPARTITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPARTITIONATTACHED` = computed as `CASE "ISPARTITIONATTACHED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_TABLEPARTITION_ID`, `AD_TABLEPARTITION_UU`, `CREATED`, `CREATEDBY`, `EXPRESSIONPARTITION`, `NAME`, `UPDATED`, `UPDATEDBY`, `AD_COLUMN_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1561 | `silver_ADEMPIERE.AD_TABLEPARTITION`: `AD_COLUMN_ID`, `AD_TABLEPARTITION_ID`, `AD_TABLE_ID`, `EXPRESSIONPARTITION`, `ISPARTITIONATTACHED`, `NAME` never NULL. | not_null (6 columns): not run 6 |
| CON-2407 | `silver_ADEMPIERE.AD_TABLEPARTITION` has one row per `AD_TABLEPARTITION_ID`. | unique: not run |
| CON-3659 | `ADEMPIERE__AD_TABLEPARTITION`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3660 | `ADEMPIERE__AD_TABLEPARTITION`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3661 | `ADEMPIERE__AD_TABLEPARTITION`.`PARENT_TABLEPARTITION_ID` references ADEMPIERE__AD_TABLEPARTITION."AD_TABLEPARTITION_ID". | relationships → ADEMPIERE__AD_TABLEPARTITION."AD_TABLEPARTITION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TABLEPARTITION_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TABLEPARTITION` — [model page](../../target/silver/tables/adempiere__ad_tablepartition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_tablepartition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

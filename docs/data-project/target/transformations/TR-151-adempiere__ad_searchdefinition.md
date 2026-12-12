---
title: "TR-151 ADEMPIERE__AD_SEARCHDEFINITION"
order: 550
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a647bd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-151 ADEMPIERE__AD_SEARCHDEFINITION

How `silver_ADEMPIERE.AD_SEARCHDEFINITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-151 |
| Input | `bronze_idem_ADEMPIERE.AD_SEARCHDEFINITION` (from [ADEMPIERE.AD_SEARCHDEFINITION](../../source/data-model/ad/ad_searchdefinition.md)) |
| Output | `silver_ADEMPIERE.AD_SEARCHDEFINITION` — [model page](../../target/silver/tables/adempiere__ad_searchdefinition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SEARCHDEFINITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_SEARCHDEFINITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_SEARCHDEFINITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `AD_SEARCHDEFINITION_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `CREATED`, `CREATEDBY`, `DATATYPE`, `DESCRIPTION`, `NAME`, `QUERY` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-087 | `ADEMPIERE__AD_SEARCHDEFINITION`.`SEARCHTYPE`: accepted values `Q` Query, `T` Table (from application code). | accepted values `Q` Query, `T` Table: not run |
| CON-1545 | `silver_ADEMPIERE.AD_SEARCHDEFINITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SEARCHDEFINITION_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `CREATED`, `DATATYPE`, `ENTITYTYPE`, `ISACTIVE`, `ISDEFAULT`, `SEARCHTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2391 | `silver_ADEMPIERE.AD_SEARCHDEFINITION` has one row per `AD_SEARCHDEFINITION_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_SEARCHDEFINITION`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" on `AD_COLUMN_ID`, `AD_MESSAGE_ID`, `AD_STYLE_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `ENTITYTYPE`, `PO_WINDOW_ID` (CON-3599 to CON-3605; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SEARCHDEFINITION_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SEARCHDEFINITION` — [model page](../../target/silver/tables/adempiere__ad_searchdefinition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_searchdefinition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

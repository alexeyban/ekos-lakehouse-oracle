---
title: "TR-151 ADEMPIERE__AD_SEARCHDEFINITION"
order: 550
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.34a5bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-151 ADEMPIERE__AD_SEARCHDEFINITION

|  |  |
|---|---|
| ID | TR-151 |
| Input | `bronze_idem_ADEMPIERE.AD_SEARCHDEFINITION` (from [ADEMPIERE.AD_SEARCHDEFINITION](../../source/tables/adempiere.ad_searchdefinition.md)) |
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
| BR-087 | `ADEMPIERE__AD_SEARCHDEFINITION`.`SEARCHTYPE`: accepted_values ['Q', 'T'] (from application code). | accepted_values ['Q', 'T']: not run |
| CON-1004 | `silver_ADEMPIERE.AD_SEARCHDEFINITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SEARCHDEFINITION_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `CREATED`, `DATATYPE`, `ENTITYTYPE`, `ISACTIVE`, `ISDEFAULT`, `SEARCHTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-1850 | `silver_ADEMPIERE.AD_SEARCHDEFINITION` has one row per `AD_SEARCHDEFINITION_ID`. | unique: not run |
| CON-3058 | `ADEMPIERE__AD_SEARCHDEFINITION`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3059 | `ADEMPIERE__AD_SEARCHDEFINITION`.`AD_MESSAGE_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-3060 | `ADEMPIERE__AD_SEARCHDEFINITION`.`AD_STYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-3061 | `ADEMPIERE__AD_SEARCHDEFINITION`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3062 | `ADEMPIERE__AD_SEARCHDEFINITION`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3063 | `ADEMPIERE__AD_SEARCHDEFINITION`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3064 | `ADEMPIERE__AD_SEARCHDEFINITION`.`PO_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SEARCHDEFINITION_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SEARCHDEFINITION` — [model page](../../target/silver/tables/adempiere__ad_searchdefinition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_searchdefinition-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

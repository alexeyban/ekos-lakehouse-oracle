---
title: "TR-216 ADEMPIERE__AD_VIEWCOLUMN"
order: 615
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6888b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-216 ADEMPIERE__AD_VIEWCOLUMN

|  |  |
|---|---|
| ID | TR-216 |
| Input | `bronze_idem_ADEMPIERE.AD_VIEWCOLUMN` (from [ADEMPIERE.AD_VIEWCOLUMN](../../source/tables/adempiere.ad_viewcolumn.md)) |
| Output | `silver_ADEMPIERE.AD_VIEWCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_viewcolumn.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_VIEWCOLUMN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_VIEWCOLUMN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_VIEWCOLUMN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_VIEWCOLUMN_ID`, `AD_VIEWCOLUMN_UU`, `AD_VIEWCOMPONENT_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `DBDATATYPE`, `DESCRIPTION`, `ENTITYTYPE`, `HELP` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-131 | `ADEMPIERE__AD_VIEWCOLUMN`.`DBDATATYPE`: accepted_values ['B', 'C', 'D', 'I', 'L', 'N', 'T', 'V'] (from application code). | accepted_values ['B', 'C', 'D', 'I', 'L', 'N', 'T', 'V']: not run |
| CON-1069 | `silver_ADEMPIERE.AD_VIEWCOLUMN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_VIEWCOLUMN_ID`, `AD_VIEWCOMPONENT_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1914 | `silver_ADEMPIERE.AD_VIEWCOLUMN` has one row per `AD_VIEWCOLUMN_ID`. | unique: not run |
| CON-3281 | `ADEMPIERE__AD_VIEWCOLUMN`.`AD_VIEWCOMPONENT_ID` references ADEMPIERE__AD_VIEWCOMPONENT."AD_VIEWCOMPONENT_ID". | relationships → ADEMPIERE__AD_VIEWCOMPONENT."AD_VIEWCOMPONENT_ID": not run |
| CON-3282 | `ADEMPIERE__AD_VIEWCOLUMN`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_VIEWCOLUMN_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_VIEWCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_viewcolumn.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_viewcolumn-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

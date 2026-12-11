---
title: "TR-132 ADEMPIERE__AD_REF_TABLE"
order: 531
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.056f22
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-132 ADEMPIERE__AD_REF_TABLE

|  |  |
|---|---|
| ID | TR-132 |
| Input | `bronze_idem_ADEMPIERE.AD_REF_TABLE` (from [ADEMPIERE.AD_REF_TABLE](../../source/tables/adempiere.ad_ref_table.md)) |
| Output | `silver_ADEMPIERE.AD_REF_TABLE` — [model page](../../target/silver/tables/adempiere__ad_ref_table.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REF_TABLE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REFERENCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REFERENCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALUEDISPLAYED` = computed as `CASE "ISVALUEDISPLAYED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_REFERENCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TABLE_ID`, `AD_KEY`, `AD_DISPLAY`, `WHERECLAUSE`, `ORDERBYCLAUSE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1831 | `silver_ADEMPIERE.AD_REF_TABLE` has one row per `AD_REFERENCE_ID`. | unique: not run |
| CON-3000 | `ADEMPIERE__AD_REF_TABLE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3001 | `ADEMPIERE__AD_REF_TABLE`.`AD_DISPLAY` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3002 | `ADEMPIERE__AD_REF_TABLE`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-3003 | `ADEMPIERE__AD_REF_TABLE`.`AD_KEY` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3004 | `ADEMPIERE__AD_REF_TABLE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3005 | `ADEMPIERE__AD_REF_TABLE`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3006 | `ADEMPIERE__AD_REF_TABLE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3007 | `ADEMPIERE__AD_REF_TABLE`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3008 | `ADEMPIERE__AD_REF_TABLE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-985 | `silver_ADEMPIERE.AD_REF_TABLE`: `AD_CLIENT_ID`, `AD_DISPLAY`, `AD_KEY`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISVALUEDISPLAYED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REFERENCE_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_REF_TABLE` — [model page](../../target/silver/tables/adempiere__ad_ref_table.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_ref_table-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-058 ADEMPIERE__AD_INFOPROCESS"
order: 457
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.79e3a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-058 ADEMPIERE__AD_INFOPROCESS

How `silver_ADEMPIERE.AD_INFOPROCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-058 |
| Input | `bronze_idem_ADEMPIERE.AD_INFOPROCESS` (from [ADEMPIERE.AD_INFOPROCESS](../../source/data-model/ad/ad_infoprocess.md)) |
| Output | `silver_ADEMPIERE.AD_INFOPROCESS` — [model page](../../target/silver/tables/adempiere__ad_infoprocess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_INFOPROCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_INFOPROCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_INFOPROCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_INFOPROCESS_ID`, `AD_INFOPROCESS_UU`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `IMAGEURL`, `SEQNO`, `AD_PROCESS_ID`, `AD_INFOWINDOW_ID` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-039 | `ADEMPIERE__AD_INFOPROCESS`.`LAYOUTTYPE`: accepted values `B` Button, `L` List, `M` Menu (from application code). | accepted values `B` Button, `L` List, `M` Menu: not run |
| CON-1452 | `silver_ADEMPIERE.AD_INFOPROCESS`: `AD_CLIENT_ID`, `AD_INFOPROCESS_ID`, `AD_INFOPROCESS_UU`, `AD_ORG_ID`, `AD_PROCESS_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `LAYOUTTYPE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2298 | `silver_ADEMPIERE.AD_INFOPROCESS` has one row per `AD_INFOPROCESS_ID`. | unique: not run |
| CON-3267 | `ADEMPIERE__AD_INFOPROCESS`.`AD_INFOCOLUMN_ID` references ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID". | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID": not run |
| CON-3268 | `ADEMPIERE__AD_INFOPROCESS`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-3269 | `ADEMPIERE__AD_INFOPROCESS`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3270 | `ADEMPIERE__AD_INFOPROCESS`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_INFOPROCESS_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_INFOPROCESS` — [model page](../../target/silver/tables/adempiere__ad_infoprocess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_infoprocess-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

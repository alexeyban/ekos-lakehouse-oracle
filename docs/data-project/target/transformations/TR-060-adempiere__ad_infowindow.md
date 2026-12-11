---
title: "TR-060 ADEMPIERE__AD_INFOWINDOW"
order: 459
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.907ad3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-060 ADEMPIERE__AD_INFOWINDOW

|  |  |
|---|---|
| ID | TR-060 |
| Input | `bronze_idem_ADEMPIERE.AD_INFOWINDOW` (from [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md)) |
| Output | `silver_ADEMPIERE.AD_INFOWINDOW` — [model page](../../target/silver/tables/adempiere__ad_infowindow.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_INFOWINDOW`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_INFOWINDOW_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_INFOWINDOW_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDISTINCT` = computed as `CASE "ISDISTINCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSHOWINDASHBOARD` = computed as `CASE "ISSHOWINDASHBOARD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISLOADPAGENUM` = computed as `CASE "ISLOADPAGENUM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `AD_INFOWINDOW_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TABLE_ID`, `ENTITYTYPE` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1759 | `silver_ADEMPIERE.AD_INFOWINDOW` has one row per `AD_INFOWINDOW_ID`. | unique: not run |
| CON-2739 | `ADEMPIERE__AD_INFOWINDOW`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID". | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID": not run |
| CON-2740 | `ADEMPIERE__AD_INFOWINDOW`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2741 | `ADEMPIERE__AD_INFOWINDOW`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2742 | `ADEMPIERE__AD_INFOWINDOW`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-2743 | `ADEMPIERE__AD_INFOWINDOW`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-2744 | `ADEMPIERE__AD_INFOWINDOW`.`PO_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-913 | `silver_ADEMPIERE.AD_INFOWINDOW`: `AD_CLIENT_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `FROMCLAUSE`, `ISACTIVE`, `ISDEFAULT`, `ISDISTINCT`, `ISSHOWINDASHBOARD`, `ISVALID`, `MAXQUERYRECORDS`, `NAME`, `PAGINGSIZE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_INFOWINDOW_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_INFOWINDOW` — [model page](../../target/silver/tables/adempiere__ad_infowindow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_infowindow-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-106 ADEMPIERE__AD_PRINTFORMAT"
order: 505
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.251a61
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-106 ADEMPIERE__AD_PRINTFORMAT

|  |  |
|---|---|
| ID | TR-106 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTFORMAT` (from [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTFORMAT` — [model page](../../target/silver/tables/adempiere__ad_printformat.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTFORMAT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISTABLEBASED` = computed as `CASE "ISTABLEBASED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISFORM` = computed as `CASE "ISFORM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISSTANDARDHEADERFOOTER` = computed as `CASE "ISSTANDARDHEADERFOOTER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISBREAKPAGEPERRECORD` = computed as `CASE "ISBREAKPAGEPERRECORD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_PRINTFORMAT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_TABLE_ID`, `AD_PRINTPAPER_ID`, `AD_PRINTCOLOR_ID` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1805 | `silver_ADEMPIERE.AD_PRINTFORMAT` has one row per `AD_PRINTFORMAT_ID`. | unique: not run |
| CON-2906 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2907 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_PRINTFONT_ID` references ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID". | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID": not run |
| CON-2908 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_PRINTHEADERFOOTER_ID` references ADEMPIERE__AD_PRINTHEADERFOOTER."AD_PRINTHEADERFOOTER_ID". | relationships → ADEMPIERE__AD_PRINTHEADERFOOTER."AD_PRINTHEADERFOOTER_ID": not run |
| CON-2909 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_PRINTPAPER_ID` references ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID". | relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID": not run |
| CON-2910 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_PRINTTABLEFORMAT_ID` references ADEMPIERE__AD_PRINTTABLEFORMAT."AD_PRINTTABLEFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTTABLEFORMAT."AD_PRINTTABLEFORMAT_ID": not run |
| CON-2911 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_REPORTVIEW_ID` references ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID". | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID": not run |
| CON-2912 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2913 | `ADEMPIERE__AD_PRINTFORMAT`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-2914 | `ADEMPIERE__AD_PRINTFORMAT`.`JASPERPROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-959 | `silver_ADEMPIERE.AD_PRINTFORMAT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTCOLOR_ID`, `AD_PRINTFONT_ID`, `AD_PRINTFORMAT_ID`, `AD_PRINTPAPER_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `FOOTERMARGIN`, `HEADERMARGIN`, `ISACTIVE`, `ISBREAKPAGEPERRECORD`, `ISDEFAULT`, `ISFORM`, `ISSTANDARDHEADERFOOTER`, `ISTABLEBASED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |

## Error handling

- No row is dropped by a filter.
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PRINTFORMAT` — [model page](../../target/silver/tables/adempiere__ad_printformat.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_printformat-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-116 ADEMPIERE__AD_PRINTTABLEFORMAT"
order: 515
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.af343b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-116 ADEMPIERE__AD_PRINTTABLEFORMAT

|  |  |
|---|---|
| ID | TR-116 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTTABLEFORMAT` (from [ADEMPIERE.AD_PRINTTABLEFORMAT](../../source/tables/adempiere.ad_printtableformat.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTTABLEFORMAT` — [model page](../../target/silver/tables/adempiere__ad_printtableformat.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTTABLEFORMAT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PRINTTABLEFORMAT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PRINTTABLEFORMAT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPAINTBOUNDARYLINES` = computed as `CASE "ISPAINTBOUNDARYLINES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPAINTHLINES` = computed as `CASE "ISPAINTHLINES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPAINTVLINES` = computed as `CASE "ISPAINTVLINES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISPRINTFUNCTIONSYMBOLS` = computed as `CASE "ISPRINTFUNCTIONSYMBOLS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `IMAGEISATTACHED` = computed as `CASE "IMAGEISATTACHED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISPAINTHEADERLINES` = computed as `CASE "ISPAINTHEADERLINES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISMULTILINEHEADER` = computed as `CASE "ISMULTILINEHEADER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
19. (result) Pass through `AD_PRINTTABLEFORMAT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `HDR_PRINTFONT_ID`, `HDRTEXTFG_PRINTCOLOR_ID`, `HDRTEXTBG_PRINTCOLOR_ID`, `HDRLINE_PRINTCOLOR_ID`, `FUNCT_PRINTFONT_ID` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-062 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`HDRSTROKETYPE`: accepted_values ['2', 'D', 'S', 'd'] (from application code). | accepted_values ['2', 'D', 'S', 'd']: not run |
| BR-063 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`LINESTROKETYPE`: accepted_values ['2', 'D', 'S', 'd'] (from application code). | accepted_values ['2', 'D', 'S', 'd']: not run |
| CON-1815 | `silver_ADEMPIERE.AD_PRINTTABLEFORMAT` has one row per `AD_PRINTTABLEFORMAT_ID`. | unique: not run |
| CON-2940 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-2941 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`FUNCTBG_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2942 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`FUNCTFG_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2943 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`FUNCT_PRINTFONT_ID` references ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID". | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID": not run |
| CON-2944 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`HDRLINE_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2945 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`HDRTEXTBG_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2946 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`HDRTEXTFG_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2947 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`HDR_PRINTFONT_ID` references ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID". | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID": not run |
| CON-2948 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`LINE_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-969 | `silver_ADEMPIERE.AD_PRINTTABLEFORMAT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTTABLEFORMAT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `ISMULTILINEHEADER`, `ISPAINTBOUNDARYLINES`, `ISPAINTHEADERLINES`, `ISPAINTHLINES`, `ISPAINTVLINES`, `ISPRINTFUNCTIONSYMBOLS`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTTABLEFORMAT_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTTABLEFORMAT` — [model page](../../target/silver/tables/adempiere__ad_printtableformat.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_printtableformat-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

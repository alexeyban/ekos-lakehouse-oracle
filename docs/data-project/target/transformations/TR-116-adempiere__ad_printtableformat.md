---
title: "TR-116 ADEMPIERE__AD_PRINTTABLEFORMAT"
order: 515
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.54c8c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-116 ADEMPIERE__AD_PRINTTABLEFORMAT

How `silver_ADEMPIERE.AD_PRINTTABLEFORMAT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-116 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTTABLEFORMAT` (from [ADEMPIERE.AD_PRINTTABLEFORMAT](../../source/data-model/ad/ad_printtableformat.md)) |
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
9. 9 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISPAINTBOUNDARYLINES`, `ISPAINTHLINES`, `ISPAINTVLINES`, `ISPRINTFUNCTIONSYMBOLS`, `ISDEFAULT`, `IMAGEISATTACHED`, `ISPAINTHEADERLINES`, `ISMULTILINEHEADER`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_PRINTTABLEFORMAT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `HDR_PRINTFONT_ID`, `HDRTEXTFG_PRINTCOLOR_ID`, `HDRTEXTBG_PRINTCOLOR_ID`, `HDRLINE_PRINTCOLOR_ID`, `FUNCT_PRINTFONT_ID` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-062 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`HDRSTROKETYPE`: accepted values `2` Dash-Dotted Line, `D` Dashed Line, `S` Solid Line, `d` Dotted Line (from application code). | accepted values `2` Dash-Dotted Line, `D` Dashed Line, `S` Solid Line, `d` Dotted Line: not run |
| CON-063 | `ADEMPIERE__AD_PRINTTABLEFORMAT`.`LINESTROKETYPE`: accepted values `2` Dash-Dotted Line, `D` Dashed Line, `S` Solid Line, `d` Dotted Line (from application code). | accepted values `2` Dash-Dotted Line, `D` Dashed Line, `S` Solid Line, `d` Dotted Line: not run |
| CON-1510 | `silver_ADEMPIERE.AD_PRINTTABLEFORMAT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTTABLEFORMAT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `ISMULTILINEHEADER`, `ISPAINTBOUNDARYLINES`, `ISPAINTHEADERLINES`, `ISPAINTHLINES`, `ISPAINTVLINES`, `ISPRINTFUNCTIONSYMBOLS`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2356 | `silver_ADEMPIERE.AD_PRINTTABLEFORMAT` has one row per `AD_PRINTTABLEFORMAT_ID`. | unique: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__AD_PRINTTABLEFORMAT`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" on `AD_IMAGE_ID`, `FUNCTBG_PRINTCOLOR_ID`, `FUNCTFG_PRINTCOLOR_ID`, `FUNCT_PRINTFONT_ID`, `HDRLINE_PRINTCOLOR_ID`, `HDRTEXTBG_PRINTCOLOR_ID`, `HDRTEXTFG_PRINTCOLOR_ID`, `HDR_PRINTFONT_ID`, `LINE_PRINTCOLOR_ID` (CON-3481 to CON-3489; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTTABLEFORMAT_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTTABLEFORMAT` — [model page](../../target/silver/tables/adempiere__ad_printtableformat.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_printtableformat-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

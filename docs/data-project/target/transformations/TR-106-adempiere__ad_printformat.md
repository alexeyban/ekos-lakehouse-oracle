---
title: "TR-106 ADEMPIERE__AD_PRINTFORMAT"
order: 505
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.189f9d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-106 ADEMPIERE__AD_PRINTFORMAT

How `silver_ADEMPIERE.AD_PRINTFORMAT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-106 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTFORMAT` (from [ADEMPIERE.AD_PRINTFORMAT](../../source/data-model/ad/ad_printformat.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTFORMAT` — [model page](../../target/silver/tables/adempiere__ad_printformat.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTFORMAT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISTABLEBASED`, `ISFORM`, `ISSTANDARDHEADERFOOTER`, `ISDEFAULT`, `ISBREAKPAGEPERRECORD`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_PRINTFORMAT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_TABLE_ID`, `AD_PRINTPAPER_ID`, `AD_PRINTCOLOR_ID` and 14 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1500 | `silver_ADEMPIERE.AD_PRINTFORMAT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTCOLOR_ID`, `AD_PRINTFONT_ID`, `AD_PRINTFORMAT_ID`, `AD_PRINTPAPER_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `FOOTERMARGIN`, `HEADERMARGIN`, `ISACTIVE`, `ISBREAKPAGEPERRECORD`, `ISDEFAULT`, `ISFORM`, `ISSTANDARDHEADERFOOTER`, `ISTABLEBASED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2346 | `silver_ADEMPIERE.AD_PRINTFORMAT` has one row per `AD_PRINTFORMAT_ID`. | unique: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__AD_PRINTFORMAT`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" on `AD_PRINTCOLOR_ID`, `AD_PRINTFONT_ID`, `AD_PRINTHEADERFOOTER_ID`, `AD_PRINTPAPER_ID`, `AD_PRINTTABLEFORMAT_ID`, `AD_REPORTVIEW_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `JASPERPROCESS_ID` (CON-3447 to CON-3455; tests: not run 9).

## Error handling

- No row is dropped by a filter.
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PRINTFORMAT` — [model page](../../target/silver/tables/adempiere__ad_printformat.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_printformat-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-060 ADEMPIERE__AD_INFOWINDOW"
order: 459
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4aec07
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-060 ADEMPIERE__AD_INFOWINDOW

How `silver_ADEMPIERE.AD_INFOWINDOW` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-060 |
| Input | `bronze_idem_ADEMPIERE.AD_INFOWINDOW` (from [ADEMPIERE.AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md)) |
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
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `PROCESSING`, `ISDEFAULT`, `ISDISTINCT`, `ISVALID`, `ISSHOWINDASHBOARD`, `ISLOADPAGENUM`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_INFOWINDOW_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TABLE_ID`, `ENTITYTYPE` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1454 | `silver_ADEMPIERE.AD_INFOWINDOW`: `AD_CLIENT_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `FROMCLAUSE`, `ISACTIVE`, `ISDEFAULT`, `ISDISTINCT`, `ISSHOWINDASHBOARD`, `ISVALID`, `MAXQUERYRECORDS`, `NAME`, `PAGINGSIZE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2300 | `silver_ADEMPIERE.AD_INFOWINDOW` has one row per `AD_INFOWINDOW_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_INFOWINDOW`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" on `AD_CTXHELP_ID`, `AD_PROCESS_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `ENTITYTYPE`, `PO_WINDOW_ID` (CON-3280 to CON-3285; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_INFOWINDOW_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_INFOWINDOW` — [model page](../../target/silver/tables/adempiere__ad_infowindow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_infowindow-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

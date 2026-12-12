---
title: "TR-164 ADEMPIERE__AD_TAB"
order: 563
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fcdeff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-164 ADEMPIERE__AD_TAB

How `silver_ADEMPIERE.AD_TAB` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-164 |
| Input | `bronze_idem_ADEMPIERE.AD_TAB` (from [ADEMPIERE.AD_TAB](../../source/data-model/ad/ad_tab.md)) |
| Output | `silver_ADEMPIERE.AD_TAB` — [model page](../../target/silver/tables/adempiere__ad_tab.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TAB`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TAB_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TAB_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 12 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSINGLEROW`, `ISINFOTAB`, `ISTRANSLATIONTAB`, `ISREADONLY`, `HASTREE`, `PROCESSING`, `ISSORTTAB`, `ISINSERTRECORD`, `ISADVANCEDTAB`, `ISLOOKUPONLYSELECTION`, `ISALLOWADVANCEDLOOKUP`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_TAB_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TABLE_ID`, `AD_WINDOW_ID` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-092 | `ADEMPIERE__AD_TAB`.`AD_TABTYPE`: accepted values `FORM` Form, `SORT` Sort (from application code). | accepted values `FORM` Form, `SORT` Sort: not run |
| CON-093 | `ADEMPIERE__AD_TAB`.`ISHIGHVOLUME`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-094 | `ADEMPIERE__AD_TAB`.`TREEDISPLAYEDON`: accepted values `B` Both, `D` Detail Tab, `M` Master Tab (from application code). | accepted values `B` Both, `D` Detail Tab, `M` Master Tab: not run |
| CON-1558 | `silver_ADEMPIERE.AD_TAB`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_TAB_ID`, `AD_WINDOW_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `HASTREE`, `ISACTIVE`, `ISADVANCEDTAB`, `ISINSERTRECORD`, `ISREADONLY`, `ISSINGLEROW`, `ISSORTTAB`, `ISTRANSLATIONTAB`, `NAME`, `SEQNO`, `TABLEVEL`, `TREEDISPLAYEDON`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2404 | `silver_ADEMPIERE.AD_TAB` has one row per `AD_TAB_ID`. | unique: not run |

- **13 foreign key rules** of one kind, like `ADEMPIERE__AD_TAB`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_COLUMNSORTORDER_ID`, `AD_COLUMNSORTYESNO_ID`, `AD_COLUMN_ID`, `AD_CTXHELP_ID`, `AD_IMAGE_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `ENTITYTYPE`, `INCLUDED_TAB_ID`, `PARENT_COLUMN_ID` (CON-3637 to CON-3649; tests: not run 13).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TAB_ID; rows deleted in the source (tombstones).
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TAB` — [model page](../../target/silver/tables/adempiere__ad_tab.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_tab-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

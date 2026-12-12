---
title: "TR-198 ADEMPIERE__AD_USERDEF_FIELD"
order: 597
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c33285
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-198 ADEMPIERE__AD_USERDEF_FIELD

How `silver_ADEMPIERE.AD_USERDEF_FIELD` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-198 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_FIELD` (from [ADEMPIERE.AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_FIELD` — [model page](../../target/silver/tables/adempiere__ad_userdef_field.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_FIELD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_FIELD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_FIELD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISDISPLAYED`, `ISREADONLY`, `ISSAMELINE`, `ISUPDATEABLE`, `ISAUTOCOMPLETE`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_USERDEF_FIELD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USERDEF_TAB_ID`, `AD_FIELD_ID`, `NAME`, `DESCRIPTION`, `HELP` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-111 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISALWAYSUPDATEABLE`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-112 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISDISPLAYEDGRID`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-113 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISHTML`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-114 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISMANDATORY`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-115 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISTOOLBARBUTTON`: accepted values `B` Both, `N` Window, `Y` Toolbar (from application code). | accepted values `B` Both, `N` Window, `Y` Toolbar: not run |
| CON-1592 | `silver_ADEMPIERE.AD_USERDEF_FIELD`: `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_ORG_ID`, `AD_USERDEF_FIELD_ID`, `AD_USERDEF_TAB_ID`, `CREATED`, `CREATEDBY`, `DISPLAYLENGTH`, `ISACTIVE`, `SEQNO`, `SEQNOGRID`, `SORTNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2437 | `silver_ADEMPIERE.AD_USERDEF_FIELD` has one row per `AD_USERDEF_FIELD_ID`. | unique: not run |

- **11 foreign key rules** of one kind, like `ADEMPIERE__AD_USERDEF_FIELD`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID" on `AD_CHART_ID`, `AD_FIELDGROUP_ID`, `AD_FIELDSTYLE_ID`, `AD_FIELD_ID`, `AD_LABELSTYLE_ID`, `AD_REFERENCE_ID`, `AD_REFERENCE_VALUE_ID`, `AD_USERDEF_TAB_ID`, `AD_VAL_RULE_ID`, `AD_VAL_RULE_LOOKUP_ID`, `PA_DASHBOARDCONTENT_ID` (CON-3738 to CON-3748; tests: not run 11).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_FIELD_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_FIELD` — [model page](../../target/silver/tables/adempiere__ad_userdef_field.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_userdef_field-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

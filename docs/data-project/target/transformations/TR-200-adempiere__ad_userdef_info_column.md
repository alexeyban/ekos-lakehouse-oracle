---
title: "TR-200 ADEMPIERE__AD_USERDEF_INFO_COLUMN"
order: 599
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4c01dc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-200 ADEMPIERE__AD_USERDEF_INFO_COLUMN

How `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-200 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_COLUMN` (from [ADEMPIERE.AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_userdef_info_column.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_COLUMN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_INFO_COLUMN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_INFO_COLUMN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_USERDEF_INFO_COLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_INFOCOLUMN_ID`, `NAME`, `DESCRIPTION`, `HELP`, `AD_USERDEF_INFO_COLUMN_UU` and 19 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-122 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`QUERYOPERATOR`: accepted values `!=` !=, `<` &lt;, `<=` &lt;=, `=` =, `>` &gt;, `>=` &gt;=, `LIKE` Full Like, `Like` Like (from application code). | accepted values `!=` !=, `<` &lt;, `<=` &lt;=, `=` =, `>` &gt;, `>=` &gt;=, `LIKE` Full Like, `Like` Like: not run |
| CON-1594 | `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN`: `AD_CLIENT_ID`, `AD_INFOCOLUMN_ID`, `AD_ORG_ID`, `AD_USERDEF_INFO_COLUMN_ID`, `AD_USERDEF_INFO_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2439 | `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` has one row per `AD_USERDEF_INFO_COLUMN_ID`. | unique: not run |

- **6 code assumption rules** of one kind, like `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`ISAUTOCOMPLETE`: accepted values `N` No, `Y` Yes (from application code) on `ISAUTOCOMPLETE`, `ISDISPLAYED`, `ISMANDATORY`, `ISQUERYAFTERCHANGE`, `ISQUERYCRITERIA`, `ISREADONLY` (CON-116 to CON-121; tests: not run 6).
- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`AD_FIELDSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID" on `AD_FIELDSTYLE_ID`, `AD_INFOCOLUMN_ID`, `AD_REFERENCE_ID`, `AD_REFERENCE_VALUE_ID`, `AD_USERDEF_INFO_ID`, `AD_VAL_RULE_ID` (CON-3755 to CON-3760; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_INFO_COLUMN_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_userdef_info_column.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_userdef_info_column-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

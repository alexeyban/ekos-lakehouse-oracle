---
title: "TR-205 ADEMPIERE__AD_USERDEF_THEME"
order: 604
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7e00fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-205 ADEMPIERE__AD_USERDEF_THEME

How `silver_ADEMPIERE.AD_USERDEF_THEME` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-205 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_THEME` (from [ADEMPIERE.AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_THEME` — [model page](../../target/silver/tables/adempiere__ad_userdef_theme.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_THEME`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_THEME_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_THEME_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `AD_USERDEF_THEME_ID`, `AD_USERDEF_THEME_UU`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `THEME`, `UPDATED` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1599 | `silver_ADEMPIERE.AD_USERDEF_THEME`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USERDEF_THEME_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `THEME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2444 | `silver_ADEMPIERE.AD_USERDEF_THEME` has one row per `AD_USERDEF_THEME_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_USERDEF_THEME`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `CREATEDBY`, `UPDATEDBY` (CON-3776 to CON-3781; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_THEME_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_THEME` — [model page](../../target/silver/tables/adempiere__ad_userdef_theme.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_userdef_theme-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

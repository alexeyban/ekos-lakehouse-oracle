---
title: "TR-206 ADEMPIERE__AD_USERDEF_THEME_DETAIL"
order: 605
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e8dbb0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-206 ADEMPIERE__AD_USERDEF_THEME_DETAIL

How `silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-206 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_THEME_DETAIL` (from [ADEMPIERE.AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL` — [model page](../../target/silver/tables/adempiere__ad_userdef_theme_detail.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_THEME_DETAIL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_THEME_DETAIL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_THEME_DETAIL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USERDEF_THEME_DETAIL_ID`, `AD_USERDEF_THEME_DETAIL_UU`, `AD_USERDEF_THEME_ID`, `CREATED`, `CREATEDBY`, `CURRENTVALUE`, `NEWVALUE`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1600 | `silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USERDEF_THEME_DETAIL_ID`, `AD_USERDEF_THEME_ID`, `CREATED`, `CREATEDBY`, `CURRENTVALUE`, `ISACTIVE`, `NEWVALUE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2445 | `silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL` has one row per `AD_USERDEF_THEME_DETAIL_ID`. | unique: not run |
| CON-3782 | `ADEMPIERE__AD_USERDEF_THEME_DETAIL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3783 | `ADEMPIERE__AD_USERDEF_THEME_DETAIL`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3784 | `ADEMPIERE__AD_USERDEF_THEME_DETAIL`.`AD_USERDEF_THEME_ID` references ADEMPIERE__AD_USERDEF_THEME."AD_USERDEF_THEME_ID". | relationships → ADEMPIERE__AD_USERDEF_THEME."AD_USERDEF_THEME_ID": not run |
| CON-3785 | `ADEMPIERE__AD_USERDEF_THEME_DETAIL`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3786 | `ADEMPIERE__AD_USERDEF_THEME_DETAIL`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_THEME_DETAIL_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL` — [model page](../../target/silver/tables/adempiere__ad_userdef_theme_detail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_userdef_theme_detail-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

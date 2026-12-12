---
title: "TR-126 ADEMPIERE__AD_RECENTITEM"
order: 525
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9da6cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-126 ADEMPIERE__AD_RECENTITEM

How `silver_ADEMPIERE.AD_RECENTITEM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-126 |
| Input | `bronze_idem_ADEMPIERE.AD_RECENTITEM` (from [ADEMPIERE.AD_RECENTITEM](../../source/data-model/ad/ad_recentitem.md)) |
| Output | `silver_ADEMPIERE.AD_RECENTITEM` — [model page](../../target/silver/tables/adempiere__ad_recentitem.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_RECENTITEM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_RECENTITEM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_RECENTITEM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RECENTITEM_ID`, `AD_ROLE_ID`, `AD_TAB_ID`, `AD_TABLE_ID`, `AD_USER_ID`, `AD_WINDOW_ID`, `CREATED`, `CREATEDBY`, `RECORD_ID`, `UPDATED` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1520 | `silver_ADEMPIERE.AD_RECENTITEM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RECENTITEM_ID`, `AD_ROLE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2366 | `silver_ADEMPIERE.AD_RECENTITEM` has one row per `AD_RECENTITEM_ID`. | unique: not run |
| CON-3522 | `ADEMPIERE__AD_RECENTITEM`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3523 | `ADEMPIERE__AD_RECENTITEM`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3524 | `ADEMPIERE__AD_RECENTITEM`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3525 | `ADEMPIERE__AD_RECENTITEM`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3526 | `ADEMPIERE__AD_RECENTITEM`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_RECENTITEM_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_RECENTITEM` — [model page](../../target/silver/tables/adempiere__ad_recentitem.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_recentitem-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

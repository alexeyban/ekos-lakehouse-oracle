---
title: "TR-100 ADEMPIERE__AD_POSTIT"
order: 499
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e56e59
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-100 ADEMPIERE__AD_POSTIT

|  |  |
|---|---|
| ID | TR-100 |
| Input | `bronze_idem_ADEMPIERE.AD_POSTIT` (from [ADEMPIERE.AD_POSTIT](../../source/tables/adempiere.ad_postit.md)) |
| Output | `silver_ADEMPIERE.AD_POSTIT` — [model page](../../target/silver/tables/adempiere__ad_postit.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_POSTIT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_POSTIT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_POSTIT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_POSTIT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `TEXT`, `RECORD_ID`, `UPDATED`, `UPDATEDBY`, `AD_POSTIT_UU`, `RECORD_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1799 | `silver_ADEMPIERE.AD_POSTIT` has one row per `AD_POSTIT_ID`. | unique: not run |
| CON-2873 | `ADEMPIERE__AD_POSTIT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2874 | `ADEMPIERE__AD_POSTIT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2875 | `ADEMPIERE__AD_POSTIT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2876 | `ADEMPIERE__AD_POSTIT`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2877 | `ADEMPIERE__AD_POSTIT`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-953 | `silver_ADEMPIERE.AD_POSTIT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_POSTIT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_POSTIT_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_POSTIT` — [model page](../../target/silver/tables/adempiere__ad_postit.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_postit-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

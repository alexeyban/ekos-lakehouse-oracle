---
title: "TR-213 ADEMPIERE__AD_USER_SUBSTITUTE"
order: 612
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3ef8ed
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-213 ADEMPIERE__AD_USER_SUBSTITUTE

|  |  |
|---|---|
| ID | TR-213 |
| Input | `bronze_idem_ADEMPIERE.AD_USER_SUBSTITUTE` (from [ADEMPIERE.AD_USER_SUBSTITUTE](../../source/tables/adempiere.ad_user_substitute.md)) |
| Output | `silver_ADEMPIERE.AD_USER_SUBSTITUTE` — [model page](../../target/silver/tables/adempiere__ad_user_substitute.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USER_SUBSTITUTE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USER_SUBSTITUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USER_SUBSTITUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_USER_SUBSTITUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `NAME`, `DESCRIPTION`, `SUBSTITUTE_ID`, `VALIDFROM` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1066 | `silver_ADEMPIERE.AD_USER_SUBSTITUTE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `AD_USER_SUBSTITUTE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `SUBSTITUTE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1911 | `silver_ADEMPIERE.AD_USER_SUBSTITUTE` has one row per `AD_USER_SUBSTITUTE_ID`. | unique: not run |
| CON-3269 | `ADEMPIERE__AD_USER_SUBSTITUTE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3270 | `ADEMPIERE__AD_USER_SUBSTITUTE`.`SUBSTITUTE_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USER_SUBSTITUTE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_USER_SUBSTITUTE` — [model page](../../target/silver/tables/adempiere__ad_user_substitute.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_user_substitute-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

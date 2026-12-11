---
title: "TR-322 ADEMPIERE__CM_CHATTYPEUPDATE"
order: 721
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d6762b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-322 ADEMPIERE__CM_CHATTYPEUPDATE

|  |  |
|---|---|
| ID | TR-322 |
| Input | `bronze_idem_ADEMPIERE.CM_CHATTYPEUPDATE` (from [ADEMPIERE.CM_CHATTYPEUPDATE](../../source/tables/adempiere.cm_chattypeupdate.md)) |
| Output | `silver_ADEMPIERE.CM_CHATTYPEUPDATE` — [model page](../../target/silver/tables/adempiere__cm_chattypeupdate.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CHATTYPEUPDATE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CHATTYPE_ID`, `AD_USER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CHATTYPE_ID`, `AD_USER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `CM_CHATTYPE_ID`, `AD_USER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CM_CHATTYPEUPDATE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1175 | `silver_ADEMPIERE.CM_CHATTYPEUPDATE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CM_CHATTYPE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSELFSERVICE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2019 | `silver_ADEMPIERE.CM_CHATTYPEUPDATE` has one row per `CM_CHATTYPE_ID`, `AD_USER_ID`. | unique combination (CM_CHATTYPE_ID, AD_USER_ID): not run |
| CON-3640 | `ADEMPIERE__CM_CHATTYPEUPDATE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3641 | `ADEMPIERE__CM_CHATTYPEUPDATE`.`CM_CHATTYPE_ID` references ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID". | relationships → ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CHATTYPE_ID, AD_USER_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_CHATTYPEUPDATE` — [model page](../../target/silver/tables/adempiere__cm_chattypeupdate.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__cm_chattypeupdate-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

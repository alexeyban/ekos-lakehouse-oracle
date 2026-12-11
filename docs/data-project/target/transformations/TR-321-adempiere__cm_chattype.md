---
title: "TR-321 ADEMPIERE__CM_CHATTYPE"
order: 720
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9f0a8b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-321 ADEMPIERE__CM_CHATTYPE

|  |  |
|---|---|
| ID | TR-321 |
| Input | `bronze_idem_ADEMPIERE.CM_CHATTYPE` (from [ADEMPIERE.CM_CHATTYPE](../../source/tables/adempiere.cm_chattype.md)) |
| Output | `silver_ADEMPIERE.CM_CHATTYPE` — [model page](../../target/silver/tables/adempiere__cm_chattype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CHATTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CHATTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CHATTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_CHATTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_TABLE_ID`, `MODERATIONTYPE`, `CM_CHATTYPE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-229 | `ADEMPIERE__CM_CHATTYPE`.`MODERATIONTYPE`: accepted_values ['A', 'B', 'N'] (from application code). | accepted_values ['A', 'B', 'N']: not run |
| CON-1174 | `silver_ADEMPIERE.CM_CHATTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CM_CHATTYPE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2018 | `silver_ADEMPIERE.CM_CHATTYPE` has one row per `CM_CHATTYPE_ID`. | unique: not run |
| CON-3639 | `ADEMPIERE__CM_CHATTYPE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CHATTYPE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.CM_CHATTYPE` — [model page](../../target/silver/tables/adempiere__cm_chattype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__cm_chattype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

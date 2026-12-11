---
title: "TR-536 ADEMPIERE__C_USERREMUNERATION"
order: 935
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.90daad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-536 ADEMPIERE__C_USERREMUNERATION

|  |  |
|---|---|
| ID | TR-536 |
| Input | `bronze_idem_ADEMPIERE.C_USERREMUNERATION` (from [ADEMPIERE.C_USERREMUNERATION](../../source/tables/adempiere.c_userremuneration.md)) |
| Output | `silver_ADEMPIERE.C_USERREMUNERATION` — [model page](../../target/silver/tables/adempiere__c_userremuneration.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_USERREMUNERATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_USERREMUNERATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_USERREMUNERATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_USERREMUNERATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `C_REMUNERATION_ID`, `VALIDFROM`, `VALIDTO`, `GROSSRAMT` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1388 | `silver_ADEMPIERE.C_USERREMUNERATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `C_REMUNERATION_ID`, `C_USERREMUNERATION_ID`, `GROSSRAMT`, `GROSSRCOST`, `ISACTIVE`, `OVERTIMEAMT`, `OVERTIMECOST`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (15 columns): not run 15 |
| CON-2232 | `silver_ADEMPIERE.C_USERREMUNERATION` has one row per `C_USERREMUNERATION_ID`. | unique: not run |
| CON-4604 | `ADEMPIERE__C_USERREMUNERATION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4605 | `ADEMPIERE__C_USERREMUNERATION`.`C_REMUNERATION_ID` references ADEMPIERE__C_REMUNERATION."C_REMUNERATION_ID". | relationships → ADEMPIERE__C_REMUNERATION."C_REMUNERATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_USERREMUNERATION_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_USERREMUNERATION` — [model page](../../target/silver/tables/adempiere__c_userremuneration.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_userremuneration-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

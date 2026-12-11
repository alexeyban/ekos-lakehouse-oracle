---
title: "TR-489 ADEMPIERE__C_RECURRINGGROUP"
order: 888
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b7980f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-489 ADEMPIERE__C_RECURRINGGROUP

|  |  |
|---|---|
| ID | TR-489 |
| Input | `bronze_idem_ADEMPIERE.C_RECURRINGGROUP` (from [ADEMPIERE.C_RECURRINGGROUP](../../source/tables/adempiere.c_recurringgroup.md)) |
| Output | `silver_ADEMPIERE.C_RECURRINGGROUP` — [model page](../../target/silver/tables/adempiere__c_recurringgroup.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RECURRINGGROUP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RECURRINGGROUP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RECURRINGGROUP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RECURRINGGROUP_ID`, `C_RECURRINGGROUP_UU`, `DESCRIPTION`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1341 | `silver_ADEMPIERE.C_RECURRINGGROUP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RECURRINGGROUP_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-2185 | `silver_ADEMPIERE.C_RECURRINGGROUP` has one row per `C_RECURRINGGROUP_ID`. | unique: not run |
| CON-4458 | `ADEMPIERE__C_RECURRINGGROUP`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4459 | `ADEMPIERE__C_RECURRINGGROUP`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4460 | `ADEMPIERE__C_RECURRINGGROUP`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4461 | `ADEMPIERE__C_RECURRINGGROUP`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RECURRINGGROUP_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RECURRINGGROUP` — [model page](../../target/silver/tables/adempiere__c_recurringgroup.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_recurringgroup-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

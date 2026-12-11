---
title: "TR-487 ADEMPIERE__C_PROJECT_ACCT"
order: 886
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.45637e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-487 ADEMPIERE__C_PROJECT_ACCT

|  |  |
|---|---|
| ID | TR-487 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECT_ACCT` (from [ADEMPIERE.C_PROJECT_ACCT](../../source/tables/adempiere.c_project_acct.md)) |
| Output | `silver_ADEMPIERE.C_PROJECT_ACCT` — [model page](../../target/silver/tables/adempiere__c_project_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECT_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_PROJECT_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PJ_ASSET_ACCT`, `PJ_WIP_ACCT`, `C_PROJECT_ACCT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1339 | `silver_ADEMPIERE.C_PROJECT_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_PROJECT_ID`, `ISACTIVE`, `PJ_ASSET_ACCT`, `PJ_WIP_ACCT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2183 | `silver_ADEMPIERE.C_PROJECT_ACCT` has one row per `C_PROJECT_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_PROJECT_ID, C_ACCTSCHEMA_ID): not run |
| CON-4448 | `ADEMPIERE__C_PROJECT_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4449 | `ADEMPIERE__C_PROJECT_ACCT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4450 | `ADEMPIERE__C_PROJECT_ACCT`.`PJ_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4451 | `ADEMPIERE__C_PROJECT_ACCT`.`PJ_WIP_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_PROJECT_ACCT` — [model page](../../target/silver/tables/adempiere__c_project_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_project_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

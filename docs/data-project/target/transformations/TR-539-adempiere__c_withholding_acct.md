---
title: "TR-539 ADEMPIERE__C_WITHHOLDING_ACCT"
order: 938
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.03f27c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-539 ADEMPIERE__C_WITHHOLDING_ACCT

|  |  |
|---|---|
| ID | TR-539 |
| Input | `bronze_idem_ADEMPIERE.C_WITHHOLDING_ACCT` (from [ADEMPIERE.C_WITHHOLDING_ACCT](../../source/tables/adempiere.c_withholding_acct.md)) |
| Output | `silver_ADEMPIERE.C_WITHHOLDING_ACCT` — [model page](../../target/silver/tables/adempiere__c_withholding_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_WITHHOLDING_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_WITHHOLDING_ID`, `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_WITHHOLDING_ID`, `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_WITHHOLDING_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `WITHHOLDING_ACCT`, `C_WITHHOLDING_ACCT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1391 | `silver_ADEMPIERE.C_WITHHOLDING_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_WITHHOLDING_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY`, `WITHHOLDING_ACCT` never NULL. | not_null (10 columns): not run 10 |
| CON-2235 | `silver_ADEMPIERE.C_WITHHOLDING_ACCT` has one row per `C_WITHHOLDING_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_WITHHOLDING_ID, C_ACCTSCHEMA_ID): not run |
| CON-4624 | `ADEMPIERE__C_WITHHOLDING_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4625 | `ADEMPIERE__C_WITHHOLDING_ACCT`.`C_WITHHOLDING_ID` references ADEMPIERE__C_WITHHOLDING."C_WITHHOLDING_ID". | relationships → ADEMPIERE__C_WITHHOLDING."C_WITHHOLDING_ID": not run |
| CON-4626 | `ADEMPIERE__C_WITHHOLDING_ACCT`.`WITHHOLDING_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_WITHHOLDING_ID, C_ACCTSCHEMA_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_WITHHOLDING_ACCT` — [model page](../../target/silver/tables/adempiere__c_withholding_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_withholding_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-412 ADEMPIERE__C_CURRENCY_ACCT"
order: 811
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.4c1159
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-412 ADEMPIERE__C_CURRENCY_ACCT

|  |  |
|---|---|
| ID | TR-412 |
| Input | `bronze_idem_ADEMPIERE.C_CURRENCY_ACCT` (from [ADEMPIERE.C_CURRENCY_ACCT](../../source/tables/adempiere.c_currency_acct.md)) |
| Output | `silver_ADEMPIERE.C_CURRENCY_ACCT` — [model page](../../target/silver/tables/adempiere__c_currency_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CURRENCY_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `UNREALIZEDGAIN_ACCT`, `UNREALIZEDLOSS_ACCT`, `REALIZEDGAIN_ACCT`, `REALIZEDLOSS_ACCT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1264 | `silver_ADEMPIERE.C_CURRENCY_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2108 | `silver_ADEMPIERE.C_CURRENCY_ACCT` has one row per `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`. | unique combination (C_ACCTSCHEMA_ID, C_CURRENCY_ID): not run |
| CON-4061 | `ADEMPIERE__C_CURRENCY_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4062 | `ADEMPIERE__C_CURRENCY_ACCT`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4063 | `ADEMPIERE__C_CURRENCY_ACCT`.`REALIZEDGAIN_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4064 | `ADEMPIERE__C_CURRENCY_ACCT`.`REALIZEDLOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4065 | `ADEMPIERE__C_CURRENCY_ACCT`.`UNREALIZEDGAIN_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4066 | `ADEMPIERE__C_CURRENCY_ACCT`.`UNREALIZEDLOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ACCTSCHEMA_ID, C_CURRENCY_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CURRENCY_ACCT` — [model page](../../target/silver/tables/adempiere__c_currency_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_currency_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

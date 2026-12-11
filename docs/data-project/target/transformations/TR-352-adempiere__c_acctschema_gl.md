---
title: "TR-352 ADEMPIERE__C_ACCTSCHEMA_GL"
order: 751
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.602ffa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-352 ADEMPIERE__C_ACCTSCHEMA_GL

|  |  |
|---|---|
| ID | TR-352 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_GL` (from [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md)) |
| Output | `silver_ADEMPIERE.C_ACCTSCHEMA_GL` — [model page](../../target/silver/tables/adempiere__c_acctschema_gl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_GL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `USESUSPENSEBALANCING` = computed as `CASE "USESUSPENSEBALANCING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `USESUSPENSEERROR` = computed as `CASE "USESUSPENSEERROR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `USECURRENCYBALANCING` = computed as `CASE "USECURRENCYBALANCING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SUSPENSEBALANCING_ACCT`, `SUSPENSEERROR_ACCT`, `CURRENCYBALANCING_ACCT`, `RETAINEDEARNING_ACCT`, `INCOMESUMMARY_ACCT` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1204 | `silver_ADEMPIERE.C_ACCTSCHEMA_GL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMITMENTOFFSETSALES_ACCT`, `COMMITMENTOFFSET_ACCT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `INTERCOMPANYDUEFROM_ACCT`, `INTERCOMPANYDUETO_ACCT`, `ISACTIVE`, `PPVOFFSET_ACCT`, `UPDATED`, `UPDATEDBY`, `USECURRENCYBALANCING`, `USESUSPENSEBALANCING`, `USESUSPENSEERROR` never NULL. | not_null (16 columns): not run 16 |
| CON-2048 | `silver_ADEMPIERE.C_ACCTSCHEMA_GL` has one row per `C_ACCTSCHEMA_ID`. | unique: not run |
| CON-3784 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`COMMITMENTOFFSETSALES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3785 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`COMMITMENTOFFSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3786 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`CURRENCYBALANCING_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3787 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3788 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`INCOMESUMMARY_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3789 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`INTERCOMPANYDUEFROM_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3790 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`INTERCOMPANYDUETO_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3791 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`PPVOFFSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3792 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`RETAINEDEARNING_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3793 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`SUSPENSEBALANCING_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3794 | `ADEMPIERE__C_ACCTSCHEMA_GL`.`SUSPENSEERROR_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ACCTSCHEMA_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ACCTSCHEMA_GL` — [model page](../../target/silver/tables/adempiere__c_acctschema_gl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_acctschema_gl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-728 ADEMPIERE__M_WAREHOUSE_ACCT"
order: 1127
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ed603d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-728 ADEMPIERE__M_WAREHOUSE_ACCT

|  |  |
|---|---|
| ID | TR-728 |
| Input | `bronze_idem_ADEMPIERE.M_WAREHOUSE_ACCT` (from [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/tables/adempiere.m_warehouse_acct.md)) |
| Output | `silver_ADEMPIERE.M_WAREHOUSE_ACCT` — [model page](../../target/silver/tables/adempiere__m_warehouse_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_WAREHOUSE_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_WAREHOUSE_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `W_INVENTORY_ACCT`, `W_INVACTUALADJUST_ACCT`, `W_DIFFERENCES_ACCT`, `W_REVALUATION_ACCT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1578 | `silver_ADEMPIERE.M_WAREHOUSE_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_WAREHOUSE_ID`, `UPDATED`, `UPDATEDBY`, `W_DIFFERENCES_ACCT` never NULL. | not_null (10 columns): not run 10 |
| CON-2421 | `silver_ADEMPIERE.M_WAREHOUSE_ACCT` has one row per `M_WAREHOUSE_ID`, `C_ACCTSCHEMA_ID`. | unique combination (M_WAREHOUSE_ID, C_ACCTSCHEMA_ID): not run |
| CON-5463 | `ADEMPIERE__M_WAREHOUSE_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-5464 | `ADEMPIERE__M_WAREHOUSE_ACCT`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5465 | `ADEMPIERE__M_WAREHOUSE_ACCT`.`W_DIFFERENCES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-5466 | `ADEMPIERE__M_WAREHOUSE_ACCT`.`W_INVACTUALADJUST_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-5467 | `ADEMPIERE__M_WAREHOUSE_ACCT`.`W_INVENTORY_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-5468 | `ADEMPIERE__M_WAREHOUSE_ACCT`.`W_REVALUATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_WAREHOUSE_ACCT` — [model page](../../target/silver/tables/adempiere__m_warehouse_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_warehouse_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

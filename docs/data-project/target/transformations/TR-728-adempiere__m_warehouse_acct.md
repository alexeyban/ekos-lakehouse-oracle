---
title: "TR-728 ADEMPIERE__M_WAREHOUSE_ACCT"
order: 1127
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6b541a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-728 ADEMPIERE__M_WAREHOUSE_ACCT

How `silver_ADEMPIERE.M_WAREHOUSE_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-728 |
| Input | `bronze_idem_ADEMPIERE.M_WAREHOUSE_ACCT` (from [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/data-model/m/m_warehouse_acct.md)) |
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
| CON-2119 | `silver_ADEMPIERE.M_WAREHOUSE_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_WAREHOUSE_ID`, `UPDATED`, `UPDATEDBY`, `W_DIFFERENCES_ACCT` never NULL. | not_null (10 columns): not run 10 |
| CON-2962 | `silver_ADEMPIERE.M_WAREHOUSE_ACCT` has one row per `M_WAREHOUSE_ID`, `C_ACCTSCHEMA_ID`. | unique combination (M_WAREHOUSE_ID, C_ACCTSCHEMA_ID): not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__M_WAREHOUSE_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `M_WAREHOUSE_ID`, `W_DIFFERENCES_ACCT`, `W_INVACTUALADJUST_ACCT`, `W_INVENTORY_ACCT`, `W_REVALUATION_ACCT` (CON-6004 to CON-6009; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_WAREHOUSE_ACCT` — [model page](../../target/silver/tables/adempiere__m_warehouse_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_warehouse_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

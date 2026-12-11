---
title: "TR-553 ADEMPIERE__FACT_RECONCILIATION"
order: 952
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.18fdf6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-553 ADEMPIERE__FACT_RECONCILIATION

|  |  |
|---|---|
| ID | TR-553 |
| Input | `bronze_idem_ADEMPIERE.FACT_RECONCILIATION` (from [ADEMPIERE.FACT_RECONCILIATION](../../source/tables/adempiere.fact_reconciliation.md)) |
| Output | `silver_ADEMPIERE.FACT_RECONCILIATION` — [model page](../../target/silver/tables/adempiere__fact_reconciliation.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.FACT_RECONCILIATION`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `UPDATEDBY`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `MATCHCODE`, `UPDATED`, `FACT_ACCT_ID`, `FACT_RECONCILIATION_ID`, `FACT_RECONCILIATION_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1404 | `silver_ADEMPIERE.FACT_RECONCILIATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `FACT_ACCT_ID`, `FACT_RECONCILIATION_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2247 | `silver_ADEMPIERE.FACT_RECONCILIATION` has one row per `FACT_RECONCILIATION_ID`. | unique: not run |
| CON-4719 | `ADEMPIERE__FACT_RECONCILIATION`.`FACT_ACCT_ID` references ADEMPIERE__FACT_ACCT."FACT_ACCT_ID". | relationships → ADEMPIERE__FACT_ACCT."FACT_ACCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.FACT_RECONCILIATION` — [model page](../../target/silver/tables/adempiere__fact_reconciliation.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__fact_reconciliation-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

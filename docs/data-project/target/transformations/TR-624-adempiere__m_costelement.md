---
title: "TR-624 ADEMPIERE__M_COSTELEMENT"
order: 1023
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b61a9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-624 ADEMPIERE__M_COSTELEMENT

|  |  |
|---|---|
| ID | TR-624 |
| Input | `bronze_idem_ADEMPIERE.M_COSTELEMENT` (from [ADEMPIERE.M_COSTELEMENT](../../source/tables/adempiere.m_costelement.md)) |
| Output | `silver_ADEMPIERE.M_COSTELEMENT` — [model page](../../target/silver/tables/adempiere__m_costelement.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COSTELEMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCALCULATED` = computed as `CASE "ISCALCULATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_COSTELEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `COSTELEMENTTYPE`, `COSTINGMETHOD`, `M_COSTELEMENT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-381 | `ADEMPIERE__M_COSTELEMENT`.`COSTELEMENTTYPE`: accepted_values ['B', 'M', 'O', 'R', 'X'] (from application code). | accepted_values ['B', 'M', 'O', 'R', 'X']: not run |
| BR-382 | `ADEMPIERE__M_COSTELEMENT`.`COSTINGMETHOD`: accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x'] (from application code). | accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']: not run |
| CON-1474 | `silver_ADEMPIERE.M_COSTELEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COSTELEMENTTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCALCULATED`, `M_COSTELEMENT_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2317 | `silver_ADEMPIERE.M_COSTELEMENT` has one row per `M_COSTELEMENT_ID`. | unique: not run |

## Error handling

- No row is dropped by a filter.
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_COSTELEMENT` — [model page](../../target/silver/tables/adempiere__m_costelement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_costelement-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

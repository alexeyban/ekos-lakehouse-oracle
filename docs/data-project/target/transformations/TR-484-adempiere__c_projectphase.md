---
title: "TR-484 ADEMPIERE__C_PROJECTPHASE"
order: 883
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.589e8c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-484 ADEMPIERE__C_PROJECTPHASE

|  |  |
|---|---|
| ID | TR-484 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTPHASE` (from [ADEMPIERE.C_PROJECTPHASE](../../source/tables/adempiere.c_projectphase.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTPHASE` — [model page](../../target/silver/tables/adempiere__c_projectphase.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTPHASE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCOMPLETE` = computed as `CASE "ISCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISCOMMITCEILING` = computed as `CASE "ISCOMMITCEILING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_PROJECT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `STARTDATE`, `ENDDATE`, `M_PRODUCT_ID`, `PRICEACTUAL` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-330 | `ADEMPIERE__C_PROJECTPHASE`.`PROJINVOICERULE`: accepted_values ['-', 'C', 'P', 'T', 'c'] (from application code). | accepted_values ['-', 'C', 'P', 'T', 'c']: not run |
| CON-1336 | `silver_ADEMPIERE.C_PROJECTPHASE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMITTEDAMT`, `CREATED`, `CREATEDBY`, `C_PROJECTPHASE_ID`, `C_PROJECT_ID`, `ISACTIVE`, `ISCOMMITCEILING`, `ISCOMPLETE`, `NAME`, `PLANNEDAMT`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2180 | `silver_ADEMPIERE.C_PROJECTPHASE` has one row per `C_PROJECTPHASE_ID`. | unique: not run |
| CON-4441 | `ADEMPIERE__C_PROJECTPHASE`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4442 | `ADEMPIERE__C_PROJECTPHASE`.`C_PHASE_ID` references ADEMPIERE__C_PHASE."C_PHASE_ID". | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID": not run |
| CON-4443 | `ADEMPIERE__C_PROJECTPHASE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4444 | `ADEMPIERE__C_PROJECTPHASE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECTPHASE` — [model page](../../target/silver/tables/adempiere__c_projectphase.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_projectphase-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

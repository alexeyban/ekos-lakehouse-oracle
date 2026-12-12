---
title: "TR-484 ADEMPIERE__C_PROJECTPHASE"
order: 883
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.5ec794
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-484 ADEMPIERE__C_PROJECTPHASE

How `silver_ADEMPIERE.C_PROJECTPHASE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-484 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTPHASE` (from [ADEMPIERE.C_PROJECTPHASE](../../source/data-model/c/c_projectphase.md)) |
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
| CON-1877 | `silver_ADEMPIERE.C_PROJECTPHASE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMITTEDAMT`, `CREATED`, `CREATEDBY`, `C_PROJECTPHASE_ID`, `C_PROJECT_ID`, `ISACTIVE`, `ISCOMMITCEILING`, `ISCOMPLETE`, `NAME`, `PLANNEDAMT`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2721 | `silver_ADEMPIERE.C_PROJECTPHASE` has one row per `C_PROJECTPHASE_ID`. | unique: not run |
| CON-330 | `ADEMPIERE__C_PROJECTPHASE`.`PROJINVOICERULE`: accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed (from application code). | accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed: not run |
| CON-4982 | `ADEMPIERE__C_PROJECTPHASE`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4983 | `ADEMPIERE__C_PROJECTPHASE`.`C_PHASE_ID` references ADEMPIERE__C_PHASE."C_PHASE_ID". | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID": not run |
| CON-4984 | `ADEMPIERE__C_PROJECTPHASE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4985 | `ADEMPIERE__C_PROJECTPHASE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECTPHASE` — [model page](../../target/silver/tables/adempiere__c_projectphase.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_projectphase-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

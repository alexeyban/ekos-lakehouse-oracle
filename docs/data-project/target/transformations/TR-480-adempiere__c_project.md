---
title: "TR-480 ADEMPIERE__C_PROJECT"
order: 879
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.04b553
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-480 ADEMPIERE__C_PROJECT

|  |  |
|---|---|
| ID | TR-480 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECT` (from [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md)) |
| Output | `silver_ADEMPIERE.C_PROJECT` — [model page](../../target/silver/tables/adempiere__c_project.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISCOMMITMENT` = computed as `CASE "ISCOMMITMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `GENERATETO` = computed as `CASE "GENERATETO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISCOMMITCEILING` = computed as `CASE "ISCOMMITCEILING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_PROJECT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `NOTE`, `AD_USER_ID` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-325 | `ADEMPIERE__C_PROJECT`.`PROJECTCATEGORY`: accepted_values ['A', 'N', 'S', 'W'] (from application code). | accepted_values ['A', 'N', 'S', 'W']: not run |
| BR-326 | `ADEMPIERE__C_PROJECT`.`PROJECTLINELEVEL`: accepted_values ['A', 'P', 'T'] (from application code). | accepted_values ['A', 'P', 'T']: not run |
| BR-327 | `ADEMPIERE__C_PROJECT`.`PROJINVOICERULE`: accepted_values ['-', 'C', 'P', 'T', 'c'] (from application code). | accepted_values ['-', 'C', 'P', 'T', 'c']: not run |
| CON-1332 | `silver_ADEMPIERE.C_PROJECT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMITTEDAMT`, `COMMITTEDQTY`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_PROJECT_ID`, `INVOICEDAMT`, `INVOICEDQTY`, `ISACTIVE`, `ISCOMMITCEILING`, `ISCOMMITMENT`, `ISSUMMARY`, `NAME`, `PLANNEDAMT`, `PLANNEDMARGINAMT`, `PLANNEDQTY`, `PROCESSED`, `PROJECTBALANCEAMT`, `PROJECTLINELEVEL`, `PROJINVOICERULE`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (25 columns): not run 25 |
| CON-2176 | `silver_ADEMPIERE.C_PROJECT` has one row per `C_PROJECT_ID`. | unique: not run |
| CON-4407 | `ADEMPIERE__C_PROJECT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4408 | `ADEMPIERE__C_PROJECT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4409 | `ADEMPIERE__C_PROJECT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4410 | `ADEMPIERE__C_PROJECT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4411 | `ADEMPIERE__C_PROJECT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4412 | `ADEMPIERE__C_PROJECT`.`C_BPARTNERSR_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4413 | `ADEMPIERE__C_PROJECT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4414 | `ADEMPIERE__C_PROJECT`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4415 | `ADEMPIERE__C_PROJECT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4416 | `ADEMPIERE__C_PROJECT`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4417 | `ADEMPIERE__C_PROJECT`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |
| CON-4418 | `ADEMPIERE__C_PROJECT`.`C_PHASE_ID` references ADEMPIERE__C_PHASE."C_PHASE_ID". | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID": not run |
| CON-4419 | `ADEMPIERE__C_PROJECT`.`C_PROJECTTYPE_ID` references ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID". | relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID": not run |
| CON-4420 | `ADEMPIERE__C_PROJECT`.`M_PRICELIST_VERSION_ID` references ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID". | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID": not run |
| CON-4421 | `ADEMPIERE__C_PROJECT`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-4422 | `ADEMPIERE__C_PROJECT`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECT` — [model page](../../target/silver/tables/adempiere__c_project.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_project-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-552 ADEMPIERE__FACT_ACCT_SUMMARY"
order: 951
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d9861b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-552 ADEMPIERE__FACT_ACCT_SUMMARY

|  |  |
|---|---|
| ID | TR-552 |
| Input | `bronze_idem_ADEMPIERE.FACT_ACCT_SUMMARY` (from [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/tables/adempiere.fact_acct_summary.md)) |
| Output | `silver_ADEMPIERE.FACT_ACCT_SUMMARY` — [model page](../../target/silver/tables/adempiere__fact_acct_summary.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.FACT_ACCT_SUMMARY`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `POSTINGTYPE` = computed as `CASE "POSTINGTYPE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_CLIENT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `ACCOUNT_ID`, `AMTACCTCR`, `AMTACCTDR`, `C_ACCTSCHEMA_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_LOCFROM_ID`, `C_LOCTO_ID` and 20 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1403 | `silver_ADEMPIERE.FACT_ACCT_SUMMARY`: `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AMTACCTCR`, `AMTACCTDR`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_PERIOD_ID`, `ISACTIVE`, `PA_REPORTCUBE_ID`, `POSTINGTYPE`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-4700 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4701 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4702 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4703 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4704 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4705 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4706 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_LOCFROM_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4707 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_LOCTO_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4708 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-4709 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-4710 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-4711 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4712 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-4713 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`C_SUBACCT_ID` references ADEMPIERE__C_SUBACCT."C_SUBACCT_ID". | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID": not run |
| CON-4714 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`GL_BUDGET_ID` references ADEMPIERE__GL_BUDGET."GL_BUDGET_ID". | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID": not run |
| CON-4715 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4716 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`PA_REPORTCUBE_ID` references ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID". | relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID": not run |
| CON-4717 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4718 | `ADEMPIERE__FACT_ACCT_SUMMARY`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.FACT_ACCT_SUMMARY` — [model page](../../target/silver/tables/adempiere__fact_acct_summary.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__fact_acct_summary-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

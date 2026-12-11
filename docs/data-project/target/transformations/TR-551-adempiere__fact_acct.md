---
title: "TR-551 ADEMPIERE__FACT_ACCT"
order: 950
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.acee59
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-551 ADEMPIERE__FACT_ACCT

|  |  |
|---|---|
| ID | TR-551 |
| Input | `bronze_idem_ADEMPIERE.FACT_ACCT` (from [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md)) |
| Output | `silver_ADEMPIERE.FACT_ACCT` — [model page](../../target/silver/tables/adempiere__fact_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.FACT_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `FACT_ACCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_ACCTSCHEMA_ID`, `ACCOUNT_ID`, `DATETRX`, `DATEACCT`, `C_PERIOD_ID` and 34 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-350 | `ADEMPIERE__FACT_ACCT`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1402 | `silver_ADEMPIERE.FACT_ACCT`: `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AMTACCTCR`, `AMTACCTDR`, `AMTSOURCECR`, `AMTSOURCEDR`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `DATEACCT`, `DATETRX`, `FACT_ACCT_ID`, `ISACTIVE`, `POSTINGTYPE`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2246 | `silver_ADEMPIERE.FACT_ACCT` has one row per `FACT_ACCT_ID`. | unique: not run |
| CON-4673 | `ADEMPIERE__FACT_ACCT`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4674 | `ADEMPIERE__FACT_ACCT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4675 | `ADEMPIERE__FACT_ACCT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4676 | `ADEMPIERE__FACT_ACCT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4677 | `ADEMPIERE__FACT_ACCT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-4678 | `ADEMPIERE__FACT_ACCT`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-4679 | `ADEMPIERE__FACT_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4680 | `ADEMPIERE__FACT_ACCT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4681 | `ADEMPIERE__FACT_ACCT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4682 | `ADEMPIERE__FACT_ACCT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4683 | `ADEMPIERE__FACT_ACCT`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4684 | `ADEMPIERE__FACT_ACCT`.`C_LOCFROM_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4685 | `ADEMPIERE__FACT_ACCT`.`C_LOCTO_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4686 | `ADEMPIERE__FACT_ACCT`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-4687 | `ADEMPIERE__FACT_ACCT`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-4688 | `ADEMPIERE__FACT_ACCT`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-4689 | `ADEMPIERE__FACT_ACCT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4690 | `ADEMPIERE__FACT_ACCT`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-4691 | `ADEMPIERE__FACT_ACCT`.`C_SUBACCT_ID` references ADEMPIERE__C_SUBACCT."C_SUBACCT_ID". | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID": not run |
| CON-4692 | `ADEMPIERE__FACT_ACCT`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-4693 | `ADEMPIERE__FACT_ACCT`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-4694 | `ADEMPIERE__FACT_ACCT`.`GL_BUDGET_ID` references ADEMPIERE__GL_BUDGET."GL_BUDGET_ID". | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID": not run |
| CON-4695 | `ADEMPIERE__FACT_ACCT`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |
| CON-4696 | `ADEMPIERE__FACT_ACCT`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-4697 | `ADEMPIERE__FACT_ACCT`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4698 | `ADEMPIERE__FACT_ACCT`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4699 | `ADEMPIERE__FACT_ACCT`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 48 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.FACT_ACCT` — [model page](../../target/silver/tables/adempiere__fact_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__fact_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

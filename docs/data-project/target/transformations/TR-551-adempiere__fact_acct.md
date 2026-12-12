---
title: "TR-551 ADEMPIERE__FACT_ACCT"
order: 950
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e93f2a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-551 ADEMPIERE__FACT_ACCT

How `silver_ADEMPIERE.FACT_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-551 |
| Input | `bronze_idem_ADEMPIERE.FACT_ACCT` (from [ADEMPIERE.FACT_ACCT](../../source/data-model/fact/fact_acct.md)) |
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
| CON-1943 | `silver_ADEMPIERE.FACT_ACCT`: `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AMTACCTCR`, `AMTACCTDR`, `AMTSOURCECR`, `AMTSOURCEDR`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `DATEACCT`, `DATETRX`, `FACT_ACCT_ID`, `ISACTIVE`, `POSTINGTYPE`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2787 | `silver_ADEMPIERE.FACT_ACCT` has one row per `FACT_ACCT_ID`. | unique: not run |
| CON-350 | `ADEMPIERE__FACT_ACCT`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |

- **27 foreign key rules** of one kind, like `ADEMPIERE__FACT_ACCT`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" on `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `A_ASSET_ID`, `C_ACCTSCHEMA_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_CURRENCY_ID`, `C_LOCFROM_ID`, `C_LOCTO_ID`, `C_PERIOD_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `C_SUBACCT_ID`, `C_TAX_ID`, `C_UOM_ID`, `GL_BUDGET_ID`, `GL_CATEGORY_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `USER1_ID`, `USER2_ID` (CON-5214 to CON-5240; tests: not run 27).

## Error handling

- No row is dropped by a filter.
- 48 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.FACT_ACCT` — [model page](../../target/silver/tables/adempiere__fact_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__fact_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-552 ADEMPIERE__FACT_ACCT_SUMMARY"
order: 951
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.24dce5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-552 ADEMPIERE__FACT_ACCT_SUMMARY

How `silver_ADEMPIERE.FACT_ACCT_SUMMARY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-552 |
| Input | `bronze_idem_ADEMPIERE.FACT_ACCT_SUMMARY` (from [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md)) |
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
| CON-1944 | `silver_ADEMPIERE.FACT_ACCT_SUMMARY`: `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AMTACCTCR`, `AMTACCTDR`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_PERIOD_ID`, `ISACTIVE`, `PA_REPORTCUBE_ID`, `POSTINGTYPE`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |

- **19 foreign key rules** of one kind, like `ADEMPIERE__FACT_ACCT_SUMMARY`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" on `ACCOUNT_ID`, `AD_ORGTRX_ID`, `C_ACCTSCHEMA_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_LOCFROM_ID`, `C_LOCTO_ID`, `C_PERIOD_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `C_SUBACCT_ID`, `GL_BUDGET_ID`, `M_PRODUCT_ID`, `PA_REPORTCUBE_ID`, `USER1_ID`, `USER2_ID` (CON-5241 to CON-5259; tests: not run 19).

## Error handling

- No row is dropped by a filter.
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.FACT_ACCT_SUMMARY` — [model page](../../target/silver/tables/adempiere__fact_acct_summary.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__fact_acct_summary-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

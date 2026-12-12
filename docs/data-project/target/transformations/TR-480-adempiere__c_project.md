---
title: "TR-480 ADEMPIERE__C_PROJECT"
order: 879
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f08f5b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-480 ADEMPIERE__C_PROJECT

How `silver_ADEMPIERE.C_PROJECT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-480 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECT` (from [ADEMPIERE.C_PROJECT](../../source/data-model/c/c_project.md)) |
| Output | `silver_ADEMPIERE.C_PROJECT` — [model page](../../target/silver/tables/adempiere__c_project.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSUMMARY`, `ISCOMMITMENT`, `GENERATETO`, `PROCESSED`, `ISCOMMITCEILING`, `PROCESSING`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_PROJECT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `NOTE`, `AD_USER_ID` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1873 | `silver_ADEMPIERE.C_PROJECT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMITTEDAMT`, `COMMITTEDQTY`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_PROJECT_ID`, `INVOICEDAMT`, `INVOICEDQTY`, `ISACTIVE`, `ISCOMMITCEILING`, `ISCOMMITMENT`, `ISSUMMARY`, `NAME`, `PLANNEDAMT`, `PLANNEDMARGINAMT`, `PLANNEDQTY`, `PROCESSED`, `PROJECTBALANCEAMT`, `PROJECTLINELEVEL`, `PROJINVOICERULE`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (25 columns): not run 25 |
| CON-2717 | `silver_ADEMPIERE.C_PROJECT` has one row per `C_PROJECT_ID`. | unique: not run |
| CON-325 | `ADEMPIERE__C_PROJECT`.`PROJECTCATEGORY`: accepted values `A` Asset Project, `N` General, `S` Service (Charge) Project, `W` Work Order (Job) (from application code). | accepted values `A` Asset Project, `N` General, `S` Service (Charge) Project, `W` Work Order (Job): not run |
| CON-326 | `ADEMPIERE__C_PROJECT`.`PROJECTLINELEVEL`: accepted values `A` Phase, `P` Project, `T` Task (from application code). | accepted values `A` Phase, `P` Project, `T` Task: not run |
| CON-327 | `ADEMPIERE__C_PROJECT`.`PROJINVOICERULE`: accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed (from application code). | accepted values `-` None, `C` Committed Amount, `P` Product  Quantity, `T` Time&amp;Material, `c` Time&amp;Material max Committed: not run |

- **16 foreign key rules** of one kind, like `ADEMPIERE__C_PROJECT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNERSR_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CURRENCY_ID`, `C_PAYMENTTERM_ID`, `C_PHASE_ID`, `C_PROJECTTYPE_ID`, `M_PRICELIST_VERSION_ID`, `M_WAREHOUSE_ID`, `SALESREP_ID` (CON-4948 to CON-4963; tests: not run 16).

## Error handling

- No row is dropped by a filter.
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECT` — [model page](../../target/silver/tables/adempiere__c_project.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_project-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

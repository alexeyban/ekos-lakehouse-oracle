---
title: "TR-537 ADEMPIERE__C_VALIDCOMBINATION"
order: 936
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ed0a32
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-537 ADEMPIERE__C_VALIDCOMBINATION

How `silver_ADEMPIERE.C_VALIDCOMBINATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-537 |
| Input | `bronze_idem_ADEMPIERE.C_VALIDCOMBINATION` (from [ADEMPIERE.C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md)) |
| Output | `silver_ADEMPIERE.C_VALIDCOMBINATION` — [model page](../../target/silver/tables/adempiere__c_validcombination.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_VALIDCOMBINATION`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISFULLYQUALIFIED` = computed as `CASE "ISFULLYQUALIFIED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `C_VALIDCOMBINATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ALIAS`, `COMBINATION`, `DESCRIPTION`, `C_ACCTSCHEMA_ID`, `ACCOUNT_ID` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1930 | `silver_ADEMPIERE.C_VALIDCOMBINATION`: `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_VALIDCOMBINATION_ID`, `ISACTIVE`, `ISFULLYQUALIFIED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2774 | `silver_ADEMPIERE.C_VALIDCOMBINATION` has one row per `C_VALIDCOMBINATION_ID`. | unique: not run |

- **16 foreign key rules** of one kind, like `ADEMPIERE__C_VALIDCOMBINATION`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" on `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `C_ACCTSCHEMA_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_LOCFROM_ID`, `C_LOCTO_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `C_SUBACCT_ID`, `M_PRODUCT_ID`, `USER1_ID`, `USER2_ID` (CON-5147 to CON-5162; tests: not run 16).

## Error handling

- No row is dropped by a filter.
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_VALIDCOMBINATION` — [model page](../../target/silver/tables/adempiere__c_validcombination.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_validcombination-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

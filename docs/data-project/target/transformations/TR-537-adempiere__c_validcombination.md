---
title: "TR-537 ADEMPIERE__C_VALIDCOMBINATION"
order: 936
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.bbc7dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-537 ADEMPIERE__C_VALIDCOMBINATION

|  |  |
|---|---|
| ID | TR-537 |
| Input | `bronze_idem_ADEMPIERE.C_VALIDCOMBINATION` (from [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md)) |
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
| CON-1389 | `silver_ADEMPIERE.C_VALIDCOMBINATION`: `ACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_VALIDCOMBINATION_ID`, `ISACTIVE`, `ISFULLYQUALIFIED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2233 | `silver_ADEMPIERE.C_VALIDCOMBINATION` has one row per `C_VALIDCOMBINATION_ID`. | unique: not run |
| CON-4606 | `ADEMPIERE__C_VALIDCOMBINATION`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4607 | `ADEMPIERE__C_VALIDCOMBINATION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4608 | `ADEMPIERE__C_VALIDCOMBINATION`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4609 | `ADEMPIERE__C_VALIDCOMBINATION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4610 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4611 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4612 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4613 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4614 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_LOCFROM_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4615 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_LOCTO_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-4616 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4617 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-4618 | `ADEMPIERE__C_VALIDCOMBINATION`.`C_SUBACCT_ID` references ADEMPIERE__C_SUBACCT."C_SUBACCT_ID". | relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID": not run |
| CON-4619 | `ADEMPIERE__C_VALIDCOMBINATION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4620 | `ADEMPIERE__C_VALIDCOMBINATION`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4621 | `ADEMPIERE__C_VALIDCOMBINATION`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_VALIDCOMBINATION` — [model page](../../target/silver/tables/adempiere__c_validcombination.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_validcombination-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

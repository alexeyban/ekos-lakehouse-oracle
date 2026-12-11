---
title: "TR-351 ADEMPIERE__C_ACCTSCHEMA_ELEMENT"
order: 750
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d9102f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-351 ADEMPIERE__C_ACCTSCHEMA_ELEMENT

|  |  |
|---|---|
| ID | TR-351 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` (from [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/tables/adempiere.c_acctschema_element.md)) |
| Output | `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` — [model page](../../target/silver/tables/adempiere__c_acctschema_element.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_ELEMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISMANDATORY` = computed as `CASE "ISMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISBALANCED` = computed as `CASE "ISBALANCED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_ACCTSCHEMA_ELEMENT_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `AD_ORG_ID`, `UPDATEDBY`, `C_ACCTSCHEMA_ID`, `ELEMENTTYPE`, `NAME`, `SEQNO`, `C_ELEMENT_ID`, `AD_CLIENT_ID` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-235 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`ELEMENTTYPE`: accepted_values ['AC', 'AI', 'AS', 'AY', 'BP', 'CC', 'CH', 'DP', 'EP', 'F1', 'F2', 'F3', 'F4', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'WH', 'X1', 'X2'] (from application code). | accepted_values ['AC', 'AI', 'AS', 'AY', 'BP', 'CC', 'CH', 'DP', 'EP', 'F1', 'F2', 'F3', 'F4', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'WH', 'X1', 'X2']: not run |
| CON-1203 | `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ELEMENT_ID`, `C_ACCTSCHEMA_ID`, `ELEMENTTYPE`, `ISACTIVE`, `ISBALANCED`, `ISMANDATORY`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2047 | `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` has one row per `C_ACCTSCHEMA_ELEMENT_ID`. | unique: not run |
| CON-3770 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3771 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3772 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3773 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3774 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-3775 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3776 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-3777 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_ELEMENTVALUE_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-3778 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_ELEMENT_ID` references ADEMPIERE__C_ELEMENT."C_ELEMENT_ID". | relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID": not run |
| CON-3779 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-3780 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-3781 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-3782 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-3783 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |

## Error handling

- No row is dropped by a filter.
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` — [model page](../../target/silver/tables/adempiere__c_acctschema_element.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_acctschema_element-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

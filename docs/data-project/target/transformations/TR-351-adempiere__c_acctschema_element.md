---
title: "TR-351 ADEMPIERE__C_ACCTSCHEMA_ELEMENT"
order: 750
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d33736
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-351 ADEMPIERE__C_ACCTSCHEMA_ELEMENT

How `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-351 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` (from [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md)) |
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
| CON-1744 | `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ELEMENT_ID`, `C_ACCTSCHEMA_ID`, `ELEMENTTYPE`, `ISACTIVE`, `ISBALANCED`, `ISMANDATORY`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-235 | `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`ELEMENTTYPE`: accepted values `AC` Account, `AI` Attribute Set Instance, `AS` Asset, `AY` Activity, `BP` BPartner, `CC` Cost Center, `CH` Charge, `DP` Department, `EP` Employee, `F1` Custom Field 1, `F2` Custom Field 2, `F3` Custom Field 3, `F4` Custom Field 4, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `WH` Warehouse, `X1` User Column 1, `X2` User Column 2 (from application code). | accepted values `AC` Account, `AI` Attribute Set Instance, `AS` Asset, `AY` Activity, `BP` BPartner, `CC` Cost Center, `CH` Charge, `DP` Department, `EP` Employee, `F1` Custom Field 1, `F2` Custom Field 2, `F3` Custom Field 3, `F4` Custom Field 4, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `WH` Warehouse, `X1` User Column 1, `X2` User Column 2: not run |
| CON-2588 | `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` has one row per `C_ACCTSCHEMA_ELEMENT_ID`. | unique: not run |

- **14 foreign key rules** of one kind, like `ADEMPIERE__C_ACCTSCHEMA_ELEMENT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `C_ACCTSCHEMA_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_ELEMENTVALUE_ID`, `C_ELEMENT_ID`, `C_LOCATION_ID`, `C_PROJECT_ID`, `C_SALESREGION_ID`, `M_PRODUCT_ID`, `ORG_ID` (CON-4311 to CON-4324; tests: not run 14).

## Error handling

- No row is dropped by a filter.
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT` — [model page](../../target/silver/tables/adempiere__c_acctschema_element.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_acctschema_element-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

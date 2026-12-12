---
title: "TR-393 ADEMPIERE__C_CHARGE"
order: 792
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.36c9d6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-393 ADEMPIERE__C_CHARGE

How `silver_ADEMPIERE.C_CHARGE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-393 |
| Input | `bronze_idem_ADEMPIERE.C_CHARGE` (from [ADEMPIERE.C_CHARGE](../../source/data-model/c/c_charge.md)) |
| Output | `silver_ADEMPIERE.C_CHARGE` — [model page](../../target/silver/tables/adempiere__c_charge.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CHARGE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CHARGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CHARGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSAMETAX` = computed as `CASE "ISSAMETAX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSAMECURRENCY` = computed as `CASE "ISSAMECURRENCY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_CHARGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `CHARGEAMT`, `C_TAXCATEGORY_ID`, `C_BPARTNER_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1786 | `silver_ADEMPIERE.C_CHARGE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARGEAMT`, `CREATED`, `CREATEDBY`, `C_CHARGE_ID`, `ISACTIVE`, `ISSAMECURRENCY`, `ISSAMETAX`, `ISTAXINCLUDED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2630 | `silver_ADEMPIERE.C_CHARGE` has one row per `C_CHARGE_ID`. | unique: not run |
| CON-4540 | `ADEMPIERE__C_CHARGE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4541 | `ADEMPIERE__C_CHARGE`.`C_CHARGETYPE_ID` references ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID". | relationships → ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID": not run |
| CON-4542 | `ADEMPIERE__C_CHARGE`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CHARGE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CHARGE` — [model page](../../target/silver/tables/adempiere__c_charge.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_charge-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

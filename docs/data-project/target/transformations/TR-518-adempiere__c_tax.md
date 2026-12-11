---
title: "TR-518 ADEMPIERE__C_TAX"
order: 917
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a6d701
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-518 ADEMPIERE__C_TAX

|  |  |
|---|---|
| ID | TR-518 |
| Input | `bronze_idem_ADEMPIERE.C_TAX` (from [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md)) |
| Output | `silver_ADEMPIERE.C_TAX` — [model page](../../target/silver/tables/adempiere__c_tax.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAX`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAX_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAX_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDOCUMENTLEVEL` = computed as `CASE "ISDOCUMENTLEVEL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `REQUIRESTAXCERTIFICATE` = computed as `CASE "REQUIRESTAXCERTIFICATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISTAXEXEMPT` = computed as `CASE "ISTAXEXEMPT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISSALESTAX` = computed as `CASE "ISSALESTAX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `C_TAX_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `NAME`, `UPDATEDBY`, `DESCRIPTION`, `TAXINDICATOR`, `VALIDFROM`, `RATE` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-339 | `ADEMPIERE__C_TAX`.`SOPOTYPE`: accepted_values ['B', 'P', 'S'] (from application code). | accepted_values ['B', 'P', 'S']: not run |
| BR-340 | `ADEMPIERE__C_TAX`.`TAXPOSTINGINDICATOR`: accepted_values ['0', '1'] (from application code). | accepted_values ['0', '1']: not run |
| CON-1370 | `silver_ADEMPIERE.C_TAX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_TAX_ID`, `ISACTIVE`, `ISDEFAULT`, `ISDOCUMENTLEVEL`, `ISSALESTAX`, `ISSUMMARY`, `ISTAXEXEMPT`, `NAME`, `RATE`, `REQUIRESTAXCERTIFICATE`, `SOPOTYPE`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (19 columns): not run 19 |
| CON-2214 | `silver_ADEMPIERE.C_TAX` has one row per `C_TAX_ID`. | unique: not run |
| CON-4544 | `ADEMPIERE__C_TAX`.`AD_RULE_ID` references ADEMPIERE__AD_RULE."AD_RULE_ID". | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID": not run |
| CON-4545 | `ADEMPIERE__C_TAX`.`C_COUNTRYGROUPFROM_ID` references ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID". | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID": not run |
| CON-4546 | `ADEMPIERE__C_TAX`.`C_COUNTRYGROUPTO_ID` references ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID". | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID": not run |
| CON-4547 | `ADEMPIERE__C_TAX`.`C_COUNTRY_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |
| CON-4548 | `ADEMPIERE__C_TAX`.`C_REGION_ID` references ADEMPIERE__C_REGION."C_REGION_ID". | relationships → ADEMPIERE__C_REGION."C_REGION_ID": not run |
| CON-4549 | `ADEMPIERE__C_TAX`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |
| CON-4550 | `ADEMPIERE__C_TAX`.`C_TAXPROVIDER_ID` references ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID". | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID": not run |
| CON-4551 | `ADEMPIERE__C_TAX`.`PARENT_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-4552 | `ADEMPIERE__C_TAX`.`TO_COUNTRY_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |
| CON-4553 | `ADEMPIERE__C_TAX`.`TO_REGION_ID` references ADEMPIERE__C_REGION."C_REGION_ID". | relationships → ADEMPIERE__C_REGION."C_REGION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAX_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_TAX` — [model page](../../target/silver/tables/adempiere__c_tax.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_tax-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

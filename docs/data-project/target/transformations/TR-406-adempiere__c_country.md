---
title: "TR-406 ADEMPIERE__C_COUNTRY"
order: 805
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.bfc55f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-406 ADEMPIERE__C_COUNTRY

|  |  |
|---|---|
| ID | TR-406 |
| Input | `bronze_idem_ADEMPIERE.C_COUNTRY` (from [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md)) |
| Output | `silver_ADEMPIERE.C_COUNTRY` — [model page](../../target/silver/tables/adempiere__c_country.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COUNTRY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COUNTRY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COUNTRY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `HASREGION` = computed as `CASE "HASREGION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `HASPOSTAL_ADD` = computed as `CASE "HASPOSTAL_ADD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISADDRESSLINESREVERSE` = computed as `CASE "ISADDRESSLINESREVERSE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISADDRESSLINESLOCALREVERSE` = computed as `CASE "ISADDRESSLINESLOCALREVERSE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISPOSTCODELOOKUP` = computed as `CASE "ISPOSTCODELOOKUP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ALLOWCITIESOUTOFLIST` = computed as `CASE "ALLOWCITIESOUTOFLIST" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `C_COUNTRY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `COUNTRYCODE`, `REGIONNAME`, `EXPRESSIONPHONE` and 24 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1258 | `silver_ADEMPIERE.C_COUNTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COUNTRYCODE`, `CREATED`, `CREATEDBY`, `C_COUNTRY_ID`, `DISPLAYSEQUENCE`, `HASPOSTAL_ADD`, `HASREGION`, `ISACTIVE`, `ISADDRESSLINESLOCALREVERSE`, `ISADDRESSLINESREVERSE`, `ISPOSTCODELOOKUP`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2102 | `silver_ADEMPIERE.C_COUNTRY` has one row per `C_COUNTRY_ID`. | unique: not run |
| CON-4036 | `ADEMPIERE__C_COUNTRY`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4037 | `ADEMPIERE__C_COUNTRY`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-4038 | `ADEMPIERE__C_COUNTRY`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4039 | `ADEMPIERE__C_COUNTRY`.`C_COUNTRY_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |
| CON-4040 | `ADEMPIERE__C_COUNTRY`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COUNTRY_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_COUNTRY` — [model page](../../target/silver/tables/adempiere__c_country.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_country-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

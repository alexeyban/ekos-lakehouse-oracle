---
title: "TR-449 ADEMPIERE__C_LOCATION"
order: 848
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.17e8fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-449 ADEMPIERE__C_LOCATION

|  |  |
|---|---|
| ID | TR-449 |
| Input | `bronze_idem_ADEMPIERE.C_LOCATION` (from [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md)) |
| Output | `silver_ADEMPIERE.C_LOCATION` — [model page](../../target/silver/tables/adempiere__c_location.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_LOCATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_LOCATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_LOCATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_LOCATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ADDRESS1`, `ADDRESS2`, `CITY`, `POSTAL`, `POSTAL_ADD` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1301 | `silver_ADEMPIERE.C_LOCATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_COUNTRY_ID`, `C_LOCATION_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2145 | `silver_ADEMPIERE.C_LOCATION` has one row per `C_LOCATION_ID`. | unique: not run |
| CON-4222 | `ADEMPIERE__C_LOCATION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4223 | `ADEMPIERE__C_LOCATION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4224 | `ADEMPIERE__C_LOCATION`.`C_ADDRESSVALIDATION_ID` references ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID". | relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID": not run |
| CON-4225 | `ADEMPIERE__C_LOCATION`.`C_CITY_ID` references ADEMPIERE__C_CITY."C_CITY_ID". | relationships → ADEMPIERE__C_CITY."C_CITY_ID": not run |
| CON-4226 | `ADEMPIERE__C_LOCATION`.`C_COUNTRY_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |
| CON-4227 | `ADEMPIERE__C_LOCATION`.`C_REGION_ID` references ADEMPIERE__C_REGION."C_REGION_ID". | relationships → ADEMPIERE__C_REGION."C_REGION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_LOCATION_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_LOCATION` — [model page](../../target/silver/tables/adempiere__c_location.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_location-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

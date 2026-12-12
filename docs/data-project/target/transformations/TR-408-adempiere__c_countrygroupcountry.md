---
title: "TR-408 ADEMPIERE__C_COUNTRYGROUPCOUNTRY"
order: 807
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2a97a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-408 ADEMPIERE__C_COUNTRYGROUPCOUNTRY

How `silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-408 |
| Input | `bronze_idem_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` (from [ADEMPIERE.C_COUNTRYGROUPCOUNTRY](../../source/data-model/c/c_countrygroupcountry.md)) |
| Output | `silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` — [model page](../../target/silver/tables/adempiere__c_countrygroupcountry.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COUNTRYGROUPCOUNTRY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COUNTRYGROUPCOUNTRY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COUNTRYGROUPCOUNTRY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_COUNTRYGROUPCOUNTRY_ID`, `C_COUNTRYGROUPCOUNTRY_UU`, `C_COUNTRYGROUP_ID`, `C_COUNTRY_ID`, `CREATED`, `CREATEDBY`, `DATEFROM`, `DATETO`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1801 | `silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_COUNTRYGROUPCOUNTRY_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |
| CON-2645 | `silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` has one row per `C_COUNTRYGROUPCOUNTRY_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_COUNTRYGROUPCOUNTRY`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATEDBY`, `C_COUNTRYGROUP_ID`, `C_COUNTRY_ID`, `UPDATEDBY` (CON-4586 to CON-4591; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COUNTRYGROUPCOUNTRY_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` — [model page](../../target/silver/tables/adempiere__c_countrygroupcountry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_countrygroupcountry-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

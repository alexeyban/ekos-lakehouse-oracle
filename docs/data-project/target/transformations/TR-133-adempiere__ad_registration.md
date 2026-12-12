---
title: "TR-133 ADEMPIERE__AD_REGISTRATION"
order: 532
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7583bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-133 ADEMPIERE__AD_REGISTRATION

How `silver_ADEMPIERE.AD_REGISTRATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-133 |
| Input | `bronze_idem_ADEMPIERE.AD_REGISTRATION` (from [ADEMPIERE.AD_REGISTRATION](../../source/data-model/ad/ad_registration.md)) |
| Output | `silver_ADEMPIERE.AD_REGISTRATION` — [model page](../../target/silver/tables/adempiere__ad_registration.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REGISTRATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REGISTRATION_ID`, `AD_CLIENT_ID`, `AD_SYSTEM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REGISTRATION_ID`, `AD_CLIENT_ID`, `AD_SYSTEM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISREGISTERED`, `ISINPRODUCTION`, `ISALLOWPUBLISH`, `ISALLOWSTATISTICS`, `PROCESSING`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_REGISTRATION_ID`, `AD_CLIENT_ID`, `AD_SYSTEM_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `RECORD_ID`, `DESCRIPTION`, `C_LOCATION_ID`, `STARTPRODUCTIONDATE` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1527 | `silver_ADEMPIERE.AD_REGISTRATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REGISTRATION_ID`, `AD_SYSTEM_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISALLOWPUBLISH`, `ISALLOWSTATISTICS`, `ISINPRODUCTION`, `ISREGISTERED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2373 | `silver_ADEMPIERE.AD_REGISTRATION` has one row per `AD_REGISTRATION_ID`, `AD_CLIENT_ID`, `AD_SYSTEM_ID`. | unique combination (AD_REGISTRATION_ID, AD_CLIENT_ID, AD_SYSTEM_ID): not run |
| CON-3550 | `ADEMPIERE__AD_REGISTRATION`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3551 | `ADEMPIERE__AD_REGISTRATION`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REGISTRATION_ID, AD_CLIENT_ID, AD_SYSTEM_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_REGISTRATION` — [model page](../../target/silver/tables/adempiere__ad_registration.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_registration-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

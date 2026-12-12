---
title: "TR-011 ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL"
order: 410
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f6f86d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-011 ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL

How `silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-011 |
| Input | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` (from [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md)) |
| Output | `silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` — [model page](../../target/silver/tables/adempiere__ad_authorizationcredential.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_AUTHORIZATIONCREDENTIAL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_AUTHORIZATIONCREDENTIAL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_AUTHORIZATIONCREDENTIAL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HELP`, `AD_AUTHORIZATIONCREDENTIAL_UU`, `NAME`, `UPDATED`, `UPDATEDBY`, `AUTHORIZATIONCLIENTID`, `AUTHORIZATIONCLIENTSECRET` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-003 | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL`.`AD_AUTHORIZATIONSCOPELIST`: accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage (from application code). | accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage: not run |
| CON-1405 | `silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL`: `AD_AUTHORIZATIONCREDENTIAL_ID`, `AD_AUTHORIZATIONPROVIDER_ID`, `AD_AUTHORIZATIONSCOPELIST`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTHORIZATIONCLIENTID`, `AUTHORIZATIONCLIENTSECRET`, `AUTHORIZATIONREDIRECTURL`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2251 | `silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` has one row per `AD_AUTHORIZATIONCREDENTIAL_ID`. | unique: not run |
| CON-3107 | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL`.`AD_AUTHORIZATIONPROVIDER_ID` references ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID". | relationships → ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_AUTHORIZATIONCREDENTIAL_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` — [model page](../../target/silver/tables/adempiere__ad_authorizationcredential.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_authorizationcredential-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

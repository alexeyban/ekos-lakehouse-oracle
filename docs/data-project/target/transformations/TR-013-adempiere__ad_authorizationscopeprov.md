---
title: "TR-013 ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV"
order: 412
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cd6e23
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-013 ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV

How `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-013 |
| Input | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` (from [ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md)) |
| Output | `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` — [model page](../../target/silver/tables/adempiere__ad_authorizationscopeprov.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_AUTHORIZATIONSCOPEPROV_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_AUTHORIZATIONSCOPEPROV_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_AUTHORIZATIONSCOPEPROV_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `AD_AUTHORIZATIONSCOPEPROV_UU`, `UPDATED`, `UPDATEDBY`, `AD_AUTHORIZATIONPROVIDER_ID`, `AD_AUTHORIZATIONSCOPE`, `SCOPEURL`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-005 | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV`.`AD_AUTHORIZATIONSCOPE`: accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage (from application code). | accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage: not run |
| CON-1407 | `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV`: `AD_AUTHORIZATIONSCOPE`, `AD_AUTHORIZATIONSCOPEPROV_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `SCOPEURL`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2253 | `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` has one row per `AD_AUTHORIZATIONSCOPEPROV_ID`. | unique: not run |
| CON-3108 | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV`.`AD_AUTHORIZATIONPROVIDER_ID` references ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID". | relationships → ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_AUTHORIZATIONSCOPEPROV_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` — [model page](../../target/silver/tables/adempiere__ad_authorizationscopeprov.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_authorizationscopeprov-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

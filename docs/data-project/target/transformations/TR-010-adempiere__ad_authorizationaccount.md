---
title: "TR-010 ADEMPIERE__AD_AUTHORIZATIONACCOUNT"
order: 409
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.113193
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-010 ADEMPIERE__AD_AUTHORIZATIONACCOUNT

How `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-010 |
| Input | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` (from [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md)) |
| Output | `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` — [model page](../../target/silver/tables/adempiere__ad_authorizationaccount.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISAUTHORIZED` = computed as `CASE "ISAUTHORIZED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISACCESSREVOKED` = computed as `CASE "ISACCESSREVOKED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `AD_AUTHORIZATIONACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HELP`, `AD_AUTHORIZATIONACCOUNT_UU`, `UPDATED`, `UPDATEDBY`, `EMAIL`, `REFRESHTOKEN`, `EXPIREINSECONDS` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-002 | `ADEMPIERE__AD_AUTHORIZATIONACCOUNT`.`AD_AUTHORIZATIONSCOPES`: accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage (from application code). | accepted values `Calendar` Calendar, `Document` Document, `EMail` EMail, `Profile` Profile, `Storage` Storage: not run |
| CON-1404 | `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT`: `AD_AUTHORIZATIONACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACCESSREVOKED`, `ISACTIVE`, `ISAUTHORIZED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2250 | `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` has one row per `AD_AUTHORIZATIONACCOUNT_ID`. | unique: not run |
| CON-3105 | `ADEMPIERE__AD_AUTHORIZATIONACCOUNT`.`AD_AUTHORIZATIONCREDENTIAL_ID` references ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL."AD_AUTHORIZATIONCREDENTIAL_ID". | relationships → ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL."AD_AUTHORIZATIONCREDENTIAL_ID": not run |
| CON-3106 | `ADEMPIERE__AD_AUTHORIZATIONACCOUNT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` — [model page](../../target/silver/tables/adempiere__ad_authorizationaccount.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_authorizationaccount-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

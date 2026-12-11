---
title: "TR-010 ADEMPIERE__AD_AUTHORIZATIONACCOUNT"
order: 409
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.fc2eec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-010 ADEMPIERE__AD_AUTHORIZATIONACCOUNT

|  |  |
|---|---|
| ID | TR-010 |
| Input | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` (from [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../../source/tables/adempiere.ad_authorizationaccount.md)) |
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
| BR-002 | `ADEMPIERE__AD_AUTHORIZATIONACCOUNT`.`AD_AUTHORIZATIONSCOPES`: accepted_values ['Calendar', 'Document', 'EMail', 'Profile', 'Storage'] (from application code). | accepted_values ['Calendar', 'Document', 'EMail', 'Profile', 'Storage']: not run |
| CON-1709 | `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` has one row per `AD_AUTHORIZATIONACCOUNT_ID`. | unique: not run |
| CON-2564 | `ADEMPIERE__AD_AUTHORIZATIONACCOUNT`.`AD_AUTHORIZATIONCREDENTIAL_ID` references ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL."AD_AUTHORIZATIONCREDENTIAL_ID". | relationships → ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL."AD_AUTHORIZATIONCREDENTIAL_ID": not run |
| CON-2565 | `ADEMPIERE__AD_AUTHORIZATIONACCOUNT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-863 | `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT`: `AD_AUTHORIZATIONACCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACCESSREVOKED`, `ISACTIVE`, `ISAUTHORIZED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- No row is dropped by a filter.
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT` — [model page](../../target/silver/tables/adempiere__ad_authorizationaccount.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_authorizationaccount-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

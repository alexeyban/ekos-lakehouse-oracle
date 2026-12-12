---
title: "TR-604 ADEMPIERE__MFA_REGISTRATION"
order: 1003
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.acb496
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-604 ADEMPIERE__MFA_REGISTRATION

How `silver_ADEMPIERE.MFA_REGISTRATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-604 |
| Input | `bronze_idem_ADEMPIERE.MFA_REGISTRATION` (from [ADEMPIERE.MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md)) |
| Output | `silver_ADEMPIERE.MFA_REGISTRATION` — [model page](../../target/silver/tables/adempiere__mfa_registration.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.MFA_REGISTRATION`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISUSERMFAPREFERRED` = computed as `CASE "ISUSERMFAPREFERRED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `MFA_REGISTRATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `NAME`, `HELP`, `MFA_REGISTRATION_UU`, `UPDATED`, `UPDATEDBY`, `MFA_METHOD_ID`, `AD_USER_ID` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1995 | `silver_ADEMPIERE.MFA_REGISTRATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISUSERMFAPREFERRED`, `ISVALID`, `MFA_METHOD_ID`, `MFA_REGISTRATION_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2838 | `silver_ADEMPIERE.MFA_REGISTRATION` has one row per `MFA_REGISTRATION_ID`. | unique: not run |
| CON-5460 | `ADEMPIERE__MFA_REGISTRATION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5461 | `ADEMPIERE__MFA_REGISTRATION`.`MFA_METHOD_ID` references ADEMPIERE__MFA_METHOD."MFA_METHOD_ID". | relationships → ADEMPIERE__MFA_METHOD."MFA_METHOD_ID": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.MFA_REGISTRATION` — [model page](../../target/silver/tables/adempiere__mfa_registration.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__mfa_registration-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

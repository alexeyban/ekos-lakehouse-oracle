---
title: "TR-212 ADEMPIERE__AD_USER_ROLES"
order: 611
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.91fa7e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-212 ADEMPIERE__AD_USER_ROLES

|  |  |
|---|---|
| ID | TR-212 |
| Input | `bronze_idem_ADEMPIERE.AD_USER_ROLES` (from [ADEMPIERE.AD_USER_ROLES](../../source/tables/adempiere.ad_user_roles.md)) |
| Output | `silver_ADEMPIERE.AD_USER_ROLES` — [model page](../../target/silver/tables/adempiere__ad_user_roles.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USER_ROLES`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_USER_ID`, `AD_ROLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ROLES_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1065 | `silver_ADEMPIERE.AD_USER_ROLES`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-1910 | `silver_ADEMPIERE.AD_USER_ROLES` has one row per `AD_ROLE_ID`, `AD_USER_ID`. | unique combination (AD_ROLE_ID, AD_USER_ID): not run |
| CON-3265 | `ADEMPIERE__AD_USER_ROLES`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3266 | `ADEMPIERE__AD_USER_ROLES`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3267 | `ADEMPIERE__AD_USER_ROLES`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3268 | `ADEMPIERE__AD_USER_ROLES`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_USER_ROLES` — [model page](../../target/silver/tables/adempiere__ad_user_roles.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_user_roles-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

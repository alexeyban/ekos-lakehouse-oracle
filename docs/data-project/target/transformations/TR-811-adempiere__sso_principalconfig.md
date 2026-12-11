---
title: "TR-811 ADEMPIERE__SSO_PRINCIPALCONFIG"
order: 1210
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8597dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-811 ADEMPIERE__SSO_PRINCIPALCONFIG

|  |  |
|---|---|
| ID | TR-811 |
| Input | `bronze_idem_ADEMPIERE.SSO_PRINCIPALCONFIG` (from [ADEMPIERE.SSO_PRINCIPALCONFIG](../../source/tables/adempiere.sso_principalconfig.md)) |
| Output | `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` — [model page](../../target/silver/tables/adempiere__sso_principalconfig.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.SSO_PRINCIPALCONFIG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `SSO_PRINCIPALCONFIG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `SSO_PRINCIPALCONFIG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `NAME`, `SSO_APPLICATIONCLIENTID`, `SSO_APPLICATIONLOGOUTURL`, `SSO_APPLICATIONREDIRECTURIS`, `SSO_APPLICATIONSECRETKEY`, `SSO_AUTHORIZATIONTENANTID`, `SSO_PRINCIPALCONFIG_ID`, `SSO_PRINCIPALCONFIG_UU` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-527 | `ADEMPIERE__SSO_PRINCIPALCONFIG`.`SSO_PROVIDER`: accepted_values ['OIDC'] (from application code). | accepted_values ['OIDC']: not run |
| CON-1661 | `silver_ADEMPIERE.SSO_PRINCIPALCONFIG`: `SSO_PRINCIPALCONFIG_ID`, `SSO_PROVIDER` never NULL. | not_null (2 columns): not run 2 |
| CON-2504 | `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` has one row per `SSO_PRINCIPALCONFIG_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each SSO_PRINCIPALCONFIG_ID; rows deleted in the source (tombstones).
- 3 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` — [model page](../../target/silver/tables/adempiere__sso_principalconfig.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__sso_principalconfig-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

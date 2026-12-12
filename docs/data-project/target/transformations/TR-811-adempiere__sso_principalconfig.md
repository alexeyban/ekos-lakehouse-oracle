---
title: "TR-811 ADEMPIERE__SSO_PRINCIPALCONFIG"
order: 1210
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.430ef5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-811 ADEMPIERE__SSO_PRINCIPALCONFIG

How `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-811 |
| Input | `bronze_idem_ADEMPIERE.SSO_PRINCIPALCONFIG` (from [ADEMPIERE.SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md)) |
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
| CON-2202 | `silver_ADEMPIERE.SSO_PRINCIPALCONFIG`: `SSO_PRINCIPALCONFIG_ID`, `SSO_PROVIDER` never NULL. | not_null (2 columns): not run 2 |
| CON-3045 | `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` has one row per `SSO_PRINCIPALCONFIG_ID`. | unique: not run |
| CON-527 | `ADEMPIERE__SSO_PRINCIPALCONFIG`.`SSO_PROVIDER`: accepted values `OIDC` OpenID Connect (from application code). | accepted values `OIDC` OpenID Connect: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each SSO_PRINCIPALCONFIG_ID; rows deleted in the source (tombstones).
- 3 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.SSO_PRINCIPALCONFIG` — [model page](../../target/silver/tables/adempiere__sso_principalconfig.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__sso_principalconfig-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

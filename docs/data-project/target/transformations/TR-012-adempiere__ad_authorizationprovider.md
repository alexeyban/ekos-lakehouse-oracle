---
title: "TR-012 ADEMPIERE__AD_AUTHORIZATIONPROVIDER"
order: 411
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d07ed2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-012 ADEMPIERE__AD_AUTHORIZATIONPROVIDER

How `silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-012 |
| Input | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` (from [ADEMPIERE.AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md)) |
| Output | `silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` — [model page](../../target/silver/tables/adempiere__ad_authorizationprovider.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONPROVIDER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_AUTHORIZATIONPROVIDER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_AUTHORIZATIONPROVIDER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_AUTHORIZATIONPROVIDER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `AD_AUTHORIZATIONPROVIDER_UU`, `NAME`, `UPDATED`, `UPDATEDBY`, `AUTHORIZATIONENDPOINT` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-004 | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER`.`AD_AUTHORIZATIONTYPE`: accepted values `OAuth2` OAuth2, `SAML` SAML (not implemented yet) (from application code). | accepted values `OAuth2` OAuth2, `SAML` SAML (not implemented yet): not run |
| CON-1406 | `silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER`: `AD_AUTHORIZATIONPROVIDER_ID`, `AD_AUTHORIZATIONTYPE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTHORIZATIONENDPOINT`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `TOKENENDPOINT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2252 | `silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` has one row per `AD_AUTHORIZATIONPROVIDER_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_AUTHORIZATIONPROVIDER_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` — [model page](../../target/silver/tables/adempiere__ad_authorizationprovider.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_authorizationprovider-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

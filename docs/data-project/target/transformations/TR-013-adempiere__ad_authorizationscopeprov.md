---
title: "TR-013 ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV"
order: 412
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3aa9b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-013 ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV

|  |  |
|---|---|
| ID | TR-013 |
| Input | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` (from [ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV](../../source/tables/adempiere.ad_authorizationscopeprov.md)) |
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
| BR-005 | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV`.`AD_AUTHORIZATIONSCOPE`: accepted_values ['Calendar', 'Document', 'EMail', 'Profile', 'Storage'] (from application code). | accepted_values ['Calendar', 'Document', 'EMail', 'Profile', 'Storage']: not run |
| CON-1712 | `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` has one row per `AD_AUTHORIZATIONSCOPEPROV_ID`. | unique: not run |
| CON-2567 | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV`.`AD_AUTHORIZATIONPROVIDER_ID` references ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID". | relationships → ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID": not run |
| CON-866 | `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV`: `AD_AUTHORIZATIONSCOPE`, `AD_AUTHORIZATIONSCOPEPROV_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `SCOPEURL`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_AUTHORIZATIONSCOPEPROV_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` — [model page](../../target/silver/tables/adempiere__ad_authorizationscopeprov.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_authorizationscopeprov-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

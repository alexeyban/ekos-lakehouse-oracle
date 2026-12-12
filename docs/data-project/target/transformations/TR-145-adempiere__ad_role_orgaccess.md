---
title: "TR-145 ADEMPIERE__AD_ROLE_ORGACCESS"
order: 544
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.32695c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-145 ADEMPIERE__AD_ROLE_ORGACCESS

How `silver_ADEMPIERE.AD_ROLE_ORGACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-145 |
| Input | `bronze_idem_ADEMPIERE.AD_ROLE_ORGACCESS` (from [ADEMPIERE.AD_ROLE_ORGACCESS](../../source/data-model/ad/ad_role_orgaccess.md)) |
| Output | `silver_ADEMPIERE.AD_ROLE_ORGACCESS` — [model page](../../target/silver/tables/adempiere__ad_role_orgaccess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ROLE_ORGACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ROLE_ID`, `AD_ORG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ROLE_ID`, `AD_ORG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_ROLE_ID`, `AD_ORG_ID`, `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_ROLE_ORGACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1539 | `silver_ADEMPIERE.AD_ROLE_ORGACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISREADONLY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2385 | `silver_ADEMPIERE.AD_ROLE_ORGACCESS` has one row per `AD_ROLE_ID`, `AD_ORG_ID`. | unique combination (AD_ROLE_ID, AD_ORG_ID): not run |
| CON-3584 | `ADEMPIERE__AD_ROLE_ORGACCESS`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3585 | `ADEMPIERE__AD_ROLE_ORGACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ROLE_ID, AD_ORG_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ROLE_ORGACCESS` — [model page](../../target/silver/tables/adempiere__ad_role_orgaccess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_role_orgaccess-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

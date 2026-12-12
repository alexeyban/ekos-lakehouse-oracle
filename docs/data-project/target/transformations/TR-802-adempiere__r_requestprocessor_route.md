---
title: "TR-802 ADEMPIERE__R_REQUESTPROCESSOR_ROUTE"
order: 1201
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c4bec2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-802 ADEMPIERE__R_REQUESTPROCESSOR_ROUTE

How `silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-802 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` (from [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE](../../source/data-model/r/r_requestprocessor_route.md)) |
| Output | `silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` — [model page](../../target/silver/tables/adempiere__r_requestprocessor_route.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_REQUESTPROCESSOR_ROUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_REQUESTPROCESSOR_ROUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_REQUESTPROCESSOR_ROUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `R_REQUESTPROCESSOR_ID`, `SEQNO`, `KEYWORD`, `AD_USER_ID`, `R_REQUESTTYPE_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2193 | `silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `R_REQUESTPROCESSOR_ID`, `R_REQUESTPROCESSOR_ROUTE_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-3036 | `silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` has one row per `R_REQUESTPROCESSOR_ROUTE_ID`. | unique: not run |
| CON-6359 | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-6360 | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE`.`R_REQUESTPROCESSOR_ID` references ADEMPIERE__R_REQUESTPROCESSOR."R_REQUESTPROCESSOR_ID". | relationships → ADEMPIERE__R_REQUESTPROCESSOR."R_REQUESTPROCESSOR_ID": not run |
| CON-6361 | `ADEMPIERE__R_REQUESTPROCESSOR_ROUTE`.`R_REQUESTTYPE_ID` references ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID". | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUESTPROCESSOR_ROUTE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` — [model page](../../target/silver/tables/adempiere__r_requestprocessor_route.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_requestprocessor_route-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-155 ADEMPIERE__AD_SESSION"
order: 554
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.72dfce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-155 ADEMPIERE__AD_SESSION

How `silver_ADEMPIERE.AD_SESSION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-155 |
| Input | `bronze_idem_ADEMPIERE.AD_SESSION` (from [ADEMPIERE.AD_SESSION](../../source/data-model/ad/ad_session.md)) |
| Output | `silver_ADEMPIERE.AD_SESSION` — [model page](../../target/silver/tables/adempiere__ad_session.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SESSION`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_SESSION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `WEBSESSION`, `REMOTE_ADDR`, `REMOTE_HOST`, `DESCRIPTION`, `AD_ROLE_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1549 | `silver_ADEMPIERE.AD_SESSION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SESSION_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2395 | `silver_ADEMPIERE.AD_SESSION` has one row per `AD_SESSION_ID`. | unique: not run |
| CON-3615 | `ADEMPIERE__AD_SESSION`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_SESSION` — [model page](../../target/silver/tables/adempiere__ad_session.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_session-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

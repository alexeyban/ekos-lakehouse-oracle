---
title: "TR-119 ADEMPIERE__AD_PROCESS_ACCESS"
order: 518
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b699c6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-119 ADEMPIERE__AD_PROCESS_ACCESS

How `silver_ADEMPIERE.AD_PROCESS_ACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-119 |
| Input | `bronze_idem_ADEMPIERE.AD_PROCESS_ACCESS` (from [ADEMPIERE.AD_PROCESS_ACCESS](../../source/data-model/ad/ad_process_access.md)) |
| Output | `silver_ADEMPIERE.AD_PROCESS_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_process_access.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PROCESS_ACCESS`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISREADWRITE` = computed as `CASE "ISREADWRITE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_PROCESS_ID`, `AD_ROLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_PROCESS_ACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1513 | `silver_ADEMPIERE.AD_PROCESS_ACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISREADWRITE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2359 | `silver_ADEMPIERE.AD_PROCESS_ACCESS` has one row per `AD_PROCESS_ID`, `AD_ROLE_ID`. | unique combination (AD_PROCESS_ID, AD_ROLE_ID): not run |
| CON-3498 | `ADEMPIERE__AD_PROCESS_ACCESS`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3499 | `ADEMPIERE__AD_PROCESS_ACCESS`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3500 | `ADEMPIERE__AD_PROCESS_ACCESS`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3501 | `ADEMPIERE__AD_PROCESS_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PROCESS_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_process_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_process_access-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

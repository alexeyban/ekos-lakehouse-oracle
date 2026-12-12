---
title: "TR-738 ADEMPIERE__PA_DOCUMENTSTATUSACCESS"
order: 1137
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cb29d2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-738 ADEMPIERE__PA_DOCUMENTSTATUSACCESS

How `silver_ADEMPIERE.PA_DOCUMENTSTATUSACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-738 |
| Input | `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUSACCESS` (from [ADEMPIERE.PA_DOCUMENTSTATUSACCESS](../../source/data-model/pa/pa_documentstatusaccess.md)) |
| Output | `silver_ADEMPIERE.PA_DOCUMENTSTATUSACCESS` — [model page](../../target/silver/tables/adempiere__pa_documentstatusaccess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUSACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_DOCUMENTSTATUSACCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_DOCUMENTSTATUSACCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_DOCUMENTSTATUSACCESS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PA_DOCUMENTSTATUSACCESS_UU`, `AD_ROLE_ID`, `AD_USER_ID`, `PA_DOCUMENTSTATUS_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2129 | `silver_ADEMPIERE.PA_DOCUMENTSTATUSACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PA_DOCUMENTSTATUSACCESS_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |
| CON-2972 | `silver_ADEMPIERE.PA_DOCUMENTSTATUSACCESS` has one row per `PA_DOCUMENTSTATUSACCESS_ID`. | unique: not run |
| CON-6048 | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-6049 | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-6050 | `ADEMPIERE__PA_DOCUMENTSTATUSACCESS`.`PA_DOCUMENTSTATUS_ID` references ADEMPIERE__PA_DOCUMENTSTATUS."PA_DOCUMENTSTATUS_ID". | relationships → ADEMPIERE__PA_DOCUMENTSTATUS."PA_DOCUMENTSTATUS_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DOCUMENTSTATUSACCESS_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_DOCUMENTSTATUSACCESS` — [model page](../../target/silver/tables/adempiere__pa_documentstatusaccess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_documentstatusaccess-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

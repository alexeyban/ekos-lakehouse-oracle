---
title: "TR-234 ADEMPIERE__AD_WIZARDPROCESS"
order: 633
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.68f9d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-234 ADEMPIERE__AD_WIZARDPROCESS

How `silver_ADEMPIERE.AD_WIZARDPROCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-234 |
| Input | `bronze_idem_ADEMPIERE.AD_WIZARDPROCESS` (from [ADEMPIERE.AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md)) |
| Output | `silver_ADEMPIERE.AD_WIZARDPROCESS` — [model page](../../target/silver/tables/adempiere__ad_wizardprocess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WIZARDPROCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WIZARDPROCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WIZARDPROCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `AD_WIZARDPROCESS_ID`, `AD_WIZARDPROCESS_UU`, `CREATED`, `CREATEDBY`, `NOTE`, `UPDATED`, `UPDATEDBY`, `WIZARDSTATUS`, `AD_USER_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-149 | `ADEMPIERE__AD_WIZARDPROCESS`.`WIZARDSTATUS`: accepted values `D` Delayed, `F` Finished, `I` In-Progress, `N` New, `P` Pending, `S` Skipped (from application code). | accepted values `D` Delayed, `F` Finished, `I` In-Progress, `N` New, `P` Pending, `S` Skipped: not run |
| CON-1628 | `silver_ADEMPIERE.AD_WIZARDPROCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `AD_WIZARDPROCESS_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2473 | `silver_ADEMPIERE.AD_WIZARDPROCESS` has one row per `AD_WIZARDPROCESS_ID`. | unique: not run |
| CON-3898 | `ADEMPIERE__AD_WIZARDPROCESS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3899 | `ADEMPIERE__AD_WIZARDPROCESS`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WIZARDPROCESS_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WIZARDPROCESS` — [model page](../../target/silver/tables/adempiere__ad_wizardprocess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_wizardprocess-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

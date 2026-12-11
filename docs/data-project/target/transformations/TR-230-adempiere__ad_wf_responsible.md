---
title: "TR-230 ADEMPIERE__AD_WF_RESPONSIBLE"
order: 629
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f4b1d7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-230 ADEMPIERE__AD_WF_RESPONSIBLE

|  |  |
|---|---|
| ID | TR-230 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_RESPONSIBLE` (from [ADEMPIERE.AD_WF_RESPONSIBLE](../../source/tables/adempiere.ad_wf_responsible.md)) |
| Output | `silver_ADEMPIERE.AD_WF_RESPONSIBLE` — [model page](../../target/silver/tables/adempiere__ad_wf_responsible.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_RESPONSIBLE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WF_RESPONSIBLE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WF_RESPONSIBLE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_WF_RESPONSIBLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `RESPONSIBLETYPE`, `AD_USER_ID`, `AD_ROLE_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-147 | `ADEMPIERE__AD_WF_RESPONSIBLE`.`RESPONSIBLETYPE`: accepted_values ['H', 'M', 'O', 'R', 'S'] (from application code). | accepted_values ['H', 'M', 'O', 'R', 'S']: not run |
| CON-1083 | `silver_ADEMPIERE.AD_WF_RESPONSIBLE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_RESPONSIBLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `RESPONSIBLETYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1928 | `silver_ADEMPIERE.AD_WF_RESPONSIBLE` has one row per `AD_WF_RESPONSIBLE_ID`. | unique: not run |
| CON-3342 | `ADEMPIERE__AD_WF_RESPONSIBLE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3343 | `ADEMPIERE__AD_WF_RESPONSIBLE`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3344 | `ADEMPIERE__AD_WF_RESPONSIBLE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3345 | `ADEMPIERE__AD_WF_RESPONSIBLE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WF_RESPONSIBLE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_RESPONSIBLE` — [model page](../../target/silver/tables/adempiere__ad_wf_responsible.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_wf_responsible-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

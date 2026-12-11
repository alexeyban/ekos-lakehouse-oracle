---
title: "TR-242 ADEMPIERE__AD_WORKFLOW_TRL"
order: 641
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.be1233
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-242 ADEMPIERE__AD_WORKFLOW_TRL

|  |  |
|---|---|
| ID | TR-242 |
| Input | `bronze_idem_ADEMPIERE.AD_WORKFLOW_TRL` (from [ADEMPIERE.AD_WORKFLOW_TRL](../../source/tables/adempiere.ad_workflow_trl.md)) |
| Output | `silver_ADEMPIERE.AD_WORKFLOW_TRL` — [model page](../../target/silver/tables/adempiere__ad_workflow_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WORKFLOW_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WORKFLOW_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WORKFLOW_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_WORKFLOW_ID`, `AD_LANGUAGE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_WORKFLOW_TRL_UU`, `HELP`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1095 | `silver_ADEMPIERE.AD_WORKFLOW_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1940 | `silver_ADEMPIERE.AD_WORKFLOW_TRL` has one row per `AD_WORKFLOW_ID`, `AD_LANGUAGE`. | unique combination (AD_WORKFLOW_ID, AD_LANGUAGE): not run |
| CON-3387 | `ADEMPIERE__AD_WORKFLOW_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-3388 | `ADEMPIERE__AD_WORKFLOW_TRL`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WORKFLOW_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_WORKFLOW_TRL` — [model page](../../target/silver/tables/adempiere__ad_workflow_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_workflow_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

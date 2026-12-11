---
title: "TR-739 ADEMPIERE__PA_DOCUMENTSTATUS_TRL"
order: 1138
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0f7c09
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-739 ADEMPIERE__PA_DOCUMENTSTATUS_TRL

|  |  |
|---|---|
| ID | TR-739 |
| Input | `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUS_TRL` (from [ADEMPIERE.PA_DOCUMENTSTATUS_TRL](../../source/tables/adempiere.pa_documentstatus_trl.md)) |
| Output | `silver_ADEMPIERE.PA_DOCUMENTSTATUS_TRL` — [model page](../../target/silver/tables/adempiere__pa_documentstatus_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUS_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_DOCUMENTSTATUS_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_DOCUMENTSTATUS_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `PA_DOCUMENTSTATUS_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `NAME`, `PA_DOCUMENTSTATUS_TRL_UU`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1589 | `silver_ADEMPIERE.PA_DOCUMENTSTATUS_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `PA_DOCUMENTSTATUS_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2432 | `silver_ADEMPIERE.PA_DOCUMENTSTATUS_TRL` has one row per `PA_DOCUMENTSTATUS_ID`, `AD_LANGUAGE`. | unique combination (PA_DOCUMENTSTATUS_ID, AD_LANGUAGE): not run |
| CON-5510 | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-5511 | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL`.`PA_DOCUMENTSTATUS_ID` references ADEMPIERE__PA_DOCUMENTSTATUS."PA_DOCUMENTSTATUS_ID". | relationships → ADEMPIERE__PA_DOCUMENTSTATUS."PA_DOCUMENTSTATUS_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DOCUMENTSTATUS_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_DOCUMENTSTATUS_TRL` — [model page](../../target/silver/tables/adempiere__pa_documentstatus_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_documentstatus_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

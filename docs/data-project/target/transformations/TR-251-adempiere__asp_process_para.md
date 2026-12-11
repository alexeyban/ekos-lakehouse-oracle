---
title: "TR-251 ADEMPIERE__ASP_PROCESS_PARA"
order: 650
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a108af
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-251 ADEMPIERE__ASP_PROCESS_PARA

|  |  |
|---|---|
| ID | TR-251 |
| Input | `bronze_idem_ADEMPIERE.ASP_PROCESS_PARA` (from [ADEMPIERE.ASP_PROCESS_PARA](../../source/tables/adempiere.asp_process_para.md)) |
| Output | `silver_ADEMPIERE.ASP_PROCESS_PARA` — [model page](../../target/silver/tables/adempiere__asp_process_para.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_PROCESS_PARA`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_PROCESS_PARA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_PROCESS_PARA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_PARA_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ASP_PROCESS_PARA_ID`, `ASP_PROCESS_ID`, `ASP_PROCESS_PARA_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-159 | `ADEMPIERE__ASP_PROCESS_PARA`.`ASP_STATUS`: accepted_values ['H', 'S', 'U'] (from application code). | accepted_values ['H', 'S', 'U']: not run |
| CON-1104 | `silver_ADEMPIERE.ASP_PROCESS_PARA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_PARA_ID`, `ASP_PROCESS_PARA_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1949 | `silver_ADEMPIERE.ASP_PROCESS_PARA` has one row per `ASP_PROCESS_PARA_ID`. | unique: not run |
| CON-3410 | `ADEMPIERE__ASP_PROCESS_PARA`.`AD_PROCESS_PARA_ID` references ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID". | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID": not run |
| CON-3411 | `ADEMPIERE__ASP_PROCESS_PARA`.`ASP_PROCESS_ID` references ADEMPIERE__ASP_PROCESS."ASP_PROCESS_ID". | relationships → ADEMPIERE__ASP_PROCESS."ASP_PROCESS_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_PROCESS_PARA_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.ASP_PROCESS_PARA` — [model page](../../target/silver/tables/adempiere__asp_process_para.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__asp_process_para-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

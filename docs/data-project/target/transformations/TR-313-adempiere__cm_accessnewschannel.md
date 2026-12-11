---
title: "TR-313 ADEMPIERE__CM_ACCESSNEWSCHANNEL"
order: 712
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9abd29
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-313 ADEMPIERE__CM_ACCESSNEWSCHANNEL

|  |  |
|---|---|
| ID | TR-313 |
| Input | `bronze_idem_ADEMPIERE.CM_ACCESSNEWSCHANNEL` (from [ADEMPIERE.CM_ACCESSNEWSCHANNEL](../../source/tables/adempiere.cm_accessnewschannel.md)) |
| Output | `silver_ADEMPIERE.CM_ACCESSNEWSCHANNEL` — [model page](../../target/silver/tables/adempiere__cm_accessnewschannel.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_ACCESSNEWSCHANNEL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_ACCESSPROFILE_ID`, `CM_NEWSCHANNEL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_ACCESSPROFILE_ID`, `CM_NEWSCHANNEL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_ACCESSPROFILE_ID`, `CM_NEWSCHANNEL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CM_ACCESSNEWSCHANNEL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1166 | `silver_ADEMPIERE.CM_ACCESSNEWSCHANNEL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_ACCESSPROFILE_ID`, `CM_NEWSCHANNEL_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2010 | `silver_ADEMPIERE.CM_ACCESSNEWSCHANNEL` has one row per `CM_ACCESSPROFILE_ID`, `CM_NEWSCHANNEL_ID`. | unique combination (CM_ACCESSPROFILE_ID, CM_NEWSCHANNEL_ID): not run |
| CON-3625 | `ADEMPIERE__CM_ACCESSNEWSCHANNEL`.`CM_ACCESSPROFILE_ID` references ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID". | relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID": not run |
| CON-3626 | `ADEMPIERE__CM_ACCESSNEWSCHANNEL`.`CM_NEWSCHANNEL_ID` references ADEMPIERE__CM_NEWSCHANNEL."CM_NEWSCHANNEL_ID". | relationships → ADEMPIERE__CM_NEWSCHANNEL."CM_NEWSCHANNEL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_ACCESSPROFILE_ID, CM_NEWSCHANNEL_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_ACCESSNEWSCHANNEL` — [model page](../../target/silver/tables/adempiere__cm_accessnewschannel.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__cm_accessnewschannel-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

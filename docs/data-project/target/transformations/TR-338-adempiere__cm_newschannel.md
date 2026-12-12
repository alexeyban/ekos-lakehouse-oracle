---
title: "TR-338 ADEMPIERE__CM_NEWSCHANNEL"
order: 737
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b05109
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-338 ADEMPIERE__CM_NEWSCHANNEL

How `silver_ADEMPIERE.CM_NEWSCHANNEL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-338 |
| Input | `bronze_idem_ADEMPIERE.CM_NEWSCHANNEL` (from [ADEMPIERE.CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md)) |
| Output | `silver_ADEMPIERE.CM_NEWSCHANNEL` — [model page](../../target/silver/tables/adempiere__cm_newschannel.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_NEWSCHANNEL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_NEWSCHANNEL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_NEWSCHANNEL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_NEWSCHANNEL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_LANGUAGE`, `CM_WEBPROJECT_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1732 | `silver_ADEMPIERE.CM_NEWSCHANNEL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_NEWSCHANNEL_ID`, `CM_WEBPROJECT_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2576 | `silver_ADEMPIERE.CM_NEWSCHANNEL` has one row per `CM_NEWSCHANNEL_ID`. | unique: not run |
| CON-4211 | `ADEMPIERE__CM_NEWSCHANNEL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-4212 | `ADEMPIERE__CM_NEWSCHANNEL`.`CM_WEBPROJECT_ID` references ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID". | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_NEWSCHANNEL_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_NEWSCHANNEL` — [model page](../../target/silver/tables/adempiere__cm_newschannel.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_newschannel-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

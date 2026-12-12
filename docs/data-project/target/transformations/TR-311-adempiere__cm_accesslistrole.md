---
title: "TR-311 ADEMPIERE__CM_ACCESSLISTROLE"
order: 710
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.95fd46
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-311 ADEMPIERE__CM_ACCESSLISTROLE

How `silver_ADEMPIERE.CM_ACCESSLISTROLE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-311 |
| Input | `bronze_idem_ADEMPIERE.CM_ACCESSLISTROLE` (from [ADEMPIERE.CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md)) |
| Output | `silver_ADEMPIERE.CM_ACCESSLISTROLE` — [model page](../../target/silver/tables/adempiere__cm_accesslistrole.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_ACCESSLISTROLE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_ACCESSPROFILE_ID`, `AD_ROLE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_ACCESSPROFILE_ID`, `AD_ROLE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_ACCESSPROFILE_ID`, `AD_ROLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CM_ACCESSLISTROLE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1705 | `silver_ADEMPIERE.CM_ACCESSLISTROLE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CM_ACCESSPROFILE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2549 | `silver_ADEMPIERE.CM_ACCESSLISTROLE` has one row per `CM_ACCESSPROFILE_ID`, `AD_ROLE_ID`. | unique combination (CM_ACCESSPROFILE_ID, AD_ROLE_ID): not run |
| CON-4162 | `ADEMPIERE__CM_ACCESSLISTROLE`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-4163 | `ADEMPIERE__CM_ACCESSLISTROLE`.`CM_ACCESSPROFILE_ID` references ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID". | relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_ACCESSPROFILE_ID, AD_ROLE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_ACCESSLISTROLE` — [model page](../../target/silver/tables/adempiere__cm_accesslistrole.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_accesslistrole-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-162 ADEMPIERE__AD_SYSCONFIG"
order: 561
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1442c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-162 ADEMPIERE__AD_SYSCONFIG

How `silver_ADEMPIERE.AD_SYSCONFIG` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-162 |
| Input | `bronze_idem_ADEMPIERE.AD_SYSCONFIG` (from [ADEMPIERE.AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md)) |
| Output | `silver_ADEMPIERE.AD_SYSCONFIG` — [model page](../../target/silver/tables/adempiere__ad_sysconfig.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SYSCONFIG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_SYSCONFIG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_SYSCONFIG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_SYSCONFIG_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `UPDATED`, `CREATEDBY`, `UPDATEDBY`, `NAME`, `VALUE`, `DESCRIPTION`, `ENTITYTYPE`, `CONFIGURATIONLEVEL` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-089 | `ADEMPIERE__AD_SYSCONFIG`.`CONFIGURATIONLEVEL`: accepted values `C` Client, `O` Organization, `S` System (from application code). | accepted values `C` Client, `O` Organization, `S` System: not run |
| CON-1556 | `silver_ADEMPIERE.AD_SYSCONFIG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SYSCONFIG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2402 | `silver_ADEMPIERE.AD_SYSCONFIG` has one row per `AD_SYSCONFIG_ID`. | unique: not run |
| CON-3636 | `ADEMPIERE__AD_SYSCONFIG`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SYSCONFIG_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SYSCONFIG` — [model page](../../target/silver/tables/adempiere__ad_sysconfig.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_sysconfig-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-162 ADEMPIERE__AD_SYSCONFIG"
order: 561
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7bc909
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-162 ADEMPIERE__AD_SYSCONFIG

|  |  |
|---|---|
| ID | TR-162 |
| Input | `bronze_idem_ADEMPIERE.AD_SYSCONFIG` (from [ADEMPIERE.AD_SYSCONFIG](../../source/tables/adempiere.ad_sysconfig.md)) |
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
| BR-089 | `ADEMPIERE__AD_SYSCONFIG`.`CONFIGURATIONLEVEL`: accepted_values ['C', 'O', 'S'] (from application code). | accepted_values ['C', 'O', 'S']: not run |
| CON-1015 | `silver_ADEMPIERE.AD_SYSCONFIG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SYSCONFIG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-1861 | `silver_ADEMPIERE.AD_SYSCONFIG` has one row per `AD_SYSCONFIG_ID`. | unique: not run |
| CON-3095 | `ADEMPIERE__AD_SYSCONFIG`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SYSCONFIG_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SYSCONFIG` — [model page](../../target/silver/tables/adempiere__ad_sysconfig.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_sysconfig-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-331 ADEMPIERE__CM_CSTAGETTABLE"
order: 730
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ff2888
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-331 ADEMPIERE__CM_CSTAGETTABLE

How `silver_ADEMPIERE.CM_CSTAGETTABLE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-331 |
| Input | `bronze_idem_ADEMPIERE.CM_CSTAGETTABLE` (from [ADEMPIERE.CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md)) |
| Output | `silver_ADEMPIERE.CM_CSTAGETTABLE` — [model page](../../target/silver/tables/adempiere__cm_cstagettable.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CSTAGETTABLE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CSTAGETTABLE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CSTAGETTABLE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_CSTAGETTABLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `CM_CSTAGE_ID`, `CM_TEMPLATETABLE_ID`, `RECORD_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1725 | `silver_ADEMPIERE.CM_CSTAGETTABLE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_CSTAGETTABLE_ID`, `CM_CSTAGE_ID`, `CM_TEMPLATETABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2569 | `silver_ADEMPIERE.CM_CSTAGETTABLE` has one row per `CM_CSTAGETTABLE_ID`. | unique: not run |
| CON-4199 | `ADEMPIERE__CM_CSTAGETTABLE`.`CM_CSTAGE_ID` references ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID". | relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID": not run |
| CON-4200 | `ADEMPIERE__CM_CSTAGETTABLE`.`CM_TEMPLATETABLE_ID` references ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID". | relationships → ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CSTAGETTABLE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_CSTAGETTABLE` — [model page](../../target/silver/tables/adempiere__cm_cstagettable.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_cstagettable-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

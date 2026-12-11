---
title: "TR-600 ADEMPIERE__K_TOPIC"
order: 999
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d11ac2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-600 ADEMPIERE__K_TOPIC

|  |  |
|---|---|
| ID | TR-600 |
| Input | `bronze_idem_ADEMPIERE.K_TOPIC` (from [ADEMPIERE.K_TOPIC](../../source/tables/adempiere.k_topic.md)) |
| Output | `silver_ADEMPIERE.K_TOPIC` — [model page](../../target/silver/tables/adempiere__k_topic.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.K_TOPIC`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `K_TOPIC_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `K_TOPIC_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPUBLIC` = computed as `CASE "ISPUBLIC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `K_TOPIC_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `K_TYPE_ID`, `ISPUBLICWRITE` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1450 | `silver_ADEMPIERE.K_TOPIC`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISPUBLIC`, `ISPUBLICWRITE`, `K_TOPIC_ID`, `K_TYPE_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2293 | `silver_ADEMPIERE.K_TOPIC` has one row per `K_TOPIC_ID`. | unique: not run |
| CON-4915 | `ADEMPIERE__K_TOPIC`.`K_TYPE_ID` references ADEMPIERE__K_TYPE."K_TYPE_ID". | relationships → ADEMPIERE__K_TYPE."K_TYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each K_TOPIC_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.K_TOPIC` — [model page](../../target/silver/tables/adempiere__k_topic.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__k_topic-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-593 ADEMPIERE__K_ENTRY"
order: 992
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b0d2ef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-593 ADEMPIERE__K_ENTRY

How `silver_ADEMPIERE.K_ENTRY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-593 |
| Input | `bronze_idem_ADEMPIERE.K_ENTRY` (from [ADEMPIERE.K_ENTRY](../../source/data-model/k/k_entry.md)) |
| Output | `silver_ADEMPIERE.K_ENTRY` — [model page](../../target/silver/tables/adempiere__k_entry.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.K_ENTRY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `K_ENTRY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `K_ENTRY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPUBLIC` = computed as `CASE "ISPUBLIC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `K_ENTRY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `K_TOPIC_ID`, `RATING`, `KEYWORDS`, `K_SOURCE_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1984 | `silver_ADEMPIERE.K_ENTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISPUBLIC`, `K_ENTRY_ID`, `K_TOPIC_ID`, `NAME`, `RATING`, `TEXTMSG`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2827 | `silver_ADEMPIERE.K_ENTRY` has one row per `K_ENTRY_ID`. | unique: not run |
| CON-5440 | `ADEMPIERE__K_ENTRY`.`AD_SESSION_ID` references ADEMPIERE__AD_SESSION."AD_SESSION_ID". | relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID": not run |
| CON-5441 | `ADEMPIERE__K_ENTRY`.`K_SOURCE_ID` references ADEMPIERE__K_SOURCE."K_SOURCE_ID". | relationships → ADEMPIERE__K_SOURCE."K_SOURCE_ID": not run |
| CON-5442 | `ADEMPIERE__K_ENTRY`.`K_TOPIC_ID` references ADEMPIERE__K_TOPIC."K_TOPIC_ID". | relationships → ADEMPIERE__K_TOPIC."K_TOPIC_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each K_ENTRY_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.K_ENTRY` — [model page](../../target/silver/tables/adempiere__k_entry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__k_entry-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

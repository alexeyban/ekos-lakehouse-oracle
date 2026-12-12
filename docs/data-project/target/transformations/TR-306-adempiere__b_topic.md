---
title: "TR-306 ADEMPIERE__B_TOPIC"
order: 705
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.561fc4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-306 ADEMPIERE__B_TOPIC

How `silver_ADEMPIERE.B_TOPIC` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-306 |
| Input | `bronze_idem_ADEMPIERE.B_TOPIC` (from [ADEMPIERE.B_TOPIC](../../source/data-model/b/b_topic.md)) |
| Output | `silver_ADEMPIERE.B_TOPIC` — [model page](../../target/silver/tables/adempiere__b_topic.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.B_TOPIC`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `B_TOPIC_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `B_TOPIC_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPUBLISHED` = computed as `CASE "ISPUBLISHED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `B_TOPIC_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `NAME`, `DESCRIPTION`, `TEXTMSG`, `TOPICSTATUS` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1700 | `silver_ADEMPIERE.B_TOPIC`: `AD_CLIENT_ID`, `AD_ORG_ID`, `B_TOPICCATEGORY_ID`, `B_TOPICTYPE_ID`, `B_TOPIC_ID`, `CREATED`, `CREATEDBY`, `DECISIONDATE`, `DOCUMENTNO`, `ISACTIVE`, `ISPUBLISHED`, `NAME`, `PROCESSED`, `TOPICACTION`, `TOPICSTATUS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2544 | `silver_ADEMPIERE.B_TOPIC` has one row per `B_TOPIC_ID`. | unique: not run |
| CON-4152 | `ADEMPIERE__B_TOPIC`.`B_TOPICCATEGORY_ID` references ADEMPIERE__B_TOPICCATEGORY."B_TOPICCATEGORY_ID". | relationships → ADEMPIERE__B_TOPICCATEGORY."B_TOPICCATEGORY_ID": not run |
| CON-4153 | `ADEMPIERE__B_TOPIC`.`B_TOPICTYPE_ID` references ADEMPIERE__B_TOPICTYPE."B_TOPICTYPE_ID". | relationships → ADEMPIERE__B_TOPICTYPE."B_TOPICTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each B_TOPIC_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.B_TOPIC` — [model page](../../target/silver/tables/adempiere__b_topic.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__b_topic-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

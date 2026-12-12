---
title: "TR-083 ADEMPIERE__AD_NOTE"
order: 482
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.15ce37
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-083 ADEMPIERE__AD_NOTE

How `silver_ADEMPIERE.AD_NOTE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-083 |
| Input | `bronze_idem_ADEMPIERE.AD_NOTE` (from [ADEMPIERE.AD_NOTE](../../source/data-model/ad/ad_note.md)) |
| Output | `silver_ADEMPIERE.AD_NOTE` — [model page](../../target/silver/tables/adempiere__ad_note.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_NOTE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `AD_NOTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `AD_MESSAGE_ID`, `REFERENCE`, `AD_TABLE_ID`, `RECORD_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1477 | `silver_ADEMPIERE.AD_NOTE`: `AD_CLIENT_ID`, `AD_MESSAGE_ID`, `AD_NOTE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2323 | `silver_ADEMPIERE.AD_NOTE` has one row per `AD_NOTE_ID`. | unique: not run |
| CON-3349 | `ADEMPIERE__AD_NOTE`.`AD_BROADCASTMESSAGE_ID` references ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID". | relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID": not run |
| CON-3350 | `ADEMPIERE__AD_NOTE`.`AD_MESSAGE_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-3351 | `ADEMPIERE__AD_NOTE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3352 | `ADEMPIERE__AD_NOTE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3353 | `ADEMPIERE__AD_NOTE`.`AD_WF_ACTIVITY_ID` references ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID". | relationships → ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_NOTE` — [model page](../../target/silver/tables/adempiere__ad_note.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_note-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

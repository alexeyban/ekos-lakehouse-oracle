---
title: "TR-083 ADEMPIERE__AD_NOTE"
order: 482
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.eb4597
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-083 ADEMPIERE__AD_NOTE

|  |  |
|---|---|
| ID | TR-083 |
| Input | `bronze_idem_ADEMPIERE.AD_NOTE` (from [ADEMPIERE.AD_NOTE](../../source/tables/adempiere.ad_note.md)) |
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
| CON-1782 | `silver_ADEMPIERE.AD_NOTE` has one row per `AD_NOTE_ID`. | unique: not run |
| CON-2808 | `ADEMPIERE__AD_NOTE`.`AD_BROADCASTMESSAGE_ID` references ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID". | relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID": not run |
| CON-2809 | `ADEMPIERE__AD_NOTE`.`AD_MESSAGE_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-2810 | `ADEMPIERE__AD_NOTE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2811 | `ADEMPIERE__AD_NOTE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2812 | `ADEMPIERE__AD_NOTE`.`AD_WF_ACTIVITY_ID` references ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID". | relationships → ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID": not run |
| CON-936 | `silver_ADEMPIERE.AD_NOTE`: `AD_CLIENT_ID`, `AD_MESSAGE_ID`, `AD_NOTE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_NOTE` — [model page](../../target/silver/tables/adempiere__ad_note.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_note-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

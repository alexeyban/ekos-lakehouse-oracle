---
title: "TR-505 ADEMPIERE__C_RFQ_TOPICSUBSCRIBER"
order: 904
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c54817
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-505 ADEMPIERE__C_RFQ_TOPICSUBSCRIBER

|  |  |
|---|---|
| ID | TR-505 |
| Input | `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER` (from [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER](../../source/tables/adempiere.c_rfq_topicsubscriber.md)) |
| Output | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER` — [model page](../../target/silver/tables/adempiere__c_rfq_topicsubscriber.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQ_TOPICSUBSCRIBER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQ_TOPICSUBSCRIBER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_RFQ_TOPICSUBSCRIBER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RFQ_TOPIC_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `AD_USER_ID`, `SUBSCRIBEDATE` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1357 | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_RFQ_TOPICSUBSCRIBER_ID`, `C_RFQ_TOPIC_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2201 | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER` has one row per `C_RFQ_TOPICSUBSCRIBER_ID`. | unique: not run |
| CON-4514 | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4515 | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4516 | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4517 | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBER`.`C_RFQ_TOPIC_ID` references ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID". | relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQ_TOPICSUBSCRIBER_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER` — [model page](../../target/silver/tables/adempiere__c_rfq_topicsubscriber.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_rfq_topicsubscriber-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

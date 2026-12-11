---
title: "TR-014 ADEMPIERE__AD_BROADCASTMESSAGE"
order: 413
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.884c4d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-014 ADEMPIERE__AD_BROADCASTMESSAGE

|  |  |
|---|---|
| ID | TR-014 |
| Input | `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE` (from [ADEMPIERE.AD_BROADCASTMESSAGE](../../source/tables/adempiere.ad_broadcastmessage.md)) |
| Output | `silver_ADEMPIERE.AD_BROADCASTMESSAGE` — [model page](../../target/silver/tables/adempiere__ad_broadcastmessage.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_BROADCASTMESSAGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_BROADCASTMESSAGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `LOGACKNOWLEDGE` = computed as `CASE "LOGACKNOWLEDGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPUBLISHED` = computed as `CASE "ISPUBLISHED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `EXPIRED` = computed as `CASE "EXPIRED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `BROADCASTFREQUENCY`, `BROADCASTTYPE`, `EXPIRATION`, `TARGET`, `AD_ROLE_ID`, `AD_USER_ID` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-006 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`BROADCASTFREQUENCY`: accepted_values ['A', 'E', 'J', 'O'] (from application code). | accepted_values ['A', 'E', 'J', 'O']: not run |
| BR-007 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`BROADCASTTYPE`: accepted_values ['I', 'IL', 'L'] (from application code). | accepted_values ['I', 'IL', 'L']: not run |
| BR-008 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`TARGET`: accepted_values ['C', 'E', 'R', 'U'] (from application code). | accepted_values ['C', 'E', 'R', 'U']: not run |
| CON-1713 | `silver_ADEMPIERE.AD_BROADCASTMESSAGE` has one row per `AD_BROADCASTMESSAGE_ID`. | unique: not run |
| CON-2568 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-2569 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2570 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`NOTIFICATION_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-867 | `silver_ADEMPIERE.AD_BROADCASTMESSAGE`: `AD_BROADCASTMESSAGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `BROADCASTFREQUENCY`, `BROADCASTTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LOGACKNOWLEDGE`, `TARGET`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_BROADCASTMESSAGE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_BROADCASTMESSAGE` — [model page](../../target/silver/tables/adempiere__ad_broadcastmessage.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_broadcastmessage-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

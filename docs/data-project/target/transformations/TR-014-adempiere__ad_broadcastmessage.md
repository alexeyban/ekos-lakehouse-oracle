---
title: "TR-014 ADEMPIERE__AD_BROADCASTMESSAGE"
order: 413
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.79a58a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-014 ADEMPIERE__AD_BROADCASTMESSAGE

How `silver_ADEMPIERE.AD_BROADCASTMESSAGE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-014 |
| Input | `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE` (from [ADEMPIERE.AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md)) |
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
| CON-006 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`BROADCASTFREQUENCY`: accepted values `A` Until Acknowledge, `E` Until Expiration, `J` Just Once, `O` Until Expiration or Acknowledge (from application code). | accepted values `A` Until Acknowledge, `E` Until Expiration, `J` Just Once, `O` Until Expiration or Acknowledge: not run |
| CON-007 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`BROADCASTTYPE`: accepted values `I` Immediate, `IL` Immediate + Login, `L` Login (from application code). | accepted values `I` Immediate, `IL` Immediate + Login, `L` Login: not run |
| CON-008 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`TARGET`: accepted values `C` Client, `E` Everybody, `R` Role, `U` User (from application code). | accepted values `C` Client, `E` Everybody, `R` Role, `U` User: not run |
| CON-1408 | `silver_ADEMPIERE.AD_BROADCASTMESSAGE`: `AD_BROADCASTMESSAGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `BROADCASTFREQUENCY`, `BROADCASTTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LOGACKNOWLEDGE`, `TARGET`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2254 | `silver_ADEMPIERE.AD_BROADCASTMESSAGE` has one row per `AD_BROADCASTMESSAGE_ID`. | unique: not run |
| CON-3109 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3110 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3111 | `ADEMPIERE__AD_BROADCASTMESSAGE`.`NOTIFICATION_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_BROADCASTMESSAGE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_BROADCASTMESSAGE` — [model page](../../target/silver/tables/adempiere__ad_broadcastmessage.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_broadcastmessage-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-015 ADEMPIERE__AD_BROADCASTMESSAGE_TRL"
order: 414
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d82ede
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-015 ADEMPIERE__AD_BROADCASTMESSAGE_TRL

|  |  |
|---|---|
| ID | TR-015 |
| Input | `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` (from [ADEMPIERE.AD_BROADCASTMESSAGE_TRL](../../source/tables/adempiere.ad_broadcastmessage_trl.md)) |
| Output | `silver_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` — [model page](../../target/silver/tables/adempiere__ad_broadcastmessage_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_BROADCASTMESSAGE_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_BROADCASTMESSAGE_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_BROADCASTMESSAGE_ID`, `AD_BROADCASTMESSAGE_TRL_UU`, `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `TITLE`, `BROADCASTMESSAGE`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1714 | `silver_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` has one row per `AD_BROADCASTMESSAGE_ID`, `AD_LANGUAGE`. | unique combination (AD_BROADCASTMESSAGE_ID, AD_LANGUAGE): not run |
| CON-2571 | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL`.`AD_BROADCASTMESSAGE_ID` references ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID". | relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID": not run |
| CON-2572 | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2573 | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-2574 | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2575 | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2576 | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-868 | `silver_ADEMPIERE.AD_BROADCASTMESSAGE_TRL`: `AD_BROADCASTMESSAGE_ID`, `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_BROADCASTMESSAGE_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` — [model page](../../target/silver/tables/adempiere__ad_broadcastmessage_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_broadcastmessage_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

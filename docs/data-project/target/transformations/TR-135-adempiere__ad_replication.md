---
title: "TR-135 ADEMPIERE__AD_REPLICATION"
order: 534
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.49fd6a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-135 ADEMPIERE__AD_REPLICATION

|  |  |
|---|---|
| ID | TR-135 |
| Input | `bronze_idem_ADEMPIERE.AD_REPLICATION` (from [ADEMPIERE.AD_REPLICATION](../../source/tables/adempiere.ad_replication.md)) |
| Output | `silver_ADEMPIERE.AD_REPLICATION` — [model page](../../target/silver/tables/adempiere__ad_replication.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REPLICATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REPLICATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REPLICATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISRMIOVERHTTP` = computed as `CASE "ISRMIOVERHTTP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_REPLICATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `HOSTADDRESS`, `HOSTPORT` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1834 | `silver_ADEMPIERE.AD_REPLICATION` has one row per `AD_REPLICATION_ID`. | unique: not run |
| CON-3014 | `ADEMPIERE__AD_REPLICATION`.`AD_REPLICATIONSTRATEGY_ID` references ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID". | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID": not run |
| CON-3015 | `ADEMPIERE__AD_REPLICATION`.`REMOTE_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3016 | `ADEMPIERE__AD_REPLICATION`.`REMOTE_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-988 | `silver_ADEMPIERE.AD_REPLICATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REPLICATIONSTRATEGY_ID`, `AD_REPLICATION_ID`, `CREATED`, `CREATEDBY`, `HOSTADDRESS`, `HOSTPORT`, `ISACTIVE`, `ISRMIOVERHTTP`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REPLICATION_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_REPLICATION` — [model page](../../target/silver/tables/adempiere__ad_replication.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_replication-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

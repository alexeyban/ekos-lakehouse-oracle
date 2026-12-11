---
title: "TR-847 ADEMPIERE__W_MAILMSG_TRL"
order: 1246
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f25103
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-847 ADEMPIERE__W_MAILMSG_TRL

|  |  |
|---|---|
| ID | TR-847 |
| Input | `bronze_idem_ADEMPIERE.W_MAILMSG_TRL` (from [ADEMPIERE.W_MAILMSG_TRL](../../source/tables/adempiere.w_mailmsg_trl.md)) |
| Output | `silver_ADEMPIERE.W_MAILMSG_TRL` — [model page](../../target/silver/tables/adempiere__w_mailmsg_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.W_MAILMSG_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `W_MAILMSG_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `W_MAILMSG_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `W_MAILMSG_ID`, `AD_LANGUAGE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SUBJECT`, `MESSAGE`, `MESSAGE2`, `MESSAGE3` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1697 | `silver_ADEMPIERE.W_MAILMSG_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `MESSAGE`, `SUBJECT`, `UPDATED`, `UPDATEDBY`, `W_MAILMSG_ID` never NULL. | not_null (12 columns): not run 12 |
| CON-2540 | `silver_ADEMPIERE.W_MAILMSG_TRL` has one row per `W_MAILMSG_ID`, `AD_LANGUAGE`. | unique combination (W_MAILMSG_ID, AD_LANGUAGE): not run |
| CON-5931 | `ADEMPIERE__W_MAILMSG_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-5932 | `ADEMPIERE__W_MAILMSG_TRL`.`W_MAILMSG_ID` references ADEMPIERE__W_MAILMSG."W_MAILMSG_ID". | relationships → ADEMPIERE__W_MAILMSG."W_MAILMSG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each W_MAILMSG_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.W_MAILMSG_TRL` — [model page](../../target/silver/tables/adempiere__w_mailmsg_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__w_mailmsg_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

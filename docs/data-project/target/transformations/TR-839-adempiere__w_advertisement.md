---
title: "TR-839 ADEMPIERE__W_ADVERTISEMENT"
order: 1238
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1538a8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-839 ADEMPIERE__W_ADVERTISEMENT

How `silver_ADEMPIERE.W_ADVERTISEMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-839 |
| Input | `bronze_idem_ADEMPIERE.W_ADVERTISEMENT` (from [ADEMPIERE.W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md)) |
| Output | `silver_ADEMPIERE.W_ADVERTISEMENT` — [model page](../../target/silver/tables/adempiere__w_advertisement.md) |
| Type | deduplication, filter |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.W_ADVERTISEMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `W_ADVERTISEMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `W_ADVERTISEMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `W_ADVERTISEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `ISACTIVE`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `ISSELFSERVICE` and 16 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2230 | `silver_ADEMPIERE.W_ADVERTISEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `ISACTIVE`, `ISSELFSERVICE`, `NAME`, `PUBLISHSTATUS`, `UPDATED`, `UPDATEDBY`, `W_ADVERTISEMENT_ID` never NULL. | not_null (12 columns): not run 12 |
| CON-3073 | `silver_ADEMPIERE.W_ADVERTISEMENT` has one row per `W_ADVERTISEMENT_ID`. | unique: not run |
| CON-6456 | `ADEMPIERE__W_ADVERTISEMENT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-6457 | `ADEMPIERE__W_ADVERTISEMENT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-6458 | `ADEMPIERE__W_ADVERTISEMENT`.`W_CLICKCOUNT_ID` references ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID". | relationships → ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID": not run |
| CON-6459 | `ADEMPIERE__W_ADVERTISEMENT`.`W_COUNTERCOUNT_ID` references ADEMPIERE__W_COUNTERCOUNT."W_COUNTERCOUNT_ID". | relationships → ADEMPIERE__W_COUNTERCOUNT."W_COUNTERCOUNT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each W_ADVERTISEMENT_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.W_ADVERTISEMENT` — [model page](../../target/silver/tables/adempiere__w_advertisement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__w_advertisement-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

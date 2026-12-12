---
title: "TR-474 ADEMPIERE__C_PHASE"
order: 873
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4cb527
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-474 ADEMPIERE__C_PHASE

How `silver_ADEMPIERE.C_PHASE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-474 |
| Input | `bronze_idem_ADEMPIERE.C_PHASE` (from [ADEMPIERE.C_PHASE](../../source/data-model/c/c_phase.md)) |
| Output | `silver_ADEMPIERE.C_PHASE` — [model page](../../target/silver/tables/adempiere__c_phase.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PHASE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PHASE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PHASE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SEQNO`, `NAME`, `DESCRIPTION`, `HELP`, `C_PROJECTTYPE_ID`, `STANDARDQTY` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1867 | `silver_ADEMPIERE.C_PHASE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PHASE_ID`, `C_PROJECTTYPE_ID`, `ISACTIVE`, `NAME`, `SEQNO`, `STANDARDQTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2711 | `silver_ADEMPIERE.C_PHASE` has one row per `C_PHASE_ID`. | unique: not run |
| CON-4925 | `ADEMPIERE__C_PHASE`.`C_PROJECTTYPE_ID` references ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID". | relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID": not run |
| CON-4926 | `ADEMPIERE__C_PHASE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PHASE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_PHASE` — [model page](../../target/silver/tables/adempiere__c_phase.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_phase-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

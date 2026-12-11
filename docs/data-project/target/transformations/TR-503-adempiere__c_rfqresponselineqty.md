---
title: "TR-503 ADEMPIERE__C_RFQRESPONSELINEQTY"
order: 902
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e1a1e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-503 ADEMPIERE__C_RFQRESPONSELINEQTY

|  |  |
|---|---|
| ID | TR-503 |
| Input | `bronze_idem_ADEMPIERE.C_RFQRESPONSELINEQTY` (from [ADEMPIERE.C_RFQRESPONSELINEQTY](../../source/tables/adempiere.c_rfqresponselineqty.md)) |
| Output | `silver_ADEMPIERE.C_RFQRESPONSELINEQTY` — [model page](../../target/silver/tables/adempiere__c_rfqresponselineqty.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQRESPONSELINEQTY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQRESPONSELINEQTY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQRESPONSELINEQTY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_RFQRESPONSELINEQTY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RFQRESPONSELINE_ID`, `C_RFQLINEQTY_ID`, `PRICE`, `DISCOUNT`, `RANKING` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1355 | `silver_ADEMPIERE.C_RFQRESPONSELINEQTY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RFQLINEQTY_ID`, `C_RFQRESPONSELINEQTY_ID`, `C_RFQRESPONSELINE_ID`, `ISACTIVE`, `PRICE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2199 | `silver_ADEMPIERE.C_RFQRESPONSELINEQTY` has one row per `C_RFQRESPONSELINEQTY_ID`. | unique: not run |
| CON-4511 | `ADEMPIERE__C_RFQRESPONSELINEQTY`.`C_RFQLINEQTY_ID` references ADEMPIERE__C_RFQLINEQTY."C_RFQLINEQTY_ID". | relationships → ADEMPIERE__C_RFQLINEQTY."C_RFQLINEQTY_ID": not run |
| CON-4512 | `ADEMPIERE__C_RFQRESPONSELINEQTY`.`C_RFQRESPONSELINE_ID` references ADEMPIERE__C_RFQRESPONSELINE."C_RFQRESPONSELINE_ID". | relationships → ADEMPIERE__C_RFQRESPONSELINE."C_RFQRESPONSELINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQRESPONSELINEQTY_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RFQRESPONSELINEQTY` — [model page](../../target/silver/tables/adempiere__c_rfqresponselineqty.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_rfqresponselineqty-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

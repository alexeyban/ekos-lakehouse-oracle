---
title: "TR-498 ADEMPIERE__C_RFQ"
order: 897
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.87c0d7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-498 ADEMPIERE__C_RFQ

How `silver_ADEMPIERE.C_RFQ` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-498 |
| Input | `bronze_idem_ADEMPIERE.C_RFQ` (from [ADEMPIERE.C_RFQ](../../source/data-model/c/c_rfq.md)) |
| Output | `silver_ADEMPIERE.C_RFQ` — [model page](../../target/silver/tables/adempiere__c_rfq.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQ`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQ_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQ_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 8 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISRFQRESPONSEACCEPTED`, `ISQUOTETOTALAMT`, `ISQUOTEALLQTY`, `ISSELFSERVICE`, `ISINVITEDVENDORSONLY`, `PROCESSING`, `PROCESSED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_RFQ_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `C_RFQ_TOPIC_ID`, `C_CURRENCY_ID` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1891 | `silver_ADEMPIERE.C_RFQ`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_RFQ_ID`, `C_RFQ_TOPIC_ID`, `DATERESPONSE`, `DOCUMENTNO`, `ISACTIVE`, `ISINVITEDVENDORSONLY`, `ISQUOTEALLQTY`, `ISQUOTETOTALAMT`, `ISRFQRESPONSEACCEPTED`, `ISSELFSERVICE`, `NAME`, `PROCESSED`, `QUOTETYPE`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-2735 | `silver_ADEMPIERE.C_RFQ` has one row per `C_RFQ_ID`. | unique: not run |
| CON-337 | `ADEMPIERE__C_RFQ`.`QUOTETYPE`: accepted values `A` Quote All Lines, `S` Quote Selected Lines, `T` Quote Total only (from application code). | accepted values `A` Quote All Lines, `S` Quote Selected Lines, `T` Quote Total only: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__C_RFQ`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID" on `AD_USER_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_ORDER_ID`, `C_RFQ_TOPIC_ID`, `SALESREP_ID` (CON-5032 to CON-5038; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQ_ID; rows deleted in the source (tombstones).
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_RFQ` — [model page](../../target/silver/tables/adempiere__c_rfq.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_rfq-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

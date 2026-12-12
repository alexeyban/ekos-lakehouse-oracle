---
title: "TR-501 ADEMPIERE__C_RFQRESPONSE"
order: 900
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.818a4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-501 ADEMPIERE__C_RFQRESPONSE

How `silver_ADEMPIERE.C_RFQRESPONSE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-501 |
| Input | `bronze_idem_ADEMPIERE.C_RFQRESPONSE` (from [ADEMPIERE.C_RFQRESPONSE](../../source/data-model/c/c_rfqresponse.md)) |
| Output | `silver_ADEMPIERE.C_RFQRESPONSE` — [model page](../../target/silver/tables/adempiere__c_rfqresponse.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQRESPONSE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQRESPONSE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQRESPONSE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSELFSERVICE`, `ISCOMPLETE`, `ISSELECTEDWINNER`, `PROCESSING`, `PROCESSED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_RFQRESPONSE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RFQ_ID`, `NAME`, `DESCRIPTION`, `HELP`, `C_BPARTNER_ID` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1894 | `silver_ADEMPIERE.C_RFQRESPONSE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_RFQRESPONSE_ID`, `C_RFQ_ID`, `ISACTIVE`, `ISCOMPLETE`, `ISSELECTEDWINNER`, `ISSELFSERVICE`, `NAME`, `PRICE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2738 | `silver_ADEMPIERE.C_RFQRESPONSE` has one row per `C_RFQRESPONSE_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_RFQRESPONSE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID" on `AD_USER_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_ORDER_ID`, `C_RFQ_ID` (CON-5044 to CON-5049; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQRESPONSE_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RFQRESPONSE` — [model page](../../target/silver/tables/adempiere__c_rfqresponse.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_rfqresponse-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

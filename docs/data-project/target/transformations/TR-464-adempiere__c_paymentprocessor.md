---
title: "TR-464 ADEMPIERE__C_PAYMENTPROCESSOR"
order: 863
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.69a7a1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-464 ADEMPIERE__C_PAYMENTPROCESSOR

How `silver_ADEMPIERE.C_PAYMENTPROCESSOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-464 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENTPROCESSOR` (from [ADEMPIERE.C_PAYMENTPROCESSOR](../../source/data-model/c/c_paymentprocessor.md)) |
| Output | `silver_ADEMPIERE.C_PAYMENTPROCESSOR` — [model page](../../target/silver/tables/adempiere__c_paymentprocessor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYMENTPROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYMENTPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYMENTPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 12 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ACCEPTVISA`, `ACCEPTMC`, `ACCEPTAMEX`, `ACCEPTDINERS`, `ACCEPTDISCOVER`, `ACCEPTCORPORATE`, `ACCEPTCHECK`, `ACCEPTATM`, `REQUIREVV`, `ACCEPTDIRECTDEBIT`, `ACCEPTDIRECTDEPOSIT`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_PAYMENTPROCESSOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_BANKACCOUNT_ID`, `AD_SEQUENCE_ID`, `PAYPROCESSORCLASS` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1857 | `silver_ADEMPIERE.C_PAYMENTPROCESSOR`: `ACCEPTAMEX`, `ACCEPTATM`, `ACCEPTCHECK`, `ACCEPTCORPORATE`, `ACCEPTDINERS`, `ACCEPTDIRECTDEBIT`, `ACCEPTDIRECTDEPOSIT`, `ACCEPTDISCOVER`, `ACCEPTMC`, `ACCEPTVISA`, `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMISSION`, `COSTPERTRX`, `CREATED`, `CREATEDBY`, `C_PAYMENTPROCESSOR_ID`, `ISACTIVE`, `NAME`, `REQUIREVV`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2701 | `silver_ADEMPIERE.C_PAYMENTPROCESSOR` has one row per `C_PAYMENTPROCESSOR_ID`. | unique: not run |
| CON-305 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`TRXTYPE`: accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void (from application code). | accepted values `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, `F` Voice Authorization, `S` Sales, `V` Void: not run |
| CON-4887 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`AD_SEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |
| CON-4888 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4889 | `ADEMPIERE__C_PAYMENTPROCESSOR`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYMENTPROCESSOR_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENTPROCESSOR` — [model page](../../target/silver/tables/adempiere__c_paymentprocessor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_paymentprocessor-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

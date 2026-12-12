---
title: "TR-828 ADEMPIERE__U_POSTERMINAL"
order: 1227
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.75579d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-828 ADEMPIERE__U_POSTERMINAL

How `silver_ADEMPIERE.U_POSTERMINAL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-828 |
| Input | `bronze_idem_ADEMPIERE.U_POSTERMINAL` (from [ADEMPIERE.U_POSTERMINAL](../../source/data-model/u/u_posterminal.md)) |
| Output | `silver_ADEMPIERE.U_POSTERMINAL` — [model page](../../target/silver/tables/adempiere__u_posterminal.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.U_POSTERMINAL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `U_POSTERMINAL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `U_POSTERMINAL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `AUTOLOCK` = computed as `CASE "AUTOLOCK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `LOCKED` = computed as `CASE "LOCKED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CARD_BANKACCOUNT_ID`, `CARDTRANSFERBANKACCOUNT_ID`, `CARDTRANSFERCASHBOOK_ID`, `CARDTRANSFERTYPE`, `CASHBOOKTRANSFERTYPE`, `CASHTRANSFERBANKACCOUNT_ID`, `CASHTRANSFERCASHBOOK_ID`, `C_CASHBOOK_ID`, `C_CASHBPARTNER_ID`, `CHECK_BANKACCOUNT_ID` and 22 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2219 | `silver_ADEMPIERE.U_POSTERMINAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTOLOCK`, `CASHBOOKTRANSFERTYPE`, `CREATED`, `CREATEDBY`, `C_CASHBOOK_ID`, `C_CASHBPARTNER_ID`, `UPDATED`, `U_POSTERMINAL_ID` never NULL. | not_null (10 columns): not run 10 |
| CON-3062 | `silver_ADEMPIERE.U_POSTERMINAL` has one row per `U_POSTERMINAL_ID`. | unique: not run |
| CON-538 | `ADEMPIERE__U_POSTERMINAL`.`CARDTRANSFERTYPE`: accepted values `B` Bank Account, `C` CashBook (from application code). | accepted values `B` Bank Account, `C` CashBook: not run |
| CON-539 | `ADEMPIERE__U_POSTERMINAL`.`CASHBOOKTRANSFERTYPE`: accepted values `B` Bank Account, `C` CashBook (from application code). | accepted values `B` Bank Account, `C` CashBook: not run |
| CON-540 | `ADEMPIERE__U_POSTERMINAL`.`CHECKTRANSFERTYPE`: accepted values `B` Bank Account, `C` CashBook (from application code). | accepted values `B` Bank Account, `C` CashBook: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__U_POSTERMINAL`.`CARDTRANSFERBANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" on `CARDTRANSFERBANKACCOUNT_ID`, `CARDTRANSFERCASHBOOK_ID`, `CARD_BANKACCOUNT_ID`, `CASHTRANSFERBANKACCOUNT_ID`, `CASHTRANSFERCASHBOOK_ID`, `CHECKTRANSFERBANKACCOUNT_ID`, `CHECKTRANSFERCASHBOOK_ID`, `CHECK_BANKACCOUNT_ID`, `C_CASHBOOK_ID`, `C_CASHBPARTNER_ID`, `C_TEMPLATEBPARTNER_ID`, `M_WAREHOUSE_ID`, `PO_PRICELIST_ID`, `SALESREP_ID`, `SO_PRICELIST_ID` (CON-6425 to CON-6439; tests: not run 15).

## Error handling

- Rows dropped, not kept anywhere: older versions of each U_POSTERMINAL_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.U_POSTERMINAL` — [model page](../../target/silver/tables/adempiere__u_posterminal.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__u_posterminal-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

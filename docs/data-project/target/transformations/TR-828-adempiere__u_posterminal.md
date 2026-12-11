---
title: "TR-828 ADEMPIERE__U_POSTERMINAL"
order: 1227
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d84af1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-828 ADEMPIERE__U_POSTERMINAL

|  |  |
|---|---|
| ID | TR-828 |
| Input | `bronze_idem_ADEMPIERE.U_POSTERMINAL` (from [ADEMPIERE.U_POSTERMINAL](../../source/tables/adempiere.u_posterminal.md)) |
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
| BR-538 | `ADEMPIERE__U_POSTERMINAL`.`CARDTRANSFERTYPE`: accepted_values ['B', 'C'] (from application code). | accepted_values ['B', 'C']: not run |
| BR-539 | `ADEMPIERE__U_POSTERMINAL`.`CASHBOOKTRANSFERTYPE`: accepted_values ['B', 'C'] (from application code). | accepted_values ['B', 'C']: not run |
| BR-540 | `ADEMPIERE__U_POSTERMINAL`.`CHECKTRANSFERTYPE`: accepted_values ['B', 'C'] (from application code). | accepted_values ['B', 'C']: not run |
| CON-1678 | `silver_ADEMPIERE.U_POSTERMINAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AUTOLOCK`, `CASHBOOKTRANSFERTYPE`, `CREATED`, `CREATEDBY`, `C_CASHBOOK_ID`, `C_CASHBPARTNER_ID`, `UPDATED`, `U_POSTERMINAL_ID` never NULL. | not_null (10 columns): not run 10 |
| CON-2521 | `silver_ADEMPIERE.U_POSTERMINAL` has one row per `U_POSTERMINAL_ID`. | unique: not run |
| CON-5884 | `ADEMPIERE__U_POSTERMINAL`.`CARDTRANSFERBANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-5885 | `ADEMPIERE__U_POSTERMINAL`.`CARDTRANSFERCASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-5886 | `ADEMPIERE__U_POSTERMINAL`.`CARD_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-5887 | `ADEMPIERE__U_POSTERMINAL`.`CASHTRANSFERBANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-5888 | `ADEMPIERE__U_POSTERMINAL`.`CASHTRANSFERCASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-5889 | `ADEMPIERE__U_POSTERMINAL`.`CHECKTRANSFERBANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-5890 | `ADEMPIERE__U_POSTERMINAL`.`CHECKTRANSFERCASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-5891 | `ADEMPIERE__U_POSTERMINAL`.`CHECK_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-5892 | `ADEMPIERE__U_POSTERMINAL`.`C_CASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-5893 | `ADEMPIERE__U_POSTERMINAL`.`C_CASHBPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5894 | `ADEMPIERE__U_POSTERMINAL`.`C_TEMPLATEBPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5895 | `ADEMPIERE__U_POSTERMINAL`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5896 | `ADEMPIERE__U_POSTERMINAL`.`PO_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-5897 | `ADEMPIERE__U_POSTERMINAL`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5898 | `ADEMPIERE__U_POSTERMINAL`.`SO_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each U_POSTERMINAL_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.U_POSTERMINAL` — [model page](../../target/silver/tables/adempiere__u_posterminal.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__u_posterminal-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

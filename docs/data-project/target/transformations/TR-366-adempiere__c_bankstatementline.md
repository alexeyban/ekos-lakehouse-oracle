---
title: "TR-366 ADEMPIERE__C_BANKSTATEMENTLINE"
order: 765
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.aef41d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-366 ADEMPIERE__C_BANKSTATEMENTLINE

|  |  |
|---|---|
| ID | TR-366 |
| Input | `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLINE` (from [ADEMPIERE.C_BANKSTATEMENTLINE](../../source/tables/adempiere.c_bankstatementline.md)) |
| Output | `silver_ADEMPIERE.C_BANKSTATEMENTLINE` — [model page](../../target/silver/tables/adempiere__c_bankstatementline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISREVERSAL` = computed as `CASE "ISREVERSAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `C_BANKSTATEMENTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BANKSTATEMENT_ID`, `LINE`, `DESCRIPTION`, `C_PAYMENT_ID`, `VALUTADATE` and 27 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1218 | `silver_ADEMPIERE.C_BANKSTATEMENTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARGEAMT`, `CREATED`, `CREATEDBY`, `C_BANKSTATEMENTLINE_ID`, `C_BANKSTATEMENT_ID`, `C_CURRENCY_ID`, `DATEACCT`, `INTERESTAMT`, `ISACTIVE`, `ISMANUAL`, `ISREVERSAL`, `LINE`, `PROCESSED`, `STATEMENTLINEDATE`, `STMTAMT`, `TRXAMT`, `UPDATED`, `UPDATEDBY`, `VALUTADATE` never NULL. | not_null (21 columns): not run 21 |
| CON-2062 | `silver_ADEMPIERE.C_BANKSTATEMENTLINE` has one row per `C_BANKSTATEMENTLINE_ID`. | unique: not run |
| CON-3851 | `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_BANKSTATEMENT_ID` references ADEMPIERE__C_BANKSTATEMENT."C_BANKSTATEMENT_ID". | relationships → ADEMPIERE__C_BANKSTATEMENT."C_BANKSTATEMENT_ID": not run |
| CON-3852 | `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3853 | `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-3854 | `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3855 | `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_DEPOSITBATCH_ID` references ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID". | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID": not run |
| CON-3856 | `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-3857 | `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BANKSTATEMENTLINE` — [model page](../../target/silver/tables/adempiere__c_bankstatementline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bankstatementline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

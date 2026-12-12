---
title: "TR-366 ADEMPIERE__C_BANKSTATEMENTLINE"
order: 765
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e341e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-366 ADEMPIERE__C_BANKSTATEMENTLINE

How `silver_ADEMPIERE.C_BANKSTATEMENTLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-366 |
| Input | `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLINE` (from [ADEMPIERE.C_BANKSTATEMENTLINE](../../source/data-model/c/c_bankstatementline.md)) |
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
| CON-1759 | `silver_ADEMPIERE.C_BANKSTATEMENTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARGEAMT`, `CREATED`, `CREATEDBY`, `C_BANKSTATEMENTLINE_ID`, `C_BANKSTATEMENT_ID`, `C_CURRENCY_ID`, `DATEACCT`, `INTERESTAMT`, `ISACTIVE`, `ISMANUAL`, `ISREVERSAL`, `LINE`, `PROCESSED`, `STATEMENTLINEDATE`, `STMTAMT`, `TRXAMT`, `UPDATED`, `UPDATEDBY`, `VALUTADATE` never NULL. | not_null (21 columns): not run 21 |
| CON-2603 | `silver_ADEMPIERE.C_BANKSTATEMENTLINE` has one row per `C_BANKSTATEMENTLINE_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__C_BANKSTATEMENTLINE`.`C_BANKSTATEMENT_ID` references ADEMPIERE__C_BANKSTATEMENT."C_BANKSTATEMENT_ID" on `C_BANKSTATEMENT_ID`, `C_BPARTNER_ID`, `C_CHARGE_ID`, `C_CURRENCY_ID`, `C_DEPOSITBATCH_ID`, `C_INVOICE_ID`, `C_PAYMENT_ID` (CON-4392 to CON-4398; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BANKSTATEMENTLINE` — [model page](../../target/silver/tables/adempiere__c_bankstatementline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bankstatementline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

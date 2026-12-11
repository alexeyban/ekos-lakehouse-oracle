---
title: "TR-562 ADEMPIERE__GL_JOURNAL"
order: 961
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7e5f6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-562 ADEMPIERE__GL_JOURNAL

|  |  |
|---|---|
| ID | TR-562 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNAL` (from [ADEMPIERE.GL_JOURNAL](../../source/tables/adempiere.gl_journal.md)) |
| Output | `silver_ADEMPIERE.GL_JOURNAL` — [model page](../../target/silver/tables/adempiere__gl_journal.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_JOURNAL`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `GL_JOURNAL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_ACCTSCHEMA_ID`, `C_DOCTYPE_ID`, `DOCUMENTNO`, `DOCSTATUS`, `DOCACTION` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-356 | `ADEMPIERE__GL_JOURNAL`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-357 | `ADEMPIERE__GL_JOURNAL`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-358 | `ADEMPIERE__GL_JOURNAL`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1413 | `silver_ADEMPIERE.GL_JOURNAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `CURRENCYRATE`, `C_ACCTSCHEMA_ID`, `C_CONVERSIONTYPE_ID`, `C_DOCTYPE_ID`, `C_PERIOD_ID`, `DATEACCT`, `DATEDOC`, `DESCRIPTION`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `GL_CATEGORY_ID`, `GL_JOURNAL_ID`, `ISACTIVE`, `ISAPPROVED`, `ISPRINTED`, `POSTED`, `POSTINGTYPE`, `TOTALCR`, `TOTALDR`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (26 columns): not run 26 |
| CON-2256 | `silver_ADEMPIERE.GL_JOURNAL` has one row per `GL_JOURNAL_ID`. | unique: not run |
| CON-4762 | `ADEMPIERE__GL_JOURNAL`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4763 | `ADEMPIERE__GL_JOURNAL`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-4764 | `ADEMPIERE__GL_JOURNAL`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4765 | `ADEMPIERE__GL_JOURNAL`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4766 | `ADEMPIERE__GL_JOURNAL`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-4767 | `ADEMPIERE__GL_JOURNAL`.`GL_BUDGET_ID` references ADEMPIERE__GL_BUDGET."GL_BUDGET_ID". | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID": not run |
| CON-4768 | `ADEMPIERE__GL_JOURNAL`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |
| CON-4769 | `ADEMPIERE__GL_JOURNAL`.`GL_JOURNALBATCH_ID` references ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID". | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID": not run |
| CON-4770 | `ADEMPIERE__GL_JOURNAL`.`REVERSAL_ID` references ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID". | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID": not run |

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_JOURNAL` — [model page](../../target/silver/tables/adempiere__gl_journal.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__gl_journal-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

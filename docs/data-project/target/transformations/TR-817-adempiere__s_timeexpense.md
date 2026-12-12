---
title: "TR-817 ADEMPIERE__S_TIMEEXPENSE"
order: 1216
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.029bd3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-817 ADEMPIERE__S_TIMEEXPENSE

How `silver_ADEMPIERE.S_TIMEEXPENSE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-817 |
| Input | `bronze_idem_ADEMPIERE.S_TIMEEXPENSE` (from [ADEMPIERE.S_TIMEEXPENSE](../../source/data-model/s/s_timeexpense.md)) |
| Output | `silver_ADEMPIERE.S_TIMEEXPENSE` — [model page](../../target/silver/tables/adempiere__s_timeexpense.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_TIMEEXPENSE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `S_TIMEEXPENSE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `C_BPARTNER_ID`, `DATEREPORT`, `DESCRIPTION`, `M_PRICELIST_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2208 | `silver_ADEMPIERE.S_TIMEEXPENSE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `DATEREPORT`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `M_PRICELIST_ID`, `M_WAREHOUSE_ID`, `PROCESSED`, `S_TIMEEXPENSE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-3051 | `silver_ADEMPIERE.S_TIMEEXPENSE` has one row per `S_TIMEEXPENSE_ID`. | unique: not run |
| CON-529 | `ADEMPIERE__S_TIMEEXPENSE`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-530 | `ADEMPIERE__S_TIMEEXPENSE`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-6383 | `ADEMPIERE__S_TIMEEXPENSE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-6384 | `ADEMPIERE__S_TIMEEXPENSE`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-6385 | `ADEMPIERE__S_TIMEEXPENSE`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.S_TIMEEXPENSE` — [model page](../../target/silver/tables/adempiere__s_timeexpense.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__s_timeexpense-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

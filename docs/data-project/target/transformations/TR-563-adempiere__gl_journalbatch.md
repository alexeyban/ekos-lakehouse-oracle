---
title: "TR-563 ADEMPIERE__GL_JOURNALBATCH"
order: 962
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.193fd0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-563 ADEMPIERE__GL_JOURNALBATCH

How `silver_ADEMPIERE.GL_JOURNALBATCH` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-563 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNALBATCH` (from [ADEMPIERE.GL_JOURNALBATCH](../../source/data-model/gl/gl_journalbatch.md)) |
| Output | `silver_ADEMPIERE.GL_JOURNALBATCH` — [model page](../../target/silver/tables/adempiere__gl_journalbatch.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_JOURNALBATCH`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `GL_JOURNALBATCH_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DESCRIPTION`, `POSTINGTYPE`, `GL_CATEGORY_ID`, `DATEDOC` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1955 | `silver_ADEMPIERE.GL_JOURNALBATCH`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DESCRIPTION`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `GL_JOURNALBATCH_ID`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `TOTALCR`, `TOTALDR`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2798 | `silver_ADEMPIERE.GL_JOURNALBATCH` has one row per `GL_JOURNALBATCH_ID`. | unique: not run |
| CON-359 | `ADEMPIERE__GL_JOURNALBATCH`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-360 | `ADEMPIERE__GL_JOURNALBATCH`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-361 | `ADEMPIERE__GL_JOURNALBATCH`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-5312 | `ADEMPIERE__GL_JOURNALBATCH`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5313 | `ADEMPIERE__GL_JOURNALBATCH`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5314 | `ADEMPIERE__GL_JOURNALBATCH`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-5315 | `ADEMPIERE__GL_JOURNALBATCH`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |
| CON-5316 | `ADEMPIERE__GL_JOURNALBATCH`.`REVERSAL_ID` references ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID". | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID": not run |

## Error handling

- No row is dropped by a filter.
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_JOURNALBATCH` — [model page](../../target/silver/tables/adempiere__gl_journalbatch.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_journalbatch-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

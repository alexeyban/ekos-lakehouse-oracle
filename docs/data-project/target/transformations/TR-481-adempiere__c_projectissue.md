---
title: "TR-481 ADEMPIERE__C_PROJECTISSUE"
order: 880
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2e3b56
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-481 ADEMPIERE__C_PROJECTISSUE

How `silver_ADEMPIERE.C_PROJECTISSUE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-481 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTISSUE` (from [ADEMPIERE.C_PROJECTISSUE](../../source/data-model/c/c_projectissue.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTISSUE` — [model page](../../target/silver/tables/adempiere__c_projectissue.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTISSUE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PROJECTISSUE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PROJECTISSUE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `C_PROJECTISSUE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PROJECT_ID`, `LINE`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1874 | `silver_ADEMPIERE.C_PROJECTISSUE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PROJECTISSUE_ID`, `C_PROJECT_ID`, `DOCACTION`, `DOCSTATUS`, `ISACTIVE`, `ISAPPROVED`, `LINE`, `MOVEMENTDATE`, `MOVEMENTQTY`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-2718 | `silver_ADEMPIERE.C_PROJECTISSUE` has one row per `C_PROJECTISSUE_ID`. | unique: not run |
| CON-328 | `ADEMPIERE__C_PROJECTISSUE`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-329 | `ADEMPIERE__C_PROJECTISSUE`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__C_PROJECTISSUE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID" on `C_PROJECT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUTLINE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `REVERSAL_ID`, `S_TIMEEXPENSELINE_ID` (CON-4964 to CON-4970; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PROJECTISSUE_ID; rows deleted in the source (tombstones).
- 27 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECTISSUE` — [model page](../../target/silver/tables/adempiere__c_projectissue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_projectissue-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

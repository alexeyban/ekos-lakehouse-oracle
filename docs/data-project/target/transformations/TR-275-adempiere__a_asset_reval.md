---
title: "TR-275 ADEMPIERE__A_ASSET_REVAL"
order: 674
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9083e0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-275 ADEMPIERE__A_ASSET_REVAL

How `silver_ADEMPIERE.A_ASSET_REVAL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-275 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_REVAL` (from [ADEMPIERE.A_ASSET_REVAL](../../source/data-model/a/a_asset_reval.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_REVAL` — [model page](../../target/silver/tables/adempiere__a_asset_reval.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_REVAL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_REVAL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_REVAL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `A_ASSET_REVAL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DATEDOC`, `DOCSTATUS`, `DOCUMENTNO`, `POSTINGTYPE`, `UPDATED` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1669 | `silver_ADEMPIERE.A_ASSET_REVAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_COST_CHANGE`, `A_ASSET_ID`, `A_ASSET_REVAL_ID`, `A_CHANGE_ACUMULATED_DEPR`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-192 | `ADEMPIERE__A_ASSET_REVAL`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-193 | `ADEMPIERE__A_ASSET_REVAL`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-194 | `ADEMPIERE__A_ASSET_REVAL`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2514 | `silver_ADEMPIERE.A_ASSET_REVAL` has one row per `A_ASSET_REVAL_ID`. | unique: not run |
| CON-4080 | `ADEMPIERE__A_ASSET_REVAL`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_REVAL_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_REVAL` — [model page](../../target/silver/tables/adempiere__a_asset_reval.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_reval-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

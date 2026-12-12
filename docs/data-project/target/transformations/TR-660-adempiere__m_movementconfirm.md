---
title: "TR-660 ADEMPIERE__M_MOVEMENTCONFIRM"
order: 1059
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.31c7fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-660 ADEMPIERE__M_MOVEMENTCONFIRM

How `silver_ADEMPIERE.M_MOVEMENTCONFIRM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-660 |
| Input | `bronze_idem_ADEMPIERE.M_MOVEMENTCONFIRM` (from [ADEMPIERE.M_MOVEMENTCONFIRM](../../source/data-model/m/m_movementconfirm.md)) |
| Output | `silver_ADEMPIERE.M_MOVEMENTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_movementconfirm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MOVEMENTCONFIRM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_MOVEMENTCONFIRM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_MOVEMENTCONFIRM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `M_MOVEMENTCONFIRM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_MOVEMENT_ID`, `DESCRIPTION`, `APPROVALAMT`, `DOCACTION`, `DOCSTATUS` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2051 | `silver_ADEMPIERE.M_MOVEMENTCONFIRM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `M_MOVEMENTCONFIRM_ID`, `M_MOVEMENT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2894 | `silver_ADEMPIERE.M_MOVEMENTCONFIRM` has one row per `M_MOVEMENTCONFIRM_ID`. | unique: not run |
| CON-414 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-415 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-5696 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`M_INVENTORY_ID` references ADEMPIERE__M_INVENTORY."M_INVENTORY_ID". | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID": not run |
| CON-5697 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`M_MOVEMENT_ID` references ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID". | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_MOVEMENTCONFIRM_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_MOVEMENTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_movementconfirm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_movementconfirm-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-676 ADEMPIERE__M_PRODUCTION"
order: 1075
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2418fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-676 ADEMPIERE__M_PRODUCTION

How `silver_ADEMPIERE.M_PRODUCTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-676 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCTION` (from [ADEMPIERE.M_PRODUCTION](../../source/data-model/m/m_production.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCTION` — [model page](../../target/silver/tables/adempiere__m_production.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISCREATED`, `POSTED`, `PROCESSED`, `PROCESSING`, `ISCOMPLETE`, `ISUSEPRODUCTIONPLAN`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRODUCTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `MOVEMENTDATE`, `AD_ORGTRX_ID`, `C_PROJECT_ID` and 22 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2067 | `silver_ADEMPIERE.M_PRODUCTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISCREATED`, `ISUSEPRODUCTIONPLAN`, `MOVEMENTDATE`, `M_LOCATOR_ID`, `M_PRODUCTION_ID`, `M_PRODUCT_ID`, `POSTED`, `PROCESSED`, `PRODUCTIONQTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2910 | `silver_ADEMPIERE.M_PRODUCTION` has one row per `M_PRODUCTION_ID`. | unique: not run |
| CON-422 | `ADEMPIERE__M_PRODUCTION`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-423 | `ADEMPIERE__M_PRODUCTION`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |

- **17 foreign key rules** of one kind, like `ADEMPIERE__M_PRODUCTION`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_DOCTYPE_ID`, `C_ORDERLINE_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `M_INOUTLINE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `PP_PRODUCT_BOM_ID`, `REVERSAL_ID`, `USER1_ID`, `USER2_ID` (CON-5768 to CON-5784; tests: not run 17).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCTION_ID; rows deleted in the source (tombstones).
- 38 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_PRODUCTION` — [model page](../../target/silver/tables/adempiere__m_production.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_production-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

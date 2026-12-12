---
title: "TR-391 ADEMPIERE__C_CASHPLANLINE"
order: 790
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4154ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-391 ADEMPIERE__C_CASHPLANLINE

How `silver_ADEMPIERE.C_CASHPLANLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-391 |
| Input | `bronze_idem_ADEMPIERE.C_CASHPLANLINE` (from [ADEMPIERE.C_CASHPLANLINE](../../source/data-model/c/c_cashplanline.md)) |
| Output | `silver_ADEMPIERE.C_CASHPLANLINE` — [model page](../../target/silver/tables/adempiere__c_cashplanline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CASHPLANLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CASHPLANLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CASHPLANLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_CASHPLAN_ID`, `C_CASHPLANLINE_ID`, `C_CHARGE_ID`, `C_PROJECT_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1784 | `silver_ADEMPIERE.C_CASHPLANLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CASHPLANLINE_ID`, `C_CASHPLAN_ID`, `DATETRX`, `ISACTIVE`, `LINE`, `PROCESSED`, `QTYENTERED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2628 | `silver_ADEMPIERE.C_CASHPLANLINE` has one row per `C_CASHPLANLINE_ID`. | unique: not run |

- **12 foreign key rules** of one kind, like `ADEMPIERE__C_CASHPLANLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_CASHPLAN_ID`, `C_CHARGE_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `M_PRODUCT_ID`, `USER1_ID`, `USER2_ID` (CON-4527 to CON-4538; tests: not run 12).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CASHPLANLINE_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CASHPLANLINE` — [model page](../../target/silver/tables/adempiere__c_cashplanline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_cashplanline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

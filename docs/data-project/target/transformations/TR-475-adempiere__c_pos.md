---
title: "TR-475 ADEMPIERE__C_POS"
order: 874
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.608ff8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-475 ADEMPIERE__C_POS

How `silver_ADEMPIERE.C_POS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-475 |
| Input | `bronze_idem_ADEMPIERE.C_POS` (from [ADEMPIERE.C_POS](../../source/data-model/c/c_pos.md)) |
| Output | `silver_ADEMPIERE.C_POS` — [model page](../../target/silver/tables/adempiere__c_pos.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_POS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_POS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_POS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMODIFYPRICE` = computed as `CASE "ISMODIFYPRICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_POS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `SALESREP_ID`, `M_PRICELIST_ID` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1868 | `silver_ADEMPIERE.C_POS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_POS_ID`, `ISACTIVE`, `ISMODIFYPRICE`, `M_PRICELIST_ID`, `M_WAREHOUSE_ID`, `NAME`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2712 | `silver_ADEMPIERE.C_POS` has one row per `C_POS_ID`. | unique: not run |

- **10 foreign key rules** of one kind, like `ADEMPIERE__C_POS`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" on `C_BANKACCOUNT_ID`, `C_BPARTNERCASHTRX_ID`, `C_CASHBOOK_ID`, `C_DOCTYPE_ID`, `C_POSKEYLAYOUT_ID`, `M_PRICELIST_ID`, `M_WAREHOUSE_ID`, `OSK_KEYLAYOUT_ID`, `OSNP_KEYLAYOUT_ID`, `SALESREP_ID` (CON-4927 to CON-4936; tests: not run 10).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_POS_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_POS` — [model page](../../target/silver/tables/adempiere__c_pos.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_pos-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

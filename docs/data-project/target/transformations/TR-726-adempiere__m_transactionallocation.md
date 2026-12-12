---
title: "TR-726 ADEMPIERE__M_TRANSACTIONALLOCATION"
order: 1125
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ab19e7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-726 ADEMPIERE__M_TRANSACTIONALLOCATION

How `silver_ADEMPIERE.M_TRANSACTIONALLOCATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-726 |
| Input | `bronze_idem_ADEMPIERE.M_TRANSACTIONALLOCATION` (from [ADEMPIERE.M_TRANSACTIONALLOCATION](../../source/data-model/m/m_transactionallocation.md)) |
| Output | `silver_ADEMPIERE.M_TRANSACTIONALLOCATION` — [model page](../../target/silver/tables/adempiere__m_transactionallocation.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_TRANSACTIONALLOCATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_TRANSACTION_ID`, `ALLOCATIONSTRATEGYTYPE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_TRANSACTION_ID`, `ALLOCATIONSTRATEGYTYPE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISALLOCATED` = computed as `CASE "ISALLOCATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_TRANSACTION_ID`, `ALLOCATIONSTRATEGYTYPE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `QTY`, `M_INOUTLINE_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2117 | `silver_ADEMPIERE.M_TRANSACTIONALLOCATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ALLOCATIONSTRATEGYTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISALLOCATED`, `ISMANUAL`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCT_ID`, `M_TRANSACTION_ID`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2960 | `silver_ADEMPIERE.M_TRANSACTIONALLOCATION` has one row per `M_TRANSACTION_ID`, `ALLOCATIONSTRATEGYTYPE`. | unique combination (M_TRANSACTION_ID, ALLOCATIONSTRATEGYTYPE): not run |
| CON-446 | `ADEMPIERE__M_TRANSACTIONALLOCATION`.`ALLOCATIONSTRATEGYTYPE`: accepted values `F` FiFo, `L` LiFo (from application code). | accepted values `F` FiFo, `L` LiFo: not run |

- **10 foreign key rules** of one kind, like `ADEMPIERE__M_TRANSACTIONALLOCATION`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" on `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUTLINE_ID`, `M_INVENTORYLINE_ID`, `M_PRODUCTIONLINE_ID`, `M_PRODUCT_ID`, `M_TRANSACTION_ID`, `OUT_M_INOUTLINE_ID`, `OUT_M_INVENTORYLINE_ID`, `OUT_M_PRODUCTIONLINE_ID`, `OUT_M_TRANSACTION_ID` (CON-5989 to CON-5998; tests: not run 10).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_TRANSACTION_ID, ALLOCATIONSTRATEGYTYPE; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_TRANSACTIONALLOCATION` — [model page](../../target/silver/tables/adempiere__m_transactionallocation.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_transactionallocation-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

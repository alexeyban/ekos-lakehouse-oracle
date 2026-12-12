---
title: "TR-725 ADEMPIERE__M_TRANSACTION"
order: 1124
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e78a2c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-725 ADEMPIERE__M_TRANSACTION

How `silver_ADEMPIERE.M_TRANSACTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-725 |
| Input | `bronze_idem_ADEMPIERE.M_TRANSACTION` (from [ADEMPIERE.M_TRANSACTION](../../source/data-model/m/m_transaction.md)) |
| Output | `silver_ADEMPIERE.M_TRANSACTION` — [model page](../../target/silver/tables/adempiere__m_transaction.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_TRANSACTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_TRANSACTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_TRANSACTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_TRANSACTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `MOVEMENTTYPE`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `MOVEMENTDATE`, `MOVEMENTQTY` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2116 | `silver_ADEMPIERE.M_TRANSACTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MOVEMENTDATE`, `MOVEMENTQTY`, `MOVEMENTTYPE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_TRANSACTION_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2959 | `silver_ADEMPIERE.M_TRANSACTION` has one row per `M_TRANSACTION_ID`. | unique: not run |
| CON-445 | `ADEMPIERE__M_TRANSACTION`.`MOVEMENTTYPE`: accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order - (from application code). | accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order -: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__M_TRANSACTION`.`C_PROJECTISSUE_ID` references ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" on `C_PROJECTISSUE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUTLINE_ID`, `M_INVENTORYLINE_ID`, `M_LOCATOR_ID`, `M_MOVEMENTLINE_ID`, `M_PRODUCTIONLINE_ID`, `M_PRODUCT_ID`, `PP_COST_COLLECTOR_ID` (CON-5980 to CON-5988; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_TRANSACTION_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_TRANSACTION` — [model page](../../target/silver/tables/adempiere__m_transaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_transaction-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

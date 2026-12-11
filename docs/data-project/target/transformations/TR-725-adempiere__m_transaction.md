---
title: "TR-725 ADEMPIERE__M_TRANSACTION"
order: 1124
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6a9f86
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-725 ADEMPIERE__M_TRANSACTION

|  |  |
|---|---|
| ID | TR-725 |
| Input | `bronze_idem_ADEMPIERE.M_TRANSACTION` (from [ADEMPIERE.M_TRANSACTION](../../source/tables/adempiere.m_transaction.md)) |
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
| BR-445 | `ADEMPIERE__M_TRANSACTION`.`MOVEMENTTYPE`: accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-'] (from application code). | accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-']: not run |
| CON-1575 | `silver_ADEMPIERE.M_TRANSACTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MOVEMENTDATE`, `MOVEMENTQTY`, `MOVEMENTTYPE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_TRANSACTION_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2418 | `silver_ADEMPIERE.M_TRANSACTION` has one row per `M_TRANSACTION_ID`. | unique: not run |
| CON-5439 | `ADEMPIERE__M_TRANSACTION`.`C_PROJECTISSUE_ID` references ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID". | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID": not run |
| CON-5440 | `ADEMPIERE__M_TRANSACTION`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5441 | `ADEMPIERE__M_TRANSACTION`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5442 | `ADEMPIERE__M_TRANSACTION`.`M_INVENTORYLINE_ID` references ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID". | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID": not run |
| CON-5443 | `ADEMPIERE__M_TRANSACTION`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5444 | `ADEMPIERE__M_TRANSACTION`.`M_MOVEMENTLINE_ID` references ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID". | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID": not run |
| CON-5445 | `ADEMPIERE__M_TRANSACTION`.`M_PRODUCTIONLINE_ID` references ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID". | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID": not run |
| CON-5446 | `ADEMPIERE__M_TRANSACTION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5447 | `ADEMPIERE__M_TRANSACTION`.`PP_COST_COLLECTOR_ID` references ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID". | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_TRANSACTION_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_TRANSACTION` — [model page](../../target/silver/tables/adempiere__m_transaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_transaction-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

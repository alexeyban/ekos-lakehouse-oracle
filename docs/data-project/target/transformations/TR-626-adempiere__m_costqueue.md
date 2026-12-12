---
title: "TR-626 ADEMPIERE__M_COSTQUEUE"
order: 1025
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e76c38
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-626 ADEMPIERE__M_COSTQUEUE

How `silver_ADEMPIERE.M_COSTQUEUE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-626 |
| Input | `bronze_idem_ADEMPIERE.M_COSTQUEUE` (from [ADEMPIERE.M_COSTQUEUE](../../source/data-model/m/m_costqueue.md)) |
| Output | `silver_ADEMPIERE.M_COSTQUEUE` — [model page](../../target/silver/tables/adempiere__m_costqueue.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COSTQUEUE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_COSTQUEUE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_COSTQUEUE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_COSTQUEUE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2017 | `silver_ADEMPIERE.M_COSTQUEUE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `CURRENTCOSTPRICE`, `CURRENTQTY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID`, `M_COSTQUEUE_ID`, `M_COSTTYPE_ID`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2860 | `silver_ADEMPIERE.M_COSTQUEUE` has one row per `M_COSTQUEUE_ID`. | unique: not run |
| CON-5529 | `ADEMPIERE__M_COSTQUEUE`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-5530 | `ADEMPIERE__M_COSTQUEUE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5531 | `ADEMPIERE__M_COSTQUEUE`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |
| CON-5532 | `ADEMPIERE__M_COSTQUEUE`.`M_COSTTYPE_ID` references ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID". | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID": not run |
| CON-5533 | `ADEMPIERE__M_COSTQUEUE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_COSTQUEUE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_COSTQUEUE` — [model page](../../target/silver/tables/adempiere__m_costqueue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_costqueue-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

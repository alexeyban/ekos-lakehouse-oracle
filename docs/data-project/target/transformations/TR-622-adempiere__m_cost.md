---
title: "TR-622 ADEMPIERE__M_COST"
order: 1021
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3e8969
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-622 ADEMPIERE__M_COST

How `silver_ADEMPIERE.M_COST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-622 |
| Input | `bronze_idem_ADEMPIERE.M_COST` (from [ADEMPIERE.M_COST](../../source/data-model/m/m_cost.md)) |
| Output | `silver_ADEMPIERE.M_COST` — [model page](../../target/silver/tables/adempiere__m_cost.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCOSTFROZEN` = computed as `CASE "ISCOSTFROZEN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CURRENTCOSTPRICE` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2013 | `silver_ADEMPIERE.M_COST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `CURRENTCOSTPRICE`, `CURRENTQTY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID`, `M_COSTTYPE_ID`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2856 | `silver_ADEMPIERE.M_COST` has one row per `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID`. | unique combination (AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID): not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__M_COST`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `C_ACCTSCHEMA_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID`, `M_COSTTYPE_ID`, `M_PRODUCT_ID` (CON-5502 to CON-5508; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_COST` — [model page](../../target/silver/tables/adempiere__m_cost.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_cost-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-308 ADEMPIERE__B_TOPICTYPE"
order: 707
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d54c94
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-308 ADEMPIERE__B_TOPICTYPE

How `silver_ADEMPIERE.B_TOPICTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-308 |
| Input | `bronze_idem_ADEMPIERE.B_TOPICTYPE` (from [ADEMPIERE.B_TOPICTYPE](../../source/data-model/b/b_topictype.md)) |
| Output | `silver_ADEMPIERE.B_TOPICTYPE` — [model page](../../target/silver/tables/adempiere__b_topictype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.B_TOPICTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `B_TOPICTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `B_TOPICTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `B_TOPICTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `M_PRICELIST_ID`, `M_PRODUCT_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1702 | `silver_ADEMPIERE.B_TOPICTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AUCTIONTYPE`, `B_TOPICTYPE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PRICELIST_ID`, `M_PRODUCTMEMBER_ID`, `M_PRODUCT_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2546 | `silver_ADEMPIERE.B_TOPICTYPE` has one row per `B_TOPICTYPE_ID`. | unique: not run |
| CON-4155 | `ADEMPIERE__B_TOPICTYPE`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-4156 | `ADEMPIERE__B_TOPICTYPE`.`M_PRODUCTMEMBER_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4157 | `ADEMPIERE__B_TOPICTYPE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each B_TOPICTYPE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.B_TOPICTYPE` — [model page](../../target/silver/tables/adempiere__b_topictype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__b_topictype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

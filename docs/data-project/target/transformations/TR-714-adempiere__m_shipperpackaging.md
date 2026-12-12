---
title: "TR-714 ADEMPIERE__M_SHIPPERPACKAGING"
order: 1113
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cc8ff0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-714 ADEMPIERE__M_SHIPPERPACKAGING

How `silver_ADEMPIERE.M_SHIPPERPACKAGING` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-714 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPERPACKAGING` (from [ADEMPIERE.M_SHIPPERPACKAGING](../../source/data-model/m/m_shipperpackaging.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPERPACKAGING` — [model page](../../target/silver/tables/adempiere__m_shipperpackaging.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPERPACKAGING`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPERPACKAGING_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPERPACKAGING_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `M_SHIPPER_ID`, `M_SHIPPERPACKAGING_ID`, `M_SHIPPERPACKAGING_UU`, `UPDATED`, `UPDATEDBY`, `WEIGHT`, `M_SHIPPERPACKAGINGCFG_ID`, `NAME`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2105 | `silver_ADEMPIERE.M_SHIPPERPACKAGING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `M_SHIPPERPACKAGINGCFG_ID`, `M_SHIPPERPACKAGING_ID`, `M_SHIPPER_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2948 | `silver_ADEMPIERE.M_SHIPPERPACKAGING` has one row per `M_SHIPPERPACKAGING_ID`. | unique: not run |
| CON-5936 | `ADEMPIERE__M_SHIPPERPACKAGING`.`M_SHIPPERPACKAGINGCFG_ID` references ADEMPIERE__M_SHIPPERPACKAGINGCFG."M_SHIPPERPACKAGINGCFG_ID". | relationships → ADEMPIERE__M_SHIPPERPACKAGINGCFG."M_SHIPPERPACKAGINGCFG_ID": not run |
| CON-5937 | `ADEMPIERE__M_SHIPPERPACKAGING`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPERPACKAGING_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPERPACKAGING` — [model page](../../target/silver/tables/adempiere__m_shipperpackaging.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_shipperpackaging-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

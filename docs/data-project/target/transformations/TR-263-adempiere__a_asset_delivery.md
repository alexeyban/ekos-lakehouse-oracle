---
title: "TR-263 ADEMPIERE__A_ASSET_DELIVERY"
order: 662
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.678beb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-263 ADEMPIERE__A_ASSET_DELIVERY

How `silver_ADEMPIERE.A_ASSET_DELIVERY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-263 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_DELIVERY` (from [ADEMPIERE.A_ASSET_DELIVERY](../../source/data-model/a/a_asset_delivery.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_DELIVERY` — [model page](../../target/silver/tables/adempiere__a_asset_delivery.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_DELIVERY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_DELIVERY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_DELIVERY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_DELIVERY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_ASSET_ID`, `MOVEMENTDATE`, `SERNO`, `LOT`, `VERSIONNO` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1657 | `silver_ADEMPIERE.A_ASSET_DELIVERY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_DELIVERY_ID`, `A_ASSET_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MOVEMENTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2502 | `silver_ADEMPIERE.A_ASSET_DELIVERY` has one row per `A_ASSET_DELIVERY_ID`. | unique: not run |
| CON-4033 | `ADEMPIERE__A_ASSET_DELIVERY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4034 | `ADEMPIERE__A_ASSET_DELIVERY`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-4035 | `ADEMPIERE__A_ASSET_DELIVERY`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-4036 | `ADEMPIERE__A_ASSET_DELIVERY`.`M_PRODUCTDOWNLOAD_ID` references ADEMPIERE__M_PRODUCTDOWNLOAD."M_PRODUCTDOWNLOAD_ID". | relationships → ADEMPIERE__M_PRODUCTDOWNLOAD."M_PRODUCTDOWNLOAD_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_DELIVERY_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_ASSET_DELIVERY` — [model page](../../target/silver/tables/adempiere__a_asset_delivery.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_delivery-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

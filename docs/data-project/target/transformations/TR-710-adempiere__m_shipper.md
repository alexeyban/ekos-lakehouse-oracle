---
title: "TR-710 ADEMPIERE__M_SHIPPER"
order: 1109
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.cb8120
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-710 ADEMPIERE__M_SHIPPER

|  |  |
|---|---|
| ID | TR-710 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPER` (from [ADEMPIERE.M_SHIPPER](../../source/tables/adempiere.m_shipper.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPER` — [model page](../../target/silver/tables/adempiere__m_shipper.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_SHIPPER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BPARTNER_ID`, `M_SHIPPER_UU`, `M_SHIPPINGPROCESSOR_ID`, `M_SHIPPERCFG_ID`, `CREATEFROM` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1560 | `silver_ADEMPIERE.M_SHIPPER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_SHIPPER_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2403 | `silver_ADEMPIERE.M_SHIPPER` has one row per `M_SHIPPER_ID`. | unique: not run |
| CON-5388 | `ADEMPIERE__M_SHIPPER`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5389 | `ADEMPIERE__M_SHIPPER`.`M_SHIPPERCFG_ID` references ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID". | relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID": not run |
| CON-5390 | `ADEMPIERE__M_SHIPPER`.`M_SHIPPINGPROCESSOR_ID` references ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID". | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPER_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPER` — [model page](../../target/silver/tables/adempiere__m_shipper.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_shipper-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

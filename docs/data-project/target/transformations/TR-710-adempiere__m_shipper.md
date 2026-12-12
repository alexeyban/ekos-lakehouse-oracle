---
title: "TR-710 ADEMPIERE__M_SHIPPER"
order: 1109
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7fea1e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-710 ADEMPIERE__M_SHIPPER

How `silver_ADEMPIERE.M_SHIPPER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-710 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPER` (from [ADEMPIERE.M_SHIPPER](../../source/data-model/m/m_shipper.md)) |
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
| CON-2101 | `silver_ADEMPIERE.M_SHIPPER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_SHIPPER_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2944 | `silver_ADEMPIERE.M_SHIPPER` has one row per `M_SHIPPER_ID`. | unique: not run |
| CON-5929 | `ADEMPIERE__M_SHIPPER`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5930 | `ADEMPIERE__M_SHIPPER`.`M_SHIPPERCFG_ID` references ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID". | relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID": not run |
| CON-5931 | `ADEMPIERE__M_SHIPPER`.`M_SHIPPINGPROCESSOR_ID` references ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID". | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPER_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPER` — [model page](../../target/silver/tables/adempiere__m_shipper.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_shipper-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

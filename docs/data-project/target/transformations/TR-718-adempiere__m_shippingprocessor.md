---
title: "TR-718 ADEMPIERE__M_SHIPPINGPROCESSOR"
order: 1117
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e309a4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-718 ADEMPIERE__M_SHIPPINGPROCESSOR

How `silver_ADEMPIERE.M_SHIPPINGPROCESSOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-718 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPINGPROCESSOR` (from [ADEMPIERE.M_SHIPPINGPROCESSOR](../../source/data-model/m/m_shippingprocessor.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPINGPROCESSOR` — [model page](../../target/silver/tables/adempiere__m_shippingprocessor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPINGPROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPINGPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPINGPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CONNECTIONKEY`, `CONNECTIONPASSWORD`, `CREATED`, `CREATEDBY`, `M_SHIPPINGPROCESSOR_ID`, `M_SHIPPINGPROCESSOR_UU`, `UPDATED`, `UPDATEDBY`, `USERID`, `M_SHIPPINGPROCESSORCFG_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2109 | `silver_ADEMPIERE.M_SHIPPINGPROCESSOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONNECTIONPASSWORD`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_SHIPPINGPROCESSORCFG_ID`, `M_SHIPPINGPROCESSOR_ID`, `NAME`, `UPDATED`, `UPDATEDBY`, `USERID` never NULL. | not_null (12 columns): not run 12 |
| CON-2952 | `silver_ADEMPIERE.M_SHIPPINGPROCESSOR` has one row per `M_SHIPPINGPROCESSOR_ID`. | unique: not run |
| CON-5942 | `ADEMPIERE__M_SHIPPINGPROCESSOR`.`M_SHIPPINGPROCESSORCFG_ID` references ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID". | relationships → ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPINGPROCESSOR_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPINGPROCESSOR` — [model page](../../target/silver/tables/adempiere__m_shippingprocessor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_shippingprocessor-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

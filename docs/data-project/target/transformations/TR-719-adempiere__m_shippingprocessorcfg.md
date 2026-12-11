---
title: "TR-719 ADEMPIERE__M_SHIPPINGPROCESSORCFG"
order: 1118
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.2f5623
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-719 ADEMPIERE__M_SHIPPINGPROCESSORCFG

|  |  |
|---|---|
| ID | TR-719 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPINGPROCESSORCFG` (from [ADEMPIERE.M_SHIPPINGPROCESSORCFG](../../source/tables/adempiere.m_shippingprocessorcfg.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPINGPROCESSORCFG` — [model page](../../target/silver/tables/adempiere__m_shippingprocessorcfg.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPINGPROCESSORCFG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPINGPROCESSORCFG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPINGPROCESSORCFG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HOSTADDRESS`, `HOSTPORT`, `NAME`, `PROXYADDRESS`, `PROXYLOGON`, `PROXYPASSWORD`, `PROXYPORT` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1569 | `silver_ADEMPIERE.M_SHIPPINGPROCESSORCFG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HOSTADDRESS`, `HOSTPORT`, `ISACTIVE`, `M_SHIPPINGPROCESSORCFG_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2412 | `silver_ADEMPIERE.M_SHIPPINGPROCESSORCFG` has one row per `M_SHIPPINGPROCESSORCFG_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPINGPROCESSORCFG_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPINGPROCESSORCFG` — [model page](../../target/silver/tables/adempiere__m_shippingprocessorcfg.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_shippingprocessorcfg-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-645 ADEMPIERE__M_INOUTCONFIRM"
order: 1044
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ccb953
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-645 ADEMPIERE__M_INOUTCONFIRM

|  |  |
|---|---|
| ID | TR-645 |
| Input | `bronze_idem_ADEMPIERE.M_INOUTCONFIRM` (from [ADEMPIERE.M_INOUTCONFIRM](../../source/tables/adempiere.m_inoutconfirm.md)) |
| Output | `silver_ADEMPIERE.M_INOUTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_inoutconfirm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INOUTCONFIRM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_INOUTCONFIRM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_INOUTCONFIRM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISCANCELLED` = computed as `CASE "ISCANCELLED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISINDISPUTE` = computed as `CASE "ISINDISPUTE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `M_INOUTCONFIRM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `M_INOUT_ID`, `CONFIRMTYPE`, `DESCRIPTION`, `CREATEPACKAGE` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-401 | `ADEMPIERE__M_INOUTCONFIRM`.`CONFIRMTYPE`: accepted_values ['DS', 'PC', 'SC', 'XC', 'XV'] (from application code). | accepted_values ['DS', 'PC', 'SC', 'XC', 'XV']: not run |
| BR-402 | `ADEMPIERE__M_INOUTCONFIRM`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-403 | `ADEMPIERE__M_INOUTCONFIRM`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1495 | `silver_ADEMPIERE.M_INOUTCONFIRM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIRMTYPE`, `CREATED`, `CREATEDBY`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISCANCELLED`, `ISINDISPUTE`, `M_INOUTCONFIRM_ID`, `M_INOUT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2338 | `silver_ADEMPIERE.M_INOUTCONFIRM` has one row per `M_INOUTCONFIRM_ID`. | unique: not run |
| CON-5063 | `ADEMPIERE__M_INOUTCONFIRM`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-5064 | `ADEMPIERE__M_INOUTCONFIRM`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5065 | `ADEMPIERE__M_INOUTCONFIRM`.`M_INVENTORY_ID` references ADEMPIERE__M_INVENTORY."M_INVENTORY_ID". | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_INOUTCONFIRM_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_INOUTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_inoutconfirm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_inoutconfirm-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

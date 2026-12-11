---
title: "TR-660 ADEMPIERE__M_MOVEMENTCONFIRM"
order: 1059
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.29f395
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-660 ADEMPIERE__M_MOVEMENTCONFIRM

|  |  |
|---|---|
| ID | TR-660 |
| Input | `bronze_idem_ADEMPIERE.M_MOVEMENTCONFIRM` (from [ADEMPIERE.M_MOVEMENTCONFIRM](../../source/tables/adempiere.m_movementconfirm.md)) |
| Output | `silver_ADEMPIERE.M_MOVEMENTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_movementconfirm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MOVEMENTCONFIRM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_MOVEMENTCONFIRM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_MOVEMENTCONFIRM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `M_MOVEMENTCONFIRM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_MOVEMENT_ID`, `DESCRIPTION`, `APPROVALAMT`, `DOCACTION`, `DOCSTATUS` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-414 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-415 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1510 | `silver_ADEMPIERE.M_MOVEMENTCONFIRM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `M_MOVEMENTCONFIRM_ID`, `M_MOVEMENT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2353 | `silver_ADEMPIERE.M_MOVEMENTCONFIRM` has one row per `M_MOVEMENTCONFIRM_ID`. | unique: not run |
| CON-5155 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`M_INVENTORY_ID` references ADEMPIERE__M_INVENTORY."M_INVENTORY_ID". | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID": not run |
| CON-5156 | `ADEMPIERE__M_MOVEMENTCONFIRM`.`M_MOVEMENT_ID` references ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID". | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_MOVEMENTCONFIRM_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_MOVEMENTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_movementconfirm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_movementconfirm-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

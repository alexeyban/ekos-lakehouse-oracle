---
title: "TR-649 ADEMPIERE__M_INVENTORY"
order: 1048
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.87056b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-649 ADEMPIERE__M_INVENTORY

|  |  |
|---|---|
| ID | TR-649 |
| Input | `bronze_idem_ADEMPIERE.M_INVENTORY` (from [ADEMPIERE.M_INVENTORY](../../source/tables/adempiere.m_inventory.md)) |
| Output | `silver_ADEMPIERE.M_INVENTORY` — [model page](../../target/silver/tables/adempiere__m_inventory.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INVENTORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_INVENTORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_INVENTORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `UPDATEQTY` = computed as `CASE "UPDATEQTY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `GENERATELIST` = computed as `CASE "GENERATELIST" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `M_INVENTORY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DESCRIPTION`, `M_WAREHOUSE_ID`, `MOVEMENTDATE`, `M_PERPETUALINV_ID` and 16 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-404 | `ADEMPIERE__M_INVENTORY`.`COSTINGMETHOD`: accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x'] (from application code). | accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']: not run |
| BR-405 | `ADEMPIERE__M_INVENTORY`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-406 | `ADEMPIERE__M_INVENTORY`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1499 | `silver_ADEMPIERE.M_INVENTORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `MOVEMENTDATE`, `M_INVENTORY_ID`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2342 | `silver_ADEMPIERE.M_INVENTORY` has one row per `M_INVENTORY_ID`. | unique: not run |
| CON-5091 | `ADEMPIERE__M_INVENTORY`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5092 | `ADEMPIERE__M_INVENTORY`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5093 | `ADEMPIERE__M_INVENTORY`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5094 | `ADEMPIERE__M_INVENTORY`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5095 | `ADEMPIERE__M_INVENTORY`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-5096 | `ADEMPIERE__M_INVENTORY`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5097 | `ADEMPIERE__M_INVENTORY`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5098 | `ADEMPIERE__M_INVENTORY`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5099 | `ADEMPIERE__M_INVENTORY`.`M_PERPETUALINV_ID` references ADEMPIERE__M_PERPETUALINV."M_PERPETUALINV_ID". | relationships → ADEMPIERE__M_PERPETUALINV."M_PERPETUALINV_ID": not run |
| CON-5100 | `ADEMPIERE__M_INVENTORY`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5101 | `ADEMPIERE__M_INVENTORY`.`REVERSAL_ID` references ADEMPIERE__M_INVENTORY."M_INVENTORY_ID". | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID": not run |
| CON-5102 | `ADEMPIERE__M_INVENTORY`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5103 | `ADEMPIERE__M_INVENTORY`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_INVENTORY_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_INVENTORY` — [model page](../../target/silver/tables/adempiere__m_inventory.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_inventory-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

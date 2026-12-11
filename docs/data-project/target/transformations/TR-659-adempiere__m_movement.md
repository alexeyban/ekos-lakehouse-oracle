---
title: "TR-659 ADEMPIERE__M_MOVEMENT"
order: 1058
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ab3e6b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-659 ADEMPIERE__M_MOVEMENT

|  |  |
|---|---|
| ID | TR-659 |
| Input | `bronze_idem_ADEMPIERE.M_MOVEMENT` (from [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md)) |
| Output | `silver_ADEMPIERE.M_MOVEMENT` — [model page](../../target/silver/tables/adempiere__m_movement.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MOVEMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISINTRANSIT` = computed as `CASE "ISINTRANSIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_MOVEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATEDBY`, `UPDATED`, `DOCUMENTNO`, `DESCRIPTION`, `MOVEMENTDATE`, `AD_ORGTRX_ID`, `C_PROJECT_ID` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-408 | `ADEMPIERE__M_MOVEMENT`.`DELIVERYRULE`: accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] (from application code). | accepted_values ['A', 'F', 'L', 'M', 'O', 'R']: not run |
| BR-409 | `ADEMPIERE__M_MOVEMENT`.`DELIVERYVIARULE`: accepted_values ['D', 'P', 'S'] (from application code). | accepted_values ['D', 'P', 'S']: not run |
| BR-410 | `ADEMPIERE__M_MOVEMENT`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-411 | `ADEMPIERE__M_MOVEMENT`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-412 | `ADEMPIERE__M_MOVEMENT`.`FREIGHTCOSTRULE`: accepted_values ['C', 'F', 'I', 'L', 'U'] (from application code). | accepted_values ['C', 'F', 'I', 'L', 'U']: not run |
| BR-413 | `ADEMPIERE__M_MOVEMENT`.`PRIORITYRULE`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| CON-1509 | `silver_ADEMPIERE.M_MOVEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISINTRANSIT`, `MOVEMENTDATE`, `M_MOVEMENT_ID`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2352 | `silver_ADEMPIERE.M_MOVEMENT` has one row per `M_MOVEMENT_ID`. | unique: not run |
| CON-5137 | `ADEMPIERE__M_MOVEMENT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5138 | `ADEMPIERE__M_MOVEMENT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5139 | `ADEMPIERE__M_MOVEMENT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5140 | `ADEMPIERE__M_MOVEMENT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5141 | `ADEMPIERE__M_MOVEMENT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5142 | `ADEMPIERE__M_MOVEMENT`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5143 | `ADEMPIERE__M_MOVEMENT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5144 | `ADEMPIERE__M_MOVEMENT`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5145 | `ADEMPIERE__M_MOVEMENT`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5146 | `ADEMPIERE__M_MOVEMENT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5147 | `ADEMPIERE__M_MOVEMENT`.`DD_ORDER_ID` references ADEMPIERE__DD_ORDER."DD_ORDER_ID". | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID": not run |
| CON-5148 | `ADEMPIERE__M_MOVEMENT`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-5149 | `ADEMPIERE__M_MOVEMENT`.`M_WAREHOUSETO_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5150 | `ADEMPIERE__M_MOVEMENT`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5151 | `ADEMPIERE__M_MOVEMENT`.`REVERSAL_ID` references ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID". | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID": not run |
| CON-5152 | `ADEMPIERE__M_MOVEMENT`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5153 | `ADEMPIERE__M_MOVEMENT`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5154 | `ADEMPIERE__M_MOVEMENT`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_MOVEMENT` — [model page](../../target/silver/tables/adempiere__m_movement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_movement-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

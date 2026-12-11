---
title: "TR-544 ADEMPIERE__DD_ORDER"
order: 943
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.957b26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-544 ADEMPIERE__DD_ORDER

|  |  |
|---|---|
| ID | TR-544 |
| Input | `bronze_idem_ADEMPIERE.DD_ORDER` (from [ADEMPIERE.DD_ORDER](../../source/tables/adempiere.dd_order.md)) |
| Output | `silver_ADEMPIERE.DD_ORDER` — [model page](../../target/silver/tables/adempiere__dd_order.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.DD_ORDER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `DD_ORDER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `DD_ORDER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISDELIVERED` = computed as `CASE "ISDELIVERED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDROPSHIP` = computed as `CASE "ISDROPSHIP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISINDISPUTE` = computed as `CASE "ISINDISPUTE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISINTRANSIT` = computed as `CASE "ISINTRANSIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISSELECTED` = computed as `CASE "ISSELECTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `SENDEMAIL` = computed as `CASE "SENDEMAIL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
23. (result) Pass through `DOCUMENTNO`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_INVOICE_ID`, `C_ORDER_ID` and 39 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-343 | `ADEMPIERE__DD_ORDER`.`DELIVERYRULE`: accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] (from application code). | accepted_values ['A', 'F', 'L', 'M', 'O', 'R']: not run |
| BR-344 | `ADEMPIERE__DD_ORDER`.`DELIVERYVIARULE`: accepted_values ['D', 'P', 'S'] (from application code). | accepted_values ['D', 'P', 'S']: not run |
| BR-345 | `ADEMPIERE__DD_ORDER`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-346 | `ADEMPIERE__DD_ORDER`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-347 | `ADEMPIERE__DD_ORDER`.`FREIGHTCOSTRULE`: accepted_values ['C', 'F', 'I', 'L', 'U'] (from application code). | accepted_values ['C', 'F', 'I', 'L', 'U']: not run |
| BR-348 | `ADEMPIERE__DD_ORDER`.`PRIORITYRULE`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| CON-1395 | `silver_ADEMPIERE.DD_ORDER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_DOCTYPE_ID`, `DATEORDERED`, `DATEPROMISED`, `DD_ORDER_ID`, `DELIVERYRULE`, `DELIVERYVIARULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FREIGHTCOSTRULE`, `ISACTIVE`, `ISAPPROVED`, `ISINDISPUTE`, `ISINTRANSIT`, `ISPRINTED`, `ISSOTRX`, `M_WAREHOUSE_ID`, `POSTED`, `PRIORITYRULE`, `PROCESSED`, `SENDEMAIL`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-2239 | `silver_ADEMPIERE.DD_ORDER` has one row per `DD_ORDER_ID`. | unique: not run |
| CON-4635 | `ADEMPIERE__DD_ORDER`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4636 | `ADEMPIERE__DD_ORDER`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4637 | `ADEMPIERE__DD_ORDER`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4638 | `ADEMPIERE__DD_ORDER`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4639 | `ADEMPIERE__DD_ORDER`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4640 | `ADEMPIERE__DD_ORDER`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4641 | `ADEMPIERE__DD_ORDER`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4642 | `ADEMPIERE__DD_ORDER`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4643 | `ADEMPIERE__DD_ORDER`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4644 | `ADEMPIERE__DD_ORDER`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4645 | `ADEMPIERE__DD_ORDER`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4646 | `ADEMPIERE__DD_ORDER`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-4647 | `ADEMPIERE__DD_ORDER`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-4648 | `ADEMPIERE__DD_ORDER`.`REF_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4649 | `ADEMPIERE__DD_ORDER`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4650 | `ADEMPIERE__DD_ORDER`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4651 | `ADEMPIERE__DD_ORDER`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each DD_ORDER_ID; rows deleted in the source (tombstones).
- 47 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.DD_ORDER` — [model page](../../target/silver/tables/adempiere__dd_order.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__dd_order-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

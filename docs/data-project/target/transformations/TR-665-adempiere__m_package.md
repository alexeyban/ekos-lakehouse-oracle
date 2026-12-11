---
title: "TR-665 ADEMPIERE__M_PACKAGE"
order: 1064
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6e5812
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-665 ADEMPIERE__M_PACKAGE

|  |  |
|---|---|
| ID | TR-665 |
| Input | `bronze_idem_ADEMPIERE.M_PACKAGE` (from [ADEMPIERE.M_PACKAGE](../../source/tables/adempiere.m_package.md)) |
| Output | `silver_ADEMPIERE.M_PACKAGE` — [model page](../../target/silver/tables/adempiere__m_package.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PACKAGE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PACKAGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PACKAGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `CASHONDELIVERY` = computed as `CASE "CASHONDELIVERY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `DELIVERYCONFIRMATION` = computed as `CASE "DELIVERYCONFIRMATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISACCESSIBLE` = computed as `CASE "ISACCESSIBLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISCARGOAIRCRAFTONLY` = computed as `CASE "ISCARGOAIRCRAFTONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISDRYICE` = computed as `CASE "ISDRYICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISDUTIABLE` = computed as `CASE "ISDUTIABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISFUTUREDAYSHIPMENT` = computed as `CASE "ISFUTUREDAYSHIPMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISHAZMAT` = computed as `CASE "ISHAZMAT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISHOLDATLOCATION` = computed as `CASE "ISHOLDATLOCATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISIGNOREZIPNOTFOUND` = computed as `CASE "ISIGNOREZIPNOTFOUND" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISIGNOREZIPSTATENOTMATCH` = computed as `CASE "ISIGNOREZIPSTATENOTMATCH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISRESIDENTIAL` = computed as `CASE "ISRESIDENTIAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ISSATURDAYDELIVERY` = computed as `CASE "ISSATURDAYDELIVERY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `ISSATURDAYPICKUP` = computed as `CASE "ISSATURDAYPICKUP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) `ISVERBALCONFIRMATION` = computed as `CASE "ISVERBALCONFIRMATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
26. (result) `ISADDEDHANDLING` = computed as `CASE "ISADDEDHANDLING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
27. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
28. (result) Pass through `M_PACKAGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `M_INOUT_ID`, `DESCRIPTION`, `M_SHIPPER_ID`, `TRACKINGINFO` and 42 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-416 | `ADEMPIERE__M_PACKAGE`.`DELIVERYCONFIRMATIONTYPE`: accepted_values ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT'] (from application code). | accepted_values ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT']: not run |
| BR-417 | `ADEMPIERE__M_PACKAGE`.`DOTHAZARDCLASSORDIVISION`: accepted_values ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9'] (from application code). | accepted_values ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9']: not run |
| BR-418 | `ADEMPIERE__M_PACKAGE`.`HOMEDELIVERYPREMIUMTYPE`: accepted_values ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING'] (from application code). | accepted_values ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING']: not run |
| BR-419 | `ADEMPIERE__M_PACKAGE`.`NOTIFICATIONTYPE`: accepted_values ['RE', 'RS', 'SE'] (from application code). | accepted_values ['RE', 'RS', 'SE']: not run |
| BR-420 | `ADEMPIERE__M_PACKAGE`.`PAYMENTRULE`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| CON-1515 | `silver_ADEMPIERE.M_PACKAGE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CASHONDELIVERY`, `CREATED`, `CREATEDBY`, `DELIVERYCONFIRMATION`, `DOCUMENTNO`, `ISACCESSIBLE`, `ISACTIVE`, `ISADDEDHANDLING`, `ISCARGOAIRCRAFTONLY`, `ISDRYICE`, `ISDUTIABLE`, `ISFUTUREDAYSHIPMENT`, `ISHAZMAT`, `ISHOLDATLOCATION`, `ISIGNOREZIPNOTFOUND`, `ISIGNOREZIPSTATENOTMATCH`, `ISRESIDENTIAL`, `ISSATURDAYDELIVERY`, `ISSATURDAYPICKUP`, `ISVERBALCONFIRMATION`, `M_INOUT_ID`, `M_PACKAGE_ID`, `M_SHIPPER_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (28 columns): not run 28 |
| CON-2358 | `silver_ADEMPIERE.M_PACKAGE` has one row per `M_PACKAGE_ID`. | unique: not run |
| CON-5173 | `ADEMPIERE__M_PACKAGE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5174 | `ADEMPIERE__M_PACKAGE`.`C_BP_SHIPPINGACCT_ID` references ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID". | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID": not run |
| CON-5175 | `ADEMPIERE__M_PACKAGE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5176 | `ADEMPIERE__M_PACKAGE`.`C_UOM_LENGTH_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5177 | `ADEMPIERE__M_PACKAGE`.`C_UOM_WEIGHT_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5178 | `ADEMPIERE__M_PACKAGE`.`HOLDADDRESS_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5179 | `ADEMPIERE__M_PACKAGE`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5180 | `ADEMPIERE__M_PACKAGE`.`M_SHIPPERLABELS_ID` references ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID". | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID": not run |
| CON-5181 | `ADEMPIERE__M_PACKAGE`.`M_SHIPPERPACKAGING_ID` references ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID". | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID": not run |
| CON-5182 | `ADEMPIERE__M_PACKAGE`.`M_SHIPPERPICKUPTYPES_ID` references ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID". | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID": not run |
| CON-5183 | `ADEMPIERE__M_PACKAGE`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PACKAGE_ID; rows deleted in the source (tombstones).
- 40 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_PACKAGE` — [model page](../../target/silver/tables/adempiere__m_package.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_package-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

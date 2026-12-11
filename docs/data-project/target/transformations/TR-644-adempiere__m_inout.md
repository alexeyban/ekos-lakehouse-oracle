---
title: "TR-644 ADEMPIERE__M_INOUT"
order: 1043
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c15188
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-644 ADEMPIERE__M_INOUT

|  |  |
|---|---|
| ID | TR-644 |
| Input | `bronze_idem_ADEMPIERE.M_INOUT` (from [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md)) |
| Output | `silver_ADEMPIERE.M_INOUT` — [model page](../../target/silver/tables/adempiere__m_inout.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INOUT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_INOUT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_INOUT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `CREATEFROM` = computed as `CASE "CREATEFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `GENERATETO` = computed as `CASE "GENERATETO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `SENDEMAIL` = computed as `CASE "SENDEMAIL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISINTRANSIT` = computed as `CASE "ISINTRANSIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISINDISPUTE` = computed as `CASE "ISINDISPUTE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISDROPSHIP` = computed as `CASE "ISDROPSHIP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISALTERNATERETURNADDRESS` = computed as `CASE "ISALTERNATERETURNADDRESS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
24. (result) Pass through `M_INOUT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DOCACTION`, `DOCSTATUS`, `C_DOCTYPE_ID`, `DESCRIPTION` and 52 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-391 | `ADEMPIERE__M_INOUT`.`DELIVERYRULE`: accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] (from application code). | accepted_values ['A', 'F', 'L', 'M', 'O', 'R']: not run |
| BR-392 | `ADEMPIERE__M_INOUT`.`DELIVERYVIARULE`: accepted_values ['D', 'P', 'S'] (from application code). | accepted_values ['D', 'P', 'S']: not run |
| BR-393 | `ADEMPIERE__M_INOUT`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-394 | `ADEMPIERE__M_INOUT`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-395 | `ADEMPIERE__M_INOUT`.`FOB`: accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB'] (from application code). | accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB']: not run |
| BR-396 | `ADEMPIERE__M_INOUT`.`FREIGHTCHARGES`: accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB'] (from application code). | accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB']: not run |
| BR-397 | `ADEMPIERE__M_INOUT`.`FREIGHTCOSTRULE`: accepted_values ['C', 'F', 'I', 'L', 'U'] (from application code). | accepted_values ['C', 'F', 'I', 'L', 'U']: not run |
| BR-398 | `ADEMPIERE__M_INOUT`.`INSURANCE`: accepted_values ['1', '2'] (from application code). | accepted_values ['1', '2']: not run |
| BR-399 | `ADEMPIERE__M_INOUT`.`MOVEMENTTYPE`: accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-'] (from application code). | accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-']: not run |
| BR-400 | `ADEMPIERE__M_INOUT`.`PRIORITYRULE`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| CON-1494 | `silver_ADEMPIERE.M_INOUT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_DOCTYPE_ID`, `DATEACCT`, `DELIVERYRULE`, `DELIVERYVIARULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FREIGHTCOSTRULE`, `ISACTIVE`, `ISALTERNATERETURNADDRESS`, `ISAPPROVED`, `ISINDISPUTE`, `ISINTRANSIT`, `ISPRINTED`, `ISSOTRX`, `MOVEMENTDATE`, `MOVEMENTTYPE`, `M_INOUT_ID`, `M_WAREHOUSE_ID`, `POSTED`, `PRIORITYRULE`, `PROCESSED`, `SENDEMAIL`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (31 columns): not run 31 |
| CON-2337 | `silver_ADEMPIERE.M_INOUT` has one row per `M_INOUT_ID`. | unique: not run |
| CON-5037 | `ADEMPIERE__M_INOUT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5038 | `ADEMPIERE__M_INOUT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5039 | `ADEMPIERE__M_INOUT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5040 | `ADEMPIERE__M_INOUT`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5041 | `ADEMPIERE__M_INOUT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5042 | `ADEMPIERE__M_INOUT`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5043 | `ADEMPIERE__M_INOUT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5044 | `ADEMPIERE__M_INOUT`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5045 | `ADEMPIERE__M_INOUT`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5046 | `ADEMPIERE__M_INOUT`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-5047 | `ADEMPIERE__M_INOUT`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-5048 | `ADEMPIERE__M_INOUT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5049 | `ADEMPIERE__M_INOUT`.`DROPSHIP_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5050 | `ADEMPIERE__M_INOUT`.`DROPSHIP_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5051 | `ADEMPIERE__M_INOUT`.`DROPSHIP_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5052 | `ADEMPIERE__M_INOUT`.`M_RMA_ID` references ADEMPIERE__M_RMA."M_RMA_ID". | relationships → ADEMPIERE__M_RMA."M_RMA_ID": not run |
| CON-5053 | `ADEMPIERE__M_INOUT`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-5054 | `ADEMPIERE__M_INOUT`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5055 | `ADEMPIERE__M_INOUT`.`REF_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5056 | `ADEMPIERE__M_INOUT`.`RETURNBPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5057 | `ADEMPIERE__M_INOUT`.`RETURNLOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5058 | `ADEMPIERE__M_INOUT`.`RETURNUSER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5059 | `ADEMPIERE__M_INOUT`.`REVERSAL_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5060 | `ADEMPIERE__M_INOUT`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5061 | `ADEMPIERE__M_INOUT`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5062 | `ADEMPIERE__M_INOUT`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_INOUT_ID; rows deleted in the source (tombstones).
- 58 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 10 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_INOUT` — [model page](../../target/silver/tables/adempiere__m_inout.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_inout-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

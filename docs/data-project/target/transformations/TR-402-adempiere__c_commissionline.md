---
title: "TR-402 ADEMPIERE__C_COMMISSIONLINE"
order: 801
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.48c369
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-402 ADEMPIERE__C_COMMISSIONLINE

|  |  |
|---|---|
| ID | TR-402 |
| Input | `bronze_idem_ADEMPIERE.C_COMMISSIONLINE` (from [ADEMPIERE.C_COMMISSIONLINE](../../source/tables/adempiere.c_commissionline.md)) |
| Output | `silver_ADEMPIERE.C_COMMISSIONLINE` — [model page](../../target/silver/tables/adempiere__c_commissionline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COMMISSIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COMMISSIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COMMISSIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPOSITIVEONLY` = computed as `CASE "ISPOSITIVEONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `COMMISSIONORDERS` = computed as `CASE "COMMISSIONORDERS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_COMMISSIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_COMMISSION_ID`, `LINE`, `DESCRIPTION`, `AMTSUBTRACT`, `AMTMULTIPLIER` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-266 | `ADEMPIERE__C_COMMISSIONLINE`.`PAYMENTRULE`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| CON-1254 | `silver_ADEMPIERE.C_COMMISSIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMTMULTIPLIER`, `AMTSUBTRACT`, `COMMISSIONORDERS`, `CREATED`, `CREATEDBY`, `C_COMMISSIONLINE_ID`, `C_COMMISSION_ID`, `ISACTIVE`, `ISPOSITIVEONLY`, `LINE`, `QTYMULTIPLIER`, `QTYSUBTRACT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2098 | `silver_ADEMPIERE.C_COMMISSIONLINE` has one row per `C_COMMISSIONLINE_ID`. | unique: not run |
| CON-4024 | `ADEMPIERE__C_COMMISSIONLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4025 | `ADEMPIERE__C_COMMISSIONLINE`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-4026 | `ADEMPIERE__C_COMMISSIONLINE`.`C_COMMISSION_ID` references ADEMPIERE__C_COMMISSION."C_COMMISSION_ID". | relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID": not run |
| CON-4027 | `ADEMPIERE__C_COMMISSIONLINE`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |
| CON-4028 | `ADEMPIERE__C_COMMISSIONLINE`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-4029 | `ADEMPIERE__C_COMMISSIONLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4030 | `ADEMPIERE__C_COMMISSIONLINE`.`ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COMMISSIONLINE_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_COMMISSIONLINE` — [model page](../../target/silver/tables/adempiere__c_commissionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_commissionline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-399 ADEMPIERE__C_COMMISSION"
order: 798
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d47fca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-399 ADEMPIERE__C_COMMISSION

|  |  |
|---|---|
| ID | TR-399 |
| Input | `bronze_idem_ADEMPIERE.C_COMMISSION` (from [ADEMPIERE.C_COMMISSION](../../source/tables/adempiere.c_commission.md)) |
| Output | `silver_ADEMPIERE.C_COMMISSION` — [model page](../../target/silver/tables/adempiere__c_commission.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COMMISSION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COMMISSION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COMMISSION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `LISTDETAILS` = computed as `CASE "LISTDETAILS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `CREATEFROM` = computed as `CASE "CREATEFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_COMMISSION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_BPARTNER_ID`, `C_CURRENCY_ID`, `FREQUENCYTYPE` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-264 | `ADEMPIERE__C_COMMISSION`.`DOCBASISTYPE`: accepted_values ['I', 'O', 'R'] (from application code). | accepted_values ['I', 'O', 'R']: not run |
| BR-265 | `ADEMPIERE__C_COMMISSION`.`FREQUENCYTYPE`: accepted_values ['M', 'Q', 'W', 'Y'] (from application code). | accepted_values ['M', 'Q', 'W', 'Y']: not run |
| CON-1251 | `silver_ADEMPIERE.C_COMMISSION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_COMMISSION_ID`, `C_CURRENCY_ID`, `DOCBASISTYPE`, `FREQUENCYTYPE`, `ISACTIVE`, `LISTDETAILS`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2095 | `silver_ADEMPIERE.C_COMMISSION` has one row per `C_COMMISSION_ID`. | unique: not run |
| CON-4014 | `ADEMPIERE__C_COMMISSION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4015 | `ADEMPIERE__C_COMMISSION`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4016 | `ADEMPIERE__C_COMMISSION`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4017 | `ADEMPIERE__C_COMMISSION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COMMISSION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_COMMISSION` — [model page](../../target/silver/tables/adempiere__c_commission.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_commission-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

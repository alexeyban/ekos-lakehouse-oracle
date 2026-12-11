---
title: "TR-475 ADEMPIERE__C_POS"
order: 874
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.88ff48
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-475 ADEMPIERE__C_POS

|  |  |
|---|---|
| ID | TR-475 |
| Input | `bronze_idem_ADEMPIERE.C_POS` (from [ADEMPIERE.C_POS](../../source/tables/adempiere.c_pos.md)) |
| Output | `silver_ADEMPIERE.C_POS` — [model page](../../target/silver/tables/adempiere__c_pos.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_POS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_POS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_POS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMODIFYPRICE` = computed as `CASE "ISMODIFYPRICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_POS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `SALESREP_ID`, `M_PRICELIST_ID` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1327 | `silver_ADEMPIERE.C_POS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_POS_ID`, `ISACTIVE`, `ISMODIFYPRICE`, `M_PRICELIST_ID`, `M_WAREHOUSE_ID`, `NAME`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2171 | `silver_ADEMPIERE.C_POS` has one row per `C_POS_ID`. | unique: not run |
| CON-4386 | `ADEMPIERE__C_POS`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4387 | `ADEMPIERE__C_POS`.`C_BPARTNERCASHTRX_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4388 | `ADEMPIERE__C_POS`.`C_CASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |
| CON-4389 | `ADEMPIERE__C_POS`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4390 | `ADEMPIERE__C_POS`.`C_POSKEYLAYOUT_ID` references ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID". | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID": not run |
| CON-4391 | `ADEMPIERE__C_POS`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-4392 | `ADEMPIERE__C_POS`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-4393 | `ADEMPIERE__C_POS`.`OSK_KEYLAYOUT_ID` references ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID". | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID": not run |
| CON-4394 | `ADEMPIERE__C_POS`.`OSNP_KEYLAYOUT_ID` references ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID". | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID": not run |
| CON-4395 | `ADEMPIERE__C_POS`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_POS_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_POS` — [model page](../../target/silver/tables/adempiere__c_pos.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_pos-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

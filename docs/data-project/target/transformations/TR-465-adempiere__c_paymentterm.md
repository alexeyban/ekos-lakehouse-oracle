---
title: "TR-465 ADEMPIERE__C_PAYMENTTERM"
order: 864
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f17ece
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-465 ADEMPIERE__C_PAYMENTTERM

|  |  |
|---|---|
| ID | TR-465 |
| Input | `bronze_idem_ADEMPIERE.C_PAYMENTTERM` (from [ADEMPIERE.C_PAYMENTTERM](../../source/tables/adempiere.c_paymentterm.md)) |
| Output | `silver_ADEMPIERE.C_PAYMENTTERM` — [model page](../../target/silver/tables/adempiere__c_paymentterm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYMENTTERM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYMENTTERM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYMENTTERM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `AFTERDELIVERY` = computed as `CASE "AFTERDELIVERY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISDUEFIXED` = computed as `CASE "ISDUEFIXED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISNEXTBUSINESSDAY` = computed as `CASE "ISNEXTBUSINESSDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `C_PAYMENTTERM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `DOCUMENTNOTE`, `NETDAYS`, `GRACEDAYS` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-306 | `ADEMPIERE__C_PAYMENTTERM`.`NETDAY`: accepted_values ['1', '2', '3', '4', '5', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '5', '6', '7']: not run |
| BR-307 | `ADEMPIERE__C_PAYMENTTERM`.`PAYMENTTERMUSAGE`: accepted_values ['B', 'P', 'S'] (from application code). | accepted_values ['B', 'P', 'S']: not run |
| CON-1317 | `silver_ADEMPIERE.C_PAYMENTTERM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AFTERDELIVERY`, `CREATED`, `CREATEDBY`, `C_PAYMENTTERM_ID`, `DISCOUNT`, `DISCOUNT2`, `DISCOUNTDAYS`, `DISCOUNTDAYS2`, `GRACEDAYS`, `ISACTIVE`, `ISDUEFIXED`, `ISVALID`, `NAME`, `NETDAYS`, `PAYMENTTERMUSAGE`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (20 columns): not run 20 |
| CON-2161 | `silver_ADEMPIERE.C_PAYMENTTERM` has one row per `C_PAYMENTTERM_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYMENTTERM_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYMENTTERM` — [model page](../../target/silver/tables/adempiere__c_paymentterm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_paymentterm-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

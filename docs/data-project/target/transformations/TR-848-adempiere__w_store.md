---
title: "TR-848 ADEMPIERE__W_STORE"
order: 1247
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.5b5696
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-848 ADEMPIERE__W_STORE

|  |  |
|---|---|
| ID | TR-848 |
| Input | `bronze_idem_ADEMPIERE.W_STORE` (from [ADEMPIERE.W_STORE](../../source/tables/adempiere.w_store.md)) |
| Output | `silver_ADEMPIERE.W_STORE` — [model page](../../target/silver/tables/adempiere__w_store.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.W_STORE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `W_STORE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `W_STORE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMENUASSETS` = computed as `CASE "ISMENUASSETS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISMENUORDERS` = computed as `CASE "ISMENUORDERS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISMENUINVOICES` = computed as `CASE "ISMENUINVOICES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISMENURFQS` = computed as `CASE "ISMENURFQS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISMENUREQUESTS` = computed as `CASE "ISMENUREQUESTS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISMENUINTERESTS` = computed as `CASE "ISMENUINTERESTS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISMENUREGISTRATIONS` = computed as `CASE "ISMENUREGISTRATIONS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISMENUCONTACT` = computed as `CASE "ISMENUCONTACT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
19. (result) Pass through `W_STORE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `WSTOREEMAIL`, `WSTOREUSER` and 22 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1698 | `silver_ADEMPIERE.W_STORE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `ISMENUASSETS`, `ISMENUCONTACT`, `ISMENUINTERESTS`, `ISMENUINVOICES`, `ISMENUORDERS`, `ISMENUPAYMENTS`, `ISMENUREGISTRATIONS`, `ISMENUREQUESTS`, `ISMENURFQS`, `ISMENUSHIPMENTS`, `M_PRICELIST_ID`, `M_WAREHOUSE_ID`, `NAME`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY`, `URL`, `WEBCONTEXT`, `W_STORE_ID` never NULL. | not_null (25 columns): not run 25 |
| CON-2541 | `silver_ADEMPIERE.W_STORE` has one row per `W_STORE_ID`. | unique: not run |
| CON-5933 | `ADEMPIERE__W_STORE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5934 | `ADEMPIERE__W_STORE`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |
| CON-5935 | `ADEMPIERE__W_STORE`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-5936 | `ADEMPIERE__W_STORE`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5937 | `ADEMPIERE__W_STORE`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each W_STORE_ID; rows deleted in the source (tombstones).
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.W_STORE` — [model page](../../target/silver/tables/adempiere__w_store.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__w_store-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-459 ADEMPIERE__C_ORDERTAX"
order: 858
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c89675
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-459 ADEMPIERE__C_ORDERTAX

|  |  |
|---|---|
| ID | TR-459 |
| Input | `bronze_idem_ADEMPIERE.C_ORDERTAX` (from [ADEMPIERE.C_ORDERTAX](../../source/tables/adempiere.c_ordertax.md)) |
| Output | `silver_ADEMPIERE.C_ORDERTAX` — [model page](../../target/silver/tables/adempiere__c_ordertax.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ORDERTAX`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_ORDER_ID`, `C_TAX_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `TAXBASEAMT`, `TAXAMT`, `C_ORDERTAX_UU`, `C_TAXPROVIDER_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1311 | `silver_ADEMPIERE.C_ORDERTAX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ORDER_ID`, `C_TAX_ID`, `ISACTIVE`, `ISTAXINCLUDED`, `PROCESSED`, `TAXAMT`, `TAXBASEAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2155 | `silver_ADEMPIERE.C_ORDERTAX` has one row per `C_ORDER_ID`, `C_TAX_ID`. | unique combination (C_ORDER_ID, C_TAX_ID): not run |
| CON-4313 | `ADEMPIERE__C_ORDERTAX`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4314 | `ADEMPIERE__C_ORDERTAX`.`C_TAXPROVIDER_ID` references ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID". | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID": not run |
| CON-4315 | `ADEMPIERE__C_ORDERTAX`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ORDERTAX` — [model page](../../target/silver/tables/adempiere__c_ordertax.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_ordertax-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

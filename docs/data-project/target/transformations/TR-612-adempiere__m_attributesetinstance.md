---
title: "TR-612 ADEMPIERE__M_ATTRIBUTESETINSTANCE"
order: 1011
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e99ea9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-612 ADEMPIERE__M_ATTRIBUTESETINSTANCE

|  |  |
|---|---|
| ID | TR-612 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTESETINSTANCE` (from [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md)) |
| Output | `silver_ADEMPIERE.M_ATTRIBUTESETINSTANCE` — [model page](../../target/silver/tables/adempiere__m_attributesetinstance.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_ATTRIBUTESETINSTANCE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_ATTRIBUTESETINSTANCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_ATTRIBUTESET_ID`, `SERNO`, `LOT`, `GUARANTEEDATE`, `DESCRIPTION` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1462 | `silver_ADEMPIERE.M_ATTRIBUTESETINSTANCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |
| CON-2305 | `silver_ADEMPIERE.M_ATTRIBUTESETINSTANCE` has one row per `M_ATTRIBUTESETINSTANCE_ID`. | unique: not run |
| CON-4939 | `ADEMPIERE__M_ATTRIBUTESETINSTANCE`.`M_ATTRIBUTESET_ID` references ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID". | relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID": not run |
| CON-4940 | `ADEMPIERE__M_ATTRIBUTESETINSTANCE`.`M_LOT_ID` references ADEMPIERE__M_LOT."M_LOT_ID". | relationships → ADEMPIERE__M_LOT."M_LOT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTESETINSTANCE` — [model page](../../target/silver/tables/adempiere__m_attributesetinstance.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_attributesetinstance-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

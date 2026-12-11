---
title: "TR-607 ADEMPIERE__M_ATTRIBUTEINSTANCE"
order: 1006
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7854f0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-607 ADEMPIERE__M_ATTRIBUTEINSTANCE

|  |  |
|---|---|
| ID | TR-607 |
| Input | `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCE` (from [ADEMPIERE.M_ATTRIBUTEINSTANCE](../../source/tables/adempiere.m_attributeinstance.md)) |
| Output | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCE` — [model page](../../target/silver/tables/adempiere__m_attributeinstance.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_ATTRIBUTESETINSTANCE_ID`, `M_ATTRIBUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_ATTRIBUTESETINSTANCE_ID`, `M_ATTRIBUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_ATTRIBUTESETINSTANCE_ID`, `M_ATTRIBUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_ATTRIBUTEVALUE_ID`, `VALUE`, `VALUENUMBER`, `M_ATTRIBUTEINSTANCE_UU` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1457 | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_ATTRIBUTE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2300 | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCE` has one row per `M_ATTRIBUTESETINSTANCE_ID`, `M_ATTRIBUTE_ID`. | unique combination (M_ATTRIBUTESETINSTANCE_ID, M_ATTRIBUTE_ID): not run |
| CON-4926 | `ADEMPIERE__M_ATTRIBUTEINSTANCE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4927 | `ADEMPIERE__M_ATTRIBUTEINSTANCE`.`M_ATTRIBUTEVALUE_ID` references ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID". | relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID": not run |
| CON-4928 | `ADEMPIERE__M_ATTRIBUTEINSTANCE`.`M_ATTRIBUTE_ID` references ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID". | relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_ATTRIBUTESETINSTANCE_ID, M_ATTRIBUTE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_ATTRIBUTEINSTANCE` — [model page](../../target/silver/tables/adempiere__m_attributeinstance.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_attributeinstance-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

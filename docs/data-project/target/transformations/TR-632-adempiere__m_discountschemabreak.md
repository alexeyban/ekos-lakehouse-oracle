---
title: "TR-632 ADEMPIERE__M_DISCOUNTSCHEMABREAK"
order: 1031
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f80ada
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-632 ADEMPIERE__M_DISCOUNTSCHEMABREAK

How `silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-632 |
| Input | `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMABREAK` (from [ADEMPIERE.M_DISCOUNTSCHEMABREAK](../../source/data-model/m/m_discountschemabreak.md)) |
| Output | `silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK` — [model page](../../target/silver/tables/adempiere__m_discountschemabreak.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMABREAK`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_DISCOUNTSCHEMABREAK_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_DISCOUNTSCHEMABREAK_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISBPARTNERFLATDISCOUNT` = computed as `CASE "ISBPARTNERFLATDISCOUNT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_DISCOUNTSCHEMABREAK_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_DISCOUNTSCHEMA_ID`, `SEQNO`, `BREAKVALUE`, `BREAKDISCOUNT`, `M_PRODUCT_CATEGORY_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2023 | `silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BREAKDISCOUNT`, `BREAKVALUE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISBPARTNERFLATDISCOUNT`, `M_DISCOUNTSCHEMABREAK_ID`, `M_DISCOUNTSCHEMA_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2866 | `silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK` has one row per `M_DISCOUNTSCHEMABREAK_ID`. | unique: not run |
| CON-5543 | `ADEMPIERE__M_DISCOUNTSCHEMABREAK`.`M_DISCOUNTSCHEMA_ID` references ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID". | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID": not run |
| CON-5544 | `ADEMPIERE__M_DISCOUNTSCHEMABREAK`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-5545 | `ADEMPIERE__M_DISCOUNTSCHEMABREAK`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_DISCOUNTSCHEMABREAK_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK` — [model page](../../target/silver/tables/adempiere__m_discountschemabreak.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_discountschemabreak-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-672 ADEMPIERE__M_PRICELIST_VERSION"
order: 1071
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d6ca5d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-672 ADEMPIERE__M_PRICELIST_VERSION

How `silver_ADEMPIERE.M_PRICELIST_VERSION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-672 |
| Input | `bronze_idem_ADEMPIERE.M_PRICELIST_VERSION` (from [ADEMPIERE.M_PRICELIST_VERSION](../../source/data-model/m/m_pricelist_version.md)) |
| Output | `silver_ADEMPIERE.M_PRICELIST_VERSION` — [model page](../../target/silver/tables/adempiere__m_pricelist_version.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRICELIST_VERSION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRICELIST_VERSION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRICELIST_VERSION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRICELIST_VERSION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `M_PRICELIST_ID`, `M_DISCOUNTSCHEMA_ID`, `VALIDFROM` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2063 | `silver_ADEMPIERE.M_PRICELIST_VERSION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_DISCOUNTSCHEMA_ID`, `M_PRICELIST_ID`, `M_PRICELIST_VERSION_ID`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (12 columns): not run 12 |
| CON-2906 | `silver_ADEMPIERE.M_PRICELIST_VERSION` has one row per `M_PRICELIST_VERSION_ID`. | unique: not run |
| CON-5742 | `ADEMPIERE__M_PRICELIST_VERSION`.`M_DISCOUNTSCHEMA_ID` references ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID". | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID": not run |
| CON-5743 | `ADEMPIERE__M_PRICELIST_VERSION`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-5744 | `ADEMPIERE__M_PRICELIST_VERSION`.`M_PRICELIST_VERSION_BASE_ID` references ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID". | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRICELIST_VERSION_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRICELIST_VERSION` — [model page](../../target/silver/tables/adempiere__m_pricelist_version.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_pricelist_version-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

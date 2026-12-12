---
title: "TR-620 ADEMPIERE__M_CHANGEREQUEST"
order: 1019
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.476414
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-620 ADEMPIERE__M_CHANGEREQUEST

How `silver_ADEMPIERE.M_CHANGEREQUEST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-620 |
| Input | `bronze_idem_ADEMPIERE.M_CHANGEREQUEST` (from [ADEMPIERE.M_CHANGEREQUEST](../../source/data-model/m/m_changerequest.md)) |
| Output | `silver_ADEMPIERE.M_CHANGEREQUEST` — [model page](../../target/silver/tables/adempiere__m_changerequest.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_CHANGEREQUEST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_CHANGEREQUEST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_CHANGEREQUEST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_CHANGEREQUEST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_CHANGENOTICE_ID`, `DOCUMENTNO`, `NAME`, `DESCRIPTION`, `HELP` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2011 | `silver_ADEMPIERE.M_CHANGEREQUEST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `M_CHANGEREQUEST_ID`, `NAME`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2854 | `silver_ADEMPIERE.M_CHANGEREQUEST` has one row per `M_CHANGEREQUEST_ID`. | unique: not run |
| CON-5497 | `ADEMPIERE__M_CHANGEREQUEST`.`M_CHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |
| CON-5498 | `ADEMPIERE__M_CHANGEREQUEST`.`M_FIXCHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |
| CON-5499 | `ADEMPIERE__M_CHANGEREQUEST`.`PP_PRODUCT_BOM_ID` references ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID". | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_CHANGEREQUEST_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_CHANGEREQUEST` — [model page](../../target/silver/tables/adempiere__m_changerequest.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_changerequest-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

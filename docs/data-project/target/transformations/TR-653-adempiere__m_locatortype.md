---
title: "TR-653 ADEMPIERE__M_LOCATORTYPE"
order: 1052
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b8bbae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-653 ADEMPIERE__M_LOCATORTYPE

How `silver_ADEMPIERE.M_LOCATORTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-653 |
| Input | `bronze_idem_ADEMPIERE.M_LOCATORTYPE` (from [ADEMPIERE.M_LOCATORTYPE](../../source/data-model/m/m_locatortype.md)) |
| Output | `silver_ADEMPIERE.M_LOCATORTYPE` — [model page](../../target/silver/tables/adempiere__m_locatortype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_LOCATORTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_LOCATORTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_LOCATORTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAVAILABLEFORREPLENISHMENT` = computed as `CASE "ISAVAILABLEFORREPLENISHMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISAVAILABLEFORRESERVATION` = computed as `CASE "ISAVAILABLEFORRESERVATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISAVAILABLEFORSHIPPING` = computed as `CASE "ISAVAILABLEFORSHIPPING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `M_LOCATORTYPE_ID`, `M_LOCATORTYPE_UU`, `NAME`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2044 | `silver_ADEMPIERE.M_LOCATORTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISAVAILABLEFORREPLENISHMENT`, `ISAVAILABLEFORRESERVATION`, `ISAVAILABLEFORSHIPPING`, `M_LOCATORTYPE_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2887 | `silver_ADEMPIERE.M_LOCATORTYPE` has one row per `M_LOCATORTYPE_ID`. | unique: not run |
| CON-5657 | `ADEMPIERE__M_LOCATORTYPE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5658 | `ADEMPIERE__M_LOCATORTYPE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5659 | `ADEMPIERE__M_LOCATORTYPE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5660 | `ADEMPIERE__M_LOCATORTYPE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_LOCATORTYPE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_LOCATORTYPE` — [model page](../../target/silver/tables/adempiere__m_locatortype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_locatortype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

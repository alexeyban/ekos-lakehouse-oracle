---
title: "TR-529 ADEMPIERE__C_TAXPROVIDERCFG"
order: 928
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b1d6fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-529 ADEMPIERE__C_TAXPROVIDERCFG

How `silver_ADEMPIERE.C_TAXPROVIDERCFG` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-529 |
| Input | `bronze_idem_ADEMPIERE.C_TAXPROVIDERCFG` (from [ADEMPIERE.C_TAXPROVIDERCFG](../../source/data-model/c/c_taxprovidercfg.md)) |
| Output | `silver_ADEMPIERE.C_TAXPROVIDERCFG` — [model page](../../target/silver/tables/adempiere__c_taxprovidercfg.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAXPROVIDERCFG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAXPROVIDERCFG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAXPROVIDERCFG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_TAXPROVIDERCFG_ID`, `C_TAXPROVIDERCFG_UU`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `TAXPROVIDERCLASS`, `UPDATED`, `UPDATEDBY`, `URL`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1922 | `silver_ADEMPIERE.C_TAXPROVIDERCFG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXPROVIDERCFG_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2766 | `silver_ADEMPIERE.C_TAXPROVIDERCFG` has one row per `C_TAXPROVIDERCFG_ID`. | unique: not run |
| CON-5123 | `ADEMPIERE__C_TAXPROVIDERCFG`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5124 | `ADEMPIERE__C_TAXPROVIDERCFG`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5125 | `ADEMPIERE__C_TAXPROVIDERCFG`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5126 | `ADEMPIERE__C_TAXPROVIDERCFG`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAXPROVIDERCFG_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_TAXPROVIDERCFG` — [model page](../../target/silver/tables/adempiere__c_taxprovidercfg.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_taxprovidercfg-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

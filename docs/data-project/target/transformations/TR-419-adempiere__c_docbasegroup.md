---
title: "TR-419 ADEMPIERE__C_DOCBASEGROUP"
order: 818
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6d5955
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-419 ADEMPIERE__C_DOCBASEGROUP

How `silver_ADEMPIERE.C_DOCBASEGROUP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-419 |
| Input | `bronze_idem_ADEMPIERE.C_DOCBASEGROUP` (from [ADEMPIERE.C_DOCBASEGROUP](../../source/data-model/c/c_docbasegroup.md)) |
| Output | `silver_ADEMPIERE.C_DOCBASEGROUP` — [model page](../../target/silver/tables/adempiere__c_docbasegroup.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DOCBASEGROUP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DOCBASEGROUP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DOCBASEGROUP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_DOCBASEGROUP_ID`, `C_DOCBASEGROUP_UU`, `CREATED`, `CREATEDBY`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1812 | `silver_ADEMPIERE.C_DOCBASEGROUP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCBASEGROUP_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2656 | `silver_ADEMPIERE.C_DOCBASEGROUP` has one row per `C_DOCBASEGROUP_ID`. | unique: not run |
| CON-4619 | `ADEMPIERE__C_DOCBASEGROUP`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4620 | `ADEMPIERE__C_DOCBASEGROUP`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4621 | `ADEMPIERE__C_DOCBASEGROUP`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4622 | `ADEMPIERE__C_DOCBASEGROUP`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DOCBASEGROUP_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_DOCBASEGROUP` — [model page](../../target/silver/tables/adempiere__c_docbasegroup.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_docbasegroup-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

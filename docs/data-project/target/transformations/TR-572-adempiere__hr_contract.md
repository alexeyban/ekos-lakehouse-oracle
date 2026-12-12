---
title: "TR-572 ADEMPIERE__HR_CONTRACT"
order: 971
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3aac80
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-572 ADEMPIERE__HR_CONTRACT

How `silver_ADEMPIERE.HR_CONTRACT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-572 |
| Input | `bronze_idem_ADEMPIERE.HR_CONTRACT` (from [ADEMPIERE.HR_CONTRACT](../../source/data-model/hr/hr_contract.md)) |
| Output | `silver_ADEMPIERE.HR_CONTRACT` — [model page](../../target/silver/tables/adempiere__hr_contract.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_CONTRACT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_CONTRACT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_CONTRACT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `NAME`, `AD_ORG_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_PROJECT_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_CONTRACT_ID`, `NETDAYS`, `UPDATED`, `UPDATEDBY` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1964 | `silver_ADEMPIERE.HR_CONTRACT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_CONTRACT_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2807 | `silver_ADEMPIERE.HR_CONTRACT` has one row per `HR_CONTRACT_ID`. | unique: not run |
| CON-5373 | `ADEMPIERE__HR_CONTRACT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5374 | `ADEMPIERE__HR_CONTRACT`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5375 | `ADEMPIERE__HR_CONTRACT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_CONTRACT_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_CONTRACT` — [model page](../../target/silver/tables/adempiere__hr_contract.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_contract-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-786 ADEMPIERE__R_CONTACTINTEREST"
order: 1185
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b3c02d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-786 ADEMPIERE__R_CONTACTINTEREST

How `silver_ADEMPIERE.R_CONTACTINTEREST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-786 |
| Input | `bronze_idem_ADEMPIERE.R_CONTACTINTEREST` (from [ADEMPIERE.R_CONTACTINTEREST](../../source/data-model/r/r_contactinterest.md)) |
| Output | `silver_ADEMPIERE.R_CONTACTINTEREST` — [model page](../../target/silver/tables/adempiere__r_contactinterest.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_CONTACTINTEREST`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `R_INTERESTAREA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SUBSCRIBEDATE`, `OPTOUTDATE`, `AD_USER_ID`, `R_CONTACTINTEREST_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2177 | `silver_ADEMPIERE.R_CONTACTINTEREST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `R_INTERESTAREA_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-3020 | `silver_ADEMPIERE.R_CONTACTINTEREST` has one row per `AD_USER_ID`, `R_INTERESTAREA_ID`. | unique combination (AD_USER_ID, R_INTERESTAREA_ID): not run |
| CON-6290 | `ADEMPIERE__R_CONTACTINTEREST`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-6291 | `ADEMPIERE__R_CONTACTINTEREST`.`R_INTERESTAREA_ID` references ADEMPIERE__R_INTERESTAREA."R_INTERESTAREA_ID". | relationships → ADEMPIERE__R_INTERESTAREA."R_INTERESTAREA_ID": not run |

## Error handling

- No row is dropped by a filter.
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_CONTACTINTEREST` — [model page](../../target/silver/tables/adempiere__r_contactinterest.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_contactinterest-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

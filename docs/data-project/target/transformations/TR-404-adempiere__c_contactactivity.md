---
title: "TR-404 ADEMPIERE__C_CONTACTACTIVITY"
order: 803
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.20600a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-404 ADEMPIERE__C_CONTACTACTIVITY

How `silver_ADEMPIERE.C_CONTACTACTIVITY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-404 |
| Input | `bronze_idem_ADEMPIERE.C_CONTACTACTIVITY` (from [ADEMPIERE.C_CONTACTACTIVITY](../../source/data-model/c/c_contactactivity.md)) |
| Output | `silver_ADEMPIERE.C_CONTACTACTIVITY` — [model page](../../target/silver/tables/adempiere__c_contactactivity.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CONTACTACTIVITY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CONTACTACTIVITY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CONTACTACTIVITY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCOMPLETE` = computed as `CASE "ISCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_CONTACTACTIVITY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `UPDATED`, `UPDATEDBY`, `STARTDATE`, `ENDDATE`, `COMMENTS`, `SALESREP_ID` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1797 | `silver_ADEMPIERE.C_CONTACTACTIVITY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONTACTACTIVITYTYPE`, `CREATED`, `CREATEDBY`, `C_CONTACTACTIVITY_ID`, `DESCRIPTION`, `ISACTIVE`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2641 | `silver_ADEMPIERE.C_CONTACTACTIVITY` has one row per `C_CONTACTACTIVITY_ID`. | unique: not run |
| CON-267 | `ADEMPIERE__C_CONTACTACTIVITY`.`CONTACTACTIVITYTYPE`: accepted values `EM` Email, `ME` Meeting, `PC` Phone call, `TA` Task (from application code). | accepted values `EM` Email, `ME` Meeting, `PC` Phone call, `TA` Task: not run |
| CON-4574 | `ADEMPIERE__C_CONTACTACTIVITY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4575 | `ADEMPIERE__C_CONTACTACTIVITY`.`C_OPPORTUNITY_ID` references ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID". | relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID": not run |
| CON-4576 | `ADEMPIERE__C_CONTACTACTIVITY`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CONTACTACTIVITY_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_CONTACTACTIVITY` — [model page](../../target/silver/tables/adempiere__c_contactactivity.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_contactactivity-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-404 ADEMPIERE__C_CONTACTACTIVITY"
order: 803
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.cddabe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-404 ADEMPIERE__C_CONTACTACTIVITY

|  |  |
|---|---|
| ID | TR-404 |
| Input | `bronze_idem_ADEMPIERE.C_CONTACTACTIVITY` (from [ADEMPIERE.C_CONTACTACTIVITY](../../source/tables/adempiere.c_contactactivity.md)) |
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
| BR-267 | `ADEMPIERE__C_CONTACTACTIVITY`.`CONTACTACTIVITYTYPE`: accepted_values ['EM', 'ME', 'PC', 'TA'] (from application code). | accepted_values ['EM', 'ME', 'PC', 'TA']: not run |
| CON-1256 | `silver_ADEMPIERE.C_CONTACTACTIVITY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONTACTACTIVITYTYPE`, `CREATED`, `CREATEDBY`, `C_CONTACTACTIVITY_ID`, `DESCRIPTION`, `ISACTIVE`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2100 | `silver_ADEMPIERE.C_CONTACTACTIVITY` has one row per `C_CONTACTACTIVITY_ID`. | unique: not run |
| CON-4033 | `ADEMPIERE__C_CONTACTACTIVITY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4034 | `ADEMPIERE__C_CONTACTACTIVITY`.`C_OPPORTUNITY_ID` references ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID". | relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID": not run |
| CON-4035 | `ADEMPIERE__C_CONTACTACTIVITY`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CONTACTACTIVITY_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_CONTACTACTIVITY` — [model page](../../target/silver/tables/adempiere__c_contactactivity.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_contactactivity-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

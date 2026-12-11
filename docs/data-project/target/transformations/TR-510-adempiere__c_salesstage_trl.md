---
title: "TR-510 ADEMPIERE__C_SALESSTAGE_TRL"
order: 909
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.1fe8ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-510 ADEMPIERE__C_SALESSTAGE_TRL

|  |  |
|---|---|
| ID | TR-510 |
| Input | `bronze_idem_ADEMPIERE.C_SALESSTAGE_TRL` (from [ADEMPIERE.C_SALESSTAGE_TRL](../../source/tables/adempiere.c_salesstage_trl.md)) |
| Output | `silver_ADEMPIERE.C_SALESSTAGE_TRL` — [model page](../../target/silver/tables/adempiere__c_salesstage_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_SALESSTAGE_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LANGUAGE`, `C_SALESSTAGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LANGUAGE`, `C_SALESSTAGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_SALESSTAGE_ID`, `C_SALESSTAGE_TRL_UU`, `DESCRIPTION`, `NAME`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1362 | `silver_ADEMPIERE.C_SALESSTAGE_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_SALESSTAGE_ID`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2206 | `silver_ADEMPIERE.C_SALESSTAGE_TRL` has one row per `AD_LANGUAGE`, `C_SALESSTAGE_ID`. | unique combination (AD_LANGUAGE, C_SALESSTAGE_ID): not run |
| CON-4528 | `ADEMPIERE__C_SALESSTAGE_TRL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4529 | `ADEMPIERE__C_SALESSTAGE_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-4530 | `ADEMPIERE__C_SALESSTAGE_TRL`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4531 | `ADEMPIERE__C_SALESSTAGE_TRL`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4532 | `ADEMPIERE__C_SALESSTAGE_TRL`.`C_SALESSTAGE_ID` references ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID". | relationships → ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID": not run |
| CON-4533 | `ADEMPIERE__C_SALESSTAGE_TRL`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LANGUAGE, C_SALESSTAGE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_SALESSTAGE_TRL` — [model page](../../target/silver/tables/adempiere__c_salesstage_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_salesstage_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

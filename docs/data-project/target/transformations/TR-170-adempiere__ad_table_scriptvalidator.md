---
title: "TR-170 ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR"
order: 569
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d5521f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-170 ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR

|  |  |
|---|---|
| ID | TR-170 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR` (from [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR](../../source/tables/adempiere.ad_table_scriptvalidator.md)) |
| Output | `silver_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR` — [model page](../../target/silver/tables/adempiere__ad_table_scriptvalidator.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TABLE_SCRIPTVALIDATOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TABLE_SCRIPTVALIDATOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RULE_ID`, `AD_TABLE_ID`, `AD_TABLE_SCRIPTVALIDATOR_ID`, `CREATED`, `CREATEDBY`, `EVENTMODELVALIDATOR`, `SEQNO`, `UPDATED`, `UPDATEDBY`, `AD_TABLE_SCRIPTVALIDATOR_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-098 | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR`.`EVENTMODELVALIDATOR`: accepted_values ['DAAC', 'DACL', 'DACO', 'DAPO', 'DAPR', 'DARA', 'DARC', 'DAVO', 'DBAC', 'DBCL', 'DBCO', 'DBPO', 'DBPR', 'DBRA', 'DBRC', 'DBVO', 'TAC', 'TACR', 'TAD', 'TAN', 'TANR', 'TBC', 'TBD', 'TBDR', 'TBN'] (from application code). | accepted_values ['DAAC', 'DACL', 'DACO', 'DAPO', 'DAPR', 'DARA', 'DARC', 'DAVO', 'DBAC', 'DBCL', 'DBCO', 'DBPO', 'DBPR', 'DBRA', 'DBRC', 'DBVO', 'TAC', 'TACR', 'TAD', 'TAN', 'TANR', 'TBC', 'TBD', 'TBDR', 'TBN']: not run |
| CON-1023 | `silver_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RULE_ID`, `AD_TABLE_ID`, `AD_TABLE_SCRIPTVALIDATOR_ID`, `CREATED`, `CREATEDBY`, `EVENTMODELVALIDATOR`, `ISACTIVE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-1868 | `silver_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR` has one row per `AD_TABLE_SCRIPTVALIDATOR_ID`. | unique: not run |
| CON-3132 | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR`.`AD_RULE_ID` references ADEMPIERE__AD_RULE."AD_RULE_ID". | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID": not run |
| CON-3133 | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TABLE_SCRIPTVALIDATOR_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR` — [model page](../../target/silver/tables/adempiere__ad_table_scriptvalidator.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_table_scriptvalidator-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

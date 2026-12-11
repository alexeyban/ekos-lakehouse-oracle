---
title: "TR-168 ADEMPIERE__AD_TABLEVALRULE"
order: 567
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e0c5a8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-168 ADEMPIERE__AD_TABLEVALRULE

|  |  |
|---|---|
| ID | TR-168 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLEVALRULE` (from [ADEMPIERE.AD_TABLEVALRULE](../../source/tables/adempiere.ad_tablevalrule.md)) |
| Output | `silver_ADEMPIERE.AD_TABLEVALRULE` — [model page](../../target/silver/tables/adempiere__ad_tablevalrule.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLEVALRULE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TABLEVALRULE_UU`, `DESCRIPTION`, `AD_TABLE_ID`, `CODE`, `AD_ROLE_ID`, `AD_USER_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1021 | `silver_ADEMPIERE.AD_TABLEVALRULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CODE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-3121 | `ADEMPIERE__AD_TABLEVALRULE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3122 | `ADEMPIERE__AD_TABLEVALRULE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3123 | `ADEMPIERE__AD_TABLEVALRULE`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3124 | `ADEMPIERE__AD_TABLEVALRULE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3125 | `ADEMPIERE__AD_TABLEVALRULE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3126 | `ADEMPIERE__AD_TABLEVALRULE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3127 | `ADEMPIERE__AD_TABLEVALRULE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TABLEVALRULE` — [model page](../../target/silver/tables/adempiere__ad_tablevalrule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_tablevalrule-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

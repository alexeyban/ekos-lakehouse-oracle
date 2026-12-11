---
title: "TR-435 ADEMPIERE__C_INTERORG_ACCT"
order: 834
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0efda9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-435 ADEMPIERE__C_INTERORG_ACCT

|  |  |
|---|---|
| ID | TR-435 |
| Input | `bronze_idem_ADEMPIERE.C_INTERORG_ACCT` (from [ADEMPIERE.C_INTERORG_ACCT](../../source/tables/adempiere.c_interorg_acct.md)) |
| Output | `silver_ADEMPIERE.C_INTERORG_ACCT` — [model page](../../target/silver/tables/adempiere__c_interorg_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INTERORG_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ACCTSCHEMA_ID`, `AD_ORG_ID`, `AD_ORGTO_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ACCTSCHEMA_ID`, `AD_ORG_ID`, `AD_ORGTO_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_ACCTSCHEMA_ID`, `AD_ORG_ID`, `AD_ORGTO_ID`, `AD_CLIENT_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `INTERCOMPANYDUETO_ACCT`, `INTERCOMPANYDUEFROM_ACCT`, `C_INTERORG_ACCT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1287 | `silver_ADEMPIERE.C_INTERORG_ACCT`: `AD_CLIENT_ID`, `AD_ORGTO_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `INTERCOMPANYDUEFROM_ACCT`, `INTERCOMPANYDUETO_ACCT`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2131 | `silver_ADEMPIERE.C_INTERORG_ACCT` has one row per `C_ACCTSCHEMA_ID`, `AD_ORG_ID`, `AD_ORGTO_ID`. | unique combination (C_ACCTSCHEMA_ID, AD_ORG_ID, AD_ORGTO_ID): not run |
| CON-4129 | `ADEMPIERE__C_INTERORG_ACCT`.`AD_ORGTO_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4130 | `ADEMPIERE__C_INTERORG_ACCT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4131 | `ADEMPIERE__C_INTERORG_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4132 | `ADEMPIERE__C_INTERORG_ACCT`.`INTERCOMPANYDUEFROM_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4133 | `ADEMPIERE__C_INTERORG_ACCT`.`INTERCOMPANYDUETO_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ACCTSCHEMA_ID, AD_ORG_ID, AD_ORGTO_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_INTERORG_ACCT` — [model page](../../target/silver/tables/adempiere__c_interorg_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_interorg_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

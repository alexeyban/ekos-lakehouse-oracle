---
title: "TR-452 ADEMPIERE__C_OPPORTUNITY"
order: 851
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.062861
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-452 ADEMPIERE__C_OPPORTUNITY

|  |  |
|---|---|
| ID | TR-452 |
| Input | `bronze_idem_ADEMPIERE.C_OPPORTUNITY` (from [ADEMPIERE.C_OPPORTUNITY](../../source/tables/adempiere.c_opportunity.md)) |
| Output | `silver_ADEMPIERE.C_OPPORTUNITY` — [model page](../../target/silver/tables/adempiere__c_opportunity.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_OPPORTUNITY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_OPPORTUNITY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_OPPORTUNITY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_OPPORTUNITY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `C_BPARTNER_ID`, `AD_USER_ID`, `C_CAMPAIGN_ID` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1304 | `silver_ADEMPIERE.C_OPPORTUNITY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_CURRENCY_ID`, `C_OPPORTUNITY_ID`, `C_SALESSTAGE_ID`, `DOCUMENTNO`, `EXPECTEDCLOSEDATE`, `ISACTIVE`, `OPPORTUNITYAMT`, `PROBABILITY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2148 | `silver_ADEMPIERE.C_OPPORTUNITY` has one row per `C_OPPORTUNITY_ID`. | unique: not run |
| CON-4233 | `ADEMPIERE__C_OPPORTUNITY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4234 | `ADEMPIERE__C_OPPORTUNITY`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4235 | `ADEMPIERE__C_OPPORTUNITY`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4236 | `ADEMPIERE__C_OPPORTUNITY`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4237 | `ADEMPIERE__C_OPPORTUNITY`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4238 | `ADEMPIERE__C_OPPORTUNITY`.`C_SALESSTAGE_ID` references ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID". | relationships → ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID": not run |
| CON-4239 | `ADEMPIERE__C_OPPORTUNITY`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_OPPORTUNITY_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_OPPORTUNITY` — [model page](../../target/silver/tables/adempiere__c_opportunity.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_opportunity-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

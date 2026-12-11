---
title: "TR-498 ADEMPIERE__C_RFQ"
order: 897
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.4408e2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-498 ADEMPIERE__C_RFQ

|  |  |
|---|---|
| ID | TR-498 |
| Input | `bronze_idem_ADEMPIERE.C_RFQ` (from [ADEMPIERE.C_RFQ](../../source/tables/adempiere.c_rfq.md)) |
| Output | `silver_ADEMPIERE.C_RFQ` — [model page](../../target/silver/tables/adempiere__c_rfq.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQ`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQ_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQ_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISRFQRESPONSEACCEPTED` = computed as `CASE "ISRFQRESPONSEACCEPTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISQUOTETOTALAMT` = computed as `CASE "ISQUOTETOTALAMT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISQUOTEALLQTY` = computed as `CASE "ISQUOTEALLQTY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISINVITEDVENDORSONLY` = computed as `CASE "ISINVITEDVENDORSONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `C_RFQ_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `C_RFQ_TOPIC_ID`, `C_CURRENCY_ID` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-337 | `ADEMPIERE__C_RFQ`.`QUOTETYPE`: accepted_values ['A', 'S', 'T'] (from application code). | accepted_values ['A', 'S', 'T']: not run |
| CON-1350 | `silver_ADEMPIERE.C_RFQ`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_RFQ_ID`, `C_RFQ_TOPIC_ID`, `DATERESPONSE`, `DOCUMENTNO`, `ISACTIVE`, `ISINVITEDVENDORSONLY`, `ISQUOTEALLQTY`, `ISQUOTETOTALAMT`, `ISRFQRESPONSEACCEPTED`, `ISSELFSERVICE`, `NAME`, `PROCESSED`, `QUOTETYPE`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-2194 | `silver_ADEMPIERE.C_RFQ` has one row per `C_RFQ_ID`. | unique: not run |
| CON-4491 | `ADEMPIERE__C_RFQ`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4492 | `ADEMPIERE__C_RFQ`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4493 | `ADEMPIERE__C_RFQ`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4494 | `ADEMPIERE__C_RFQ`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4495 | `ADEMPIERE__C_RFQ`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4496 | `ADEMPIERE__C_RFQ`.`C_RFQ_TOPIC_ID` references ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID". | relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID": not run |
| CON-4497 | `ADEMPIERE__C_RFQ`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQ_ID; rows deleted in the source (tombstones).
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_RFQ` — [model page](../../target/silver/tables/adempiere__c_rfq.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_rfq-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

---
title: "TR-514 ADEMPIERE__C_SUBSCRIPTION"
order: 913
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4cadf2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-514 ADEMPIERE__C_SUBSCRIPTION

How `silver_ADEMPIERE.C_SUBSCRIPTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-514 |
| Input | `bronze_idem_ADEMPIERE.C_SUBSCRIPTION` (from [ADEMPIERE.C_SUBSCRIPTION](../../source/data-model/c/c_subscription.md)) |
| Output | `silver_ADEMPIERE.C_SUBSCRIPTION` — [model page](../../target/silver/tables/adempiere__c_subscription.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_SUBSCRIPTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_SUBSCRIPTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_SUBSCRIPTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDUE` = computed as `CASE "ISDUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_SUBSCRIPTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `C_BPARTNER_ID`, `M_PRODUCT_ID`, `C_SUBSCRIPTIONTYPE_ID`, `STARTDATE` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1907 | `silver_ADEMPIERE.C_SUBSCRIPTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_SUBSCRIPTIONTYPE_ID`, `C_SUBSCRIPTION_ID`, `ISACTIVE`, `ISDUE`, `M_PRODUCT_ID`, `NAME`, `PAIDUNTILDATE`, `RENEWALDATE`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2751 | `silver_ADEMPIERE.C_SUBSCRIPTION` has one row per `C_SUBSCRIPTION_ID`. | unique: not run |
| CON-5079 | `ADEMPIERE__C_SUBSCRIPTION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5080 | `ADEMPIERE__C_SUBSCRIPTION`.`C_SUBSCRIPTIONTYPE_ID` references ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID". | relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID": not run |
| CON-5081 | `ADEMPIERE__C_SUBSCRIPTION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_SUBSCRIPTION_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_SUBSCRIPTION` — [model page](../../target/silver/tables/adempiere__c_subscription.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_subscription-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

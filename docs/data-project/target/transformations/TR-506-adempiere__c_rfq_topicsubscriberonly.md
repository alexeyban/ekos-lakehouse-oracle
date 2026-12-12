---
title: "TR-506 ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY"
order: 905
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.baf21d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-506 ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY

How `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-506 |
| Input | `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` (from [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY](../../source/data-model/c/c_rfq_topicsubscriberonly.md)) |
| Output | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` — [model page](../../target/silver/tables/adempiere__c_rfq_topicsubscriberonly.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQ_TOPICSUBSCRIBERONLY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQ_TOPICSUBSCRIBERONLY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_RFQ_TOPICSUBSCRIBERONLY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RFQ_TOPICSUBSCRIBER_ID`, `DESCRIPTION`, `M_PRODUCT_ID`, `M_PRODUCT_CATEGORY_ID`, `C_RFQ_TOPICSUBSCRIBERONLY_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1899 | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RFQ_TOPICSUBSCRIBERONLY_ID`, `C_RFQ_TOPICSUBSCRIBER_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2743 | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` has one row per `C_RFQ_TOPICSUBSCRIBERONLY_ID`. | unique: not run |
| CON-5059 | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY`.`C_RFQ_TOPICSUBSCRIBER_ID` references ADEMPIERE__C_RFQ_TOPICSUBSCRIBER."C_RFQ_TOPICSUBSCRIBER_ID". | relationships → ADEMPIERE__C_RFQ_TOPICSUBSCRIBER."C_RFQ_TOPICSUBSCRIBER_ID": not run |
| CON-5060 | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-5061 | `ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQ_TOPICSUBSCRIBERONLY_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` — [model page](../../target/silver/tables/adempiere__c_rfq_topicsubscriberonly.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_rfq_topicsubscriberonly-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

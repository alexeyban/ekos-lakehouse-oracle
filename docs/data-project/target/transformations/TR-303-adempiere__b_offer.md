---
title: "TR-303 ADEMPIERE__B_OFFER"
order: 702
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1dff72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-303 ADEMPIERE__B_OFFER

How `silver_ADEMPIERE.B_OFFER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-303 |
| Input | `bronze_idem_ADEMPIERE.B_OFFER` (from [ADEMPIERE.B_OFFER](../../source/data-model/b/b_offer.md)) |
| Output | `silver_ADEMPIERE.B_OFFER` — [model page](../../target/silver/tables/adempiere__b_offer.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.B_OFFER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `B_OFFER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `B_OFFER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISWILLINGTOCOMMIT` = computed as `CASE "ISWILLINGTOCOMMIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `B_OFFER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `B_TOPIC_ID`, `AD_USER_ID`, `B_SELLERFUNDS_ID`, `TEXTMSG` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1697 | `silver_ADEMPIERE.B_OFFER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `B_OFFER_ID`, `B_SELLERFUNDS_ID`, `B_TOPIC_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISWILLINGTOCOMMIT`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2541 | `silver_ADEMPIERE.B_OFFER` has one row per `B_OFFER_ID`. | unique: not run |
| CON-4145 | `ADEMPIERE__B_OFFER`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run<br>relationships → ADEMPIERE__B_SELLER."AD_USER_ID": not run |
| CON-4146 | `ADEMPIERE__B_OFFER`.`B_SELLERFUNDS_ID` references ADEMPIERE__B_SELLERFUNDS."B_SELLERFUNDS_ID". | relationships → ADEMPIERE__B_SELLERFUNDS."B_SELLERFUNDS_ID": not run |
| CON-4147 | `ADEMPIERE__B_OFFER`.`B_TOPIC_ID` references ADEMPIERE__B_TOPIC."B_TOPIC_ID". | relationships → ADEMPIERE__B_TOPIC."B_TOPIC_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each B_OFFER_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.B_OFFER` — [model page](../../target/silver/tables/adempiere__b_offer.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__b_offer-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

---
title: "TR-542 ADEMPIERE__DD_NETWORKDISTRIBUTION"
order: 941
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.adfac5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-542 ADEMPIERE__DD_NETWORKDISTRIBUTION

How `silver_ADEMPIERE.DD_NETWORKDISTRIBUTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-542 |
| Input | `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTION` (from [ADEMPIERE.DD_NETWORKDISTRIBUTION](../../source/data-model/dd/dd_networkdistribution.md)) |
| Output | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTION` — [model page](../../target/silver/tables/adempiere__dd_networkdistribution.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `DD_NETWORKDISTRIBUTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `DD_NETWORKDISTRIBUTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `VALIDFROM`, `AD_ORG_ID`, `COPYFROM`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALIDTO`, `DD_NETWORKDISTRIBUTION_ID`, `AD_CLIENT_ID`, `HELP`, `M_CHANGENOTICE_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1934 | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DD_NETWORKDISTRIBUTION_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-2778 | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTION` has one row per `DD_NETWORKDISTRIBUTION_ID`. | unique: not run |
| CON-5171 | `ADEMPIERE__DD_NETWORKDISTRIBUTION`.`M_CHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each DD_NETWORKDISTRIBUTION_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.DD_NETWORKDISTRIBUTION` — [model page](../../target/silver/tables/adempiere__dd_networkdistribution.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__dd_networkdistribution-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

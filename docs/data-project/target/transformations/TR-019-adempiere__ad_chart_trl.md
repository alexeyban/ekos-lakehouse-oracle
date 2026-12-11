---
title: "TR-019 ADEMPIERE__AD_CHART_TRL"
order: 418
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ec9067
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-019 ADEMPIERE__AD_CHART_TRL

|  |  |
|---|---|
| ID | TR-019 |
| Input | `bronze_idem_ADEMPIERE.AD_CHART_TRL` (from [ADEMPIERE.AD_CHART_TRL](../../source/tables/adempiere.ad_chart_trl.md)) |
| Output | `silver_ADEMPIERE.AD_CHART_TRL` — [model page](../../target/silver/tables/adempiere__ad_chart_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CHART_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_CHART_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_CHART_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CHART_ID`, `AD_CHART_TRL_UU`, `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `UPDATED`, `UPDATEDBY`, `DOMAINLABEL` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1718 | `silver_ADEMPIERE.AD_CHART_TRL` has one row per `AD_CHART_ID`, `AD_LANGUAGE`. | unique combination (AD_CHART_ID, AD_LANGUAGE): not run |
| CON-2583 | `ADEMPIERE__AD_CHART_TRL`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID". | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID": not run |
| CON-2584 | `ADEMPIERE__AD_CHART_TRL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2585 | `ADEMPIERE__AD_CHART_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-2586 | `ADEMPIERE__AD_CHART_TRL`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2587 | `ADEMPIERE__AD_CHART_TRL`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2588 | `ADEMPIERE__AD_CHART_TRL`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-872 | `silver_ADEMPIERE.AD_CHART_TRL`: `AD_CHART_ID`, `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_CHART_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_CHART_TRL` — [model page](../../target/silver/tables/adempiere__ad_chart_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_chart_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

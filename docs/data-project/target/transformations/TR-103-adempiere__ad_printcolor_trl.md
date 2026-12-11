---
title: "TR-103 ADEMPIERE__AD_PRINTCOLOR_TRL"
order: 502
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b5f3f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-103 ADEMPIERE__AD_PRINTCOLOR_TRL

|  |  |
|---|---|
| ID | TR-103 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTCOLOR_TRL` (from [ADEMPIERE.AD_PRINTCOLOR_TRL](../../source/tables/adempiere.ad_printcolor_trl.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTCOLOR_TRL` — [model page](../../target/silver/tables/adempiere__ad_printcolor_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTCOLOR_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LANGUAGE`, `AD_PRINTCOLOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LANGUAGE`, `AD_PRINTCOLOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `AD_PRINTCOLOR_ID`, `AD_PRINTCOLOR_TRL_UU`, `CREATED`, `CREATEDBY`, `NAME`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1802 | `silver_ADEMPIERE.AD_PRINTCOLOR_TRL` has one row per `AD_LANGUAGE`, `AD_PRINTCOLOR_ID`. | unique combination (AD_LANGUAGE, AD_PRINTCOLOR_ID): not run |
| CON-2885 | `ADEMPIERE__AD_PRINTCOLOR_TRL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2886 | `ADEMPIERE__AD_PRINTCOLOR_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-2887 | `ADEMPIERE__AD_PRINTCOLOR_TRL`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2888 | `ADEMPIERE__AD_PRINTCOLOR_TRL`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-2889 | `ADEMPIERE__AD_PRINTCOLOR_TRL`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2890 | `ADEMPIERE__AD_PRINTCOLOR_TRL`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-956 | `silver_ADEMPIERE.AD_PRINTCOLOR_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `AD_PRINTCOLOR_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LANGUAGE, AD_PRINTCOLOR_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PRINTCOLOR_TRL` — [model page](../../target/silver/tables/adempiere__ad_printcolor_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_printcolor_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

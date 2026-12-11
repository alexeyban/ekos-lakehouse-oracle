---
title: "TR-047 ADEMPIERE__AD_FORM_ACCESS"
order: 446
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.dc8b87
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-047 ADEMPIERE__AD_FORM_ACCESS

|  |  |
|---|---|
| ID | TR-047 |
| Input | `bronze_idem_ADEMPIERE.AD_FORM_ACCESS` (from [ADEMPIERE.AD_FORM_ACCESS](../../source/tables/adempiere.ad_form_access.md)) |
| Output | `silver_ADEMPIERE.AD_FORM_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_form_access.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FORM_ACCESS`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISREADWRITE` = computed as `CASE "ISREADWRITE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_FORM_ID`, `AD_ROLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_FORM_ACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1746 | `silver_ADEMPIERE.AD_FORM_ACCESS` has one row per `AD_FORM_ID`, `AD_ROLE_ID`. | unique combination (AD_FORM_ID, AD_ROLE_ID): not run |
| CON-2692 | `ADEMPIERE__AD_FORM_ACCESS`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-2693 | `ADEMPIERE__AD_FORM_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-900 | `silver_ADEMPIERE.AD_FORM_ACCESS`: `AD_CLIENT_ID`, `AD_FORM_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISREADWRITE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- No row is dropped by a filter.
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_FORM_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_form_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_form_access-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

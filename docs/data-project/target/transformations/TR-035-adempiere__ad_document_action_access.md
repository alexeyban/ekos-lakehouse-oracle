---
title: "TR-035 ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS"
order: 434
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0ed61a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-035 ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS

How `silver_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-035 |
| Input | `bronze_idem_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS` (from [ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md)) |
| Output | `silver_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_document_action_access.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_DOCTYPE_ID`, `AD_ROLE_ID`, `AD_REF_LIST_ID`, `AD_DOCUMENT_ACTION_ACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1429 | `silver_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REF_LIST_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2275 | `silver_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS` has one row per `AD_ROLE_ID`, `C_DOCTYPE_ID`, `AD_REF_LIST_ID`. | unique combination (AD_ROLE_ID, C_DOCTYPE_ID, AD_REF_LIST_ID): not run |
| CON-3200 | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS`.`AD_REF_LIST_ID` references ADEMPIERE__AD_REF_LIST."AD_REF_LIST_ID". | relationships → ADEMPIERE__AD_REF_LIST."AD_REF_LIST_ID": not run |
| CON-3201 | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3202 | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_document_action_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_document_action_access-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

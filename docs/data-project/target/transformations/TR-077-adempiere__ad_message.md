---
title: "TR-077 ADEMPIERE__AD_MESSAGE"
order: 476
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e3fec6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-077 ADEMPIERE__AD_MESSAGE

How `silver_ADEMPIERE.AD_MESSAGE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-077 |
| Input | `bronze_idem_ADEMPIERE.AD_MESSAGE` (from [ADEMPIERE.AD_MESSAGE](../../source/data-model/ad/ad_message.md)) |
| Output | `silver_ADEMPIERE.AD_MESSAGE` — [model page](../../target/silver/tables/adempiere__ad_message.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_MESSAGE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_MESSAGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `MSGTEXT`, `MSGTIP`, `MSGTYPE`, `ENTITYTYPE` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-043 | `ADEMPIERE__AD_MESSAGE`.`MSGTYPE`: accepted values `E` Error, `I` Information, `M` Menu (from application code). | accepted values `E` Error, `I` Information, `M` Menu: not run |
| CON-1471 | `silver_ADEMPIERE.AD_MESSAGE`: `AD_CLIENT_ID`, `AD_MESSAGE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `MSGTEXT`, `MSGTYPE`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-2317 | `silver_ADEMPIERE.AD_MESSAGE` has one row per `AD_MESSAGE_ID`. | unique: not run |
| CON-3338 | `ADEMPIERE__AD_MESSAGE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3339 | `ADEMPIERE__AD_MESSAGE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3340 | `ADEMPIERE__AD_MESSAGE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_MESSAGE` — [model page](../../target/silver/tables/adempiere__ad_message.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_message-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

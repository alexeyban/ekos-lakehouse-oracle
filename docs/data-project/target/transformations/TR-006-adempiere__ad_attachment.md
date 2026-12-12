---
title: "TR-006 ADEMPIERE__AD_ATTACHMENT"
order: 405
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.691773
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-006 ADEMPIERE__AD_ATTACHMENT

How `silver_ADEMPIERE.AD_ATTACHMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-006 |
| Input | `bronze_idem_ADEMPIERE.AD_ATTACHMENT` (from [ADEMPIERE.AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md)) |
| Output | `silver_ADEMPIERE.AD_ATTACHMENT` — [model page](../../target/silver/tables/adempiere__ad_attachment.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ATTACHMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ATTACHMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ATTACHMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_ATTACHMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TABLE_ID`, `RECORD_ID`, `TITLE`, `BINARYDATA`, `TEXTMSG` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-001 | `ADEMPIERE__AD_ATTACHMENT`.`TITLE`: accepted values `.` None, `laf` List in Attachment File, `xml` List in XML, `zip` List in ZIP file (from application code). | accepted values `.` None, `laf` List in Attachment File, `xml` List in XML, `zip` List in ZIP file: not run |
| CON-1400 | `silver_ADEMPIERE.AD_ATTACHMENT`: `AD_ATTACHMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `TITLE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2246 | `silver_ADEMPIERE.AD_ATTACHMENT` has one row per `AD_ATTACHMENT_ID`. | unique: not run |
| CON-3096 | `ADEMPIERE__AD_ATTACHMENT`.`AD_STORAGEPROVIDER_ID` references ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID". | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID": not run |
| CON-3097 | `ADEMPIERE__AD_ATTACHMENT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ATTACHMENT_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_ATTACHMENT` — [model page](../../target/silver/tables/adempiere__ad_attachment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_attachment-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

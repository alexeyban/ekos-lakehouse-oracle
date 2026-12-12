---
title: "TR-008 ADEMPIERE__AD_ATTRIBUTE"
order: 407
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ec329c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-008 ADEMPIERE__AD_ATTRIBUTE

How `silver_ADEMPIERE.AD_ATTRIBUTE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-008 |
| Input | `bronze_idem_ADEMPIERE.AD_ATTRIBUTE` (from [ADEMPIERE.AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md)) |
| Output | `silver_ADEMPIERE.AD_ATTRIBUTE` — [model page](../../target/silver/tables/adempiere__ad_attribute.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ATTRIBUTE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ATTRIBUTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ATTRIBUTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 8 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISREADONLY`, `ISUPDATEABLE`, `ISMANDATORY`, `ISENCRYPTED`, `ISSAMELINE`, `ISHEADING`, `ISFIELDONLY`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_ATTRIBUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TABLE_ID`, `AD_REFERENCE_ID` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1402 | `silver_ADEMPIERE.AD_ATTRIBUTE`: `AD_ATTRIBUTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISENCRYPTED`, `ISFIELDONLY`, `ISHEADING`, `ISMANDATORY`, `ISREADONLY`, `ISSAMELINE`, `ISUPDATEABLE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2248 | `silver_ADEMPIERE.AD_ATTRIBUTE` has one row per `AD_ATTRIBUTE_ID`. | unique: not run |
| CON-3100 | `ADEMPIERE__AD_ATTRIBUTE`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3101 | `ADEMPIERE__AD_ATTRIBUTE`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3102 | `ADEMPIERE__AD_ATTRIBUTE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3103 | `ADEMPIERE__AD_ATTRIBUTE`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ATTRIBUTE_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ATTRIBUTE` — [model page](../../target/silver/tables/adempiere__ad_attribute.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_attribute-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

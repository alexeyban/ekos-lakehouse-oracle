---
title: "TR-152 ADEMPIERE__AD_SEQUENCE"
order: 551
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b12024
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-152 ADEMPIERE__AD_SEQUENCE

How `silver_ADEMPIERE.AD_SEQUENCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-152 |
| Input | `bronze_idem_ADEMPIERE.AD_SEQUENCE` (from [ADEMPIERE.AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)) |
| Output | `silver_ADEMPIERE.AD_SEQUENCE` — [model page](../../target/silver/tables/adempiere__ad_sequence.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SEQUENCE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISAUTOSEQUENCE`, `ISAUDITED`, `ISTABLEID`, `STARTNEWYEAR`, `STARTNEWMONTH`, `ISORGLEVELSEQUENCE`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_SEQUENCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `VFORMAT`, `INCREMENTNO`, `STARTNO` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1546 | `silver_ADEMPIERE.AD_SEQUENCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SEQUENCE_ID`, `CREATED`, `CREATEDBY`, `CURRENTNEXT`, `CURRENTNEXTSYS`, `INCREMENTNO`, `ISAUTOSEQUENCE`, `ISORGLEVELSEQUENCE`, `NAME`, `STARTNEWMONTH`, `STARTNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2392 | `silver_ADEMPIERE.AD_SEQUENCE` has one row per `AD_SEQUENCE_ID`. | unique: not run |
| CON-3606 | `ADEMPIERE__AD_SEQUENCE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3607 | `ADEMPIERE__AD_SEQUENCE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |

## Error handling

- No row is dropped by a filter.
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_SEQUENCE` — [model page](../../target/silver/tables/adempiere__ad_sequence.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_sequence-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

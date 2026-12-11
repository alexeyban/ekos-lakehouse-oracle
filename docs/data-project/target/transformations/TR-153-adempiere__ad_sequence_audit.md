---
title: "TR-153 ADEMPIERE__AD_SEQUENCE_AUDIT"
order: 552
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e070cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-153 ADEMPIERE__AD_SEQUENCE_AUDIT

|  |  |
|---|---|
| ID | TR-153 |
| Input | `bronze_idem_ADEMPIERE.AD_SEQUENCE_AUDIT` (from [ADEMPIERE.AD_SEQUENCE_AUDIT](../../source/tables/adempiere.ad_sequence_audit.md)) |
| Output | `silver_ADEMPIERE.AD_SEQUENCE_AUDIT` — [model page](../../target/silver/tables/adempiere__ad_sequence_audit.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SEQUENCE_AUDIT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_SEQUENCE_ID`, `DOCUMENTNO` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_SEQUENCE_ID`, `DOCUMENTNO` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_SEQUENCE_ID`, `DOCUMENTNO`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TABLE_ID`, `RECORD_ID`, `AD_SEQUENCE_AUDIT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1006 | `silver_ADEMPIERE.AD_SEQUENCE_AUDIT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SEQUENCE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `DOCUMENTNO`, `ISACTIVE`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1852 | `silver_ADEMPIERE.AD_SEQUENCE_AUDIT` has one row per `AD_SEQUENCE_ID`, `DOCUMENTNO`. | unique combination (AD_SEQUENCE_ID, DOCUMENTNO): not run |
| CON-3067 | `ADEMPIERE__AD_SEQUENCE_AUDIT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3068 | `ADEMPIERE__AD_SEQUENCE_AUDIT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3069 | `ADEMPIERE__AD_SEQUENCE_AUDIT`.`AD_SEQUENCE_ID` references ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID". | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID": not run |
| CON-3070 | `ADEMPIERE__AD_SEQUENCE_AUDIT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SEQUENCE_ID, DOCUMENTNO; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_SEQUENCE_AUDIT` — [model page](../../target/silver/tables/adempiere__ad_sequence_audit.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_sequence_audit-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

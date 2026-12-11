---
title: "TR-482 ADEMPIERE__C_PROJECTISSUEMA"
order: 881
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.914c91
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-482 ADEMPIERE__C_PROJECTISSUEMA

|  |  |
|---|---|
| ID | TR-482 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTISSUEMA` (from [ADEMPIERE.C_PROJECTISSUEMA](../../source/tables/adempiere.c_projectissuema.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTISSUEMA` — [model page](../../target/silver/tables/adempiere__c_projectissuema.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTISSUEMA`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PROJECTISSUE_ID`, `M_ATTRIBUTESETINSTANCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PROJECTISSUE_ID`, `M_ATTRIBUTESETINSTANCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_PROJECTISSUE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `MOVEMENTQTY`, `C_PROJECTISSUEMA_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1334 | `silver_ADEMPIERE.C_PROJECTISSUEMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PROJECTISSUE_ID`, `ISACTIVE`, `MOVEMENTQTY`, `M_ATTRIBUTESETINSTANCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2178 | `silver_ADEMPIERE.C_PROJECTISSUEMA` has one row per `C_PROJECTISSUE_ID`, `M_ATTRIBUTESETINSTANCE_ID`. | unique combination (C_PROJECTISSUE_ID, M_ATTRIBUTESETINSTANCE_ID): not run |
| CON-4430 | `ADEMPIERE__C_PROJECTISSUEMA`.`C_PROJECTISSUE_ID` references ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID". | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID": not run |
| CON-4431 | `ADEMPIERE__C_PROJECTISSUEMA`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PROJECTISSUE_ID, M_ATTRIBUTESETINSTANCE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_PROJECTISSUEMA` — [model page](../../target/silver/tables/adempiere__c_projectissuema.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_projectissuema-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

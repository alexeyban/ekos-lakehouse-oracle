---
title: "TR-422 ADEMPIERE__C_DOCTYPECOUNTER"
order: 821
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b9ffbe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-422 ADEMPIERE__C_DOCTYPECOUNTER

|  |  |
|---|---|
| ID | TR-422 |
| Input | `bronze_idem_ADEMPIERE.C_DOCTYPECOUNTER` (from [ADEMPIERE.C_DOCTYPECOUNTER](../../source/tables/adempiere.c_doctypecounter.md)) |
| Output | `silver_ADEMPIERE.C_DOCTYPECOUNTER` — [model page](../../target/silver/tables/adempiere__c_doctypecounter.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DOCTYPECOUNTER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DOCTYPECOUNTER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DOCTYPECOUNTER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISCREATECOUNTER` = computed as `CASE "ISCREATECOUNTER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_DOCTYPECOUNTER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `C_DOCTYPE_ID`, `COUNTER_C_DOCTYPE_ID`, `DOCACTION` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-274 | `ADEMPIERE__C_DOCTYPECOUNTER`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| CON-1274 | `silver_ADEMPIERE.C_DOCTYPECOUNTER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPECOUNTER_ID`, `C_DOCTYPE_ID`, `ISACTIVE`, `ISCREATECOUNTER`, `ISVALID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2118 | `silver_ADEMPIERE.C_DOCTYPECOUNTER` has one row per `C_DOCTYPECOUNTER_ID`. | unique: not run |
| CON-4095 | `ADEMPIERE__C_DOCTYPECOUNTER`.`COUNTER_C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4096 | `ADEMPIERE__C_DOCTYPECOUNTER`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DOCTYPECOUNTER_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_DOCTYPECOUNTER` — [model page](../../target/silver/tables/adempiere__c_doctypecounter.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_doctypecounter-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

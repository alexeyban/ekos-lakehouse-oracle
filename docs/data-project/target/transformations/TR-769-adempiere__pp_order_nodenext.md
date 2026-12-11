---
title: "TR-769 ADEMPIERE__PP_ORDER_NODENEXT"
order: 1168
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.865541
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-769 ADEMPIERE__PP_ORDER_NODENEXT

|  |  |
|---|---|
| ID | TR-769 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_NODENEXT` (from [ADEMPIERE.PP_ORDER_NODENEXT](../../source/tables/adempiere.pp_order_nodenext.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_NODENEXT` — [model page](../../target/silver/tables/adempiere__pp_order_nodenext.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_NODENEXT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_NODENEXT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_NODENEXT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSTDUSERWORKFLOW` = computed as `CASE "ISSTDUSERWORKFLOW" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NEXT_ID`, `AD_WF_NODE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ENTITYTYPE`, `PP_ORDER_ID`, `PP_ORDER_NEXT_ID`, `PP_ORDER_NODENEXT_ID`, `PP_ORDER_NODE_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1619 | `silver_ADEMPIERE.PP_ORDER_NODENEXT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `CREATED`, `ENTITYTYPE`, `ISACTIVE`, `PP_ORDER_ID`, `PP_ORDER_NODENEXT_ID`, `PP_ORDER_NODE_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2462 | `silver_ADEMPIERE.PP_ORDER_NODENEXT` has one row per `PP_ORDER_NODENEXT_ID`. | unique: not run |
| CON-5688 | `ADEMPIERE__PP_ORDER_NODENEXT`.`AD_WF_NEXT_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-5689 | `ADEMPIERE__PP_ORDER_NODENEXT`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-5690 | `ADEMPIERE__PP_ORDER_NODENEXT`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-5691 | `ADEMPIERE__PP_ORDER_NODENEXT`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |
| CON-5692 | `ADEMPIERE__PP_ORDER_NODENEXT`.`PP_ORDER_NEXT_ID` references ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID". | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID": not run |
| CON-5693 | `ADEMPIERE__PP_ORDER_NODENEXT`.`PP_ORDER_NODE_ID` references ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID". | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_NODENEXT_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_NODENEXT` — [model page](../../target/silver/tables/adempiere__pp_order_nodenext.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_order_nodenext-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

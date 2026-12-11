---
title: "TR-226 ADEMPIERE__AD_WF_NODE_PARA"
order: 625
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c0bdce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-226 ADEMPIERE__AD_WF_NODE_PARA

|  |  |
|---|---|
| ID | TR-226 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_NODE_PARA` (from [ADEMPIERE.AD_WF_NODE_PARA](../../source/tables/adempiere.ad_wf_node_para.md)) |
| Output | `silver_ADEMPIERE.AD_WF_NODE_PARA` — [model page](../../target/silver/tables/adempiere__ad_wf_node_para.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_NODE_PARA`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_WF_NODE_PARA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WF_NODE_ID`, `ATTRIBUTENAME`, `AD_PROCESS_PARA_ID`, `DESCRIPTION`, `ATTRIBUTEVALUE` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1079 | `silver_ADEMPIERE.AD_WF_NODE_PARA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `AD_WF_NODE_PARA_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1924 | `silver_ADEMPIERE.AD_WF_NODE_PARA` has one row per `AD_WF_NODE_PARA_ID`. | unique: not run |
| CON-3328 | `ADEMPIERE__AD_WF_NODE_PARA`.`AD_PROCESS_PARA_ID` references ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID". | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID": not run |
| CON-3329 | `ADEMPIERE__AD_WF_NODE_PARA`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3330 | `ADEMPIERE__AD_WF_NODE_PARA`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_WF_NODE_PARA` — [model page](../../target/silver/tables/adempiere__ad_wf_node_para.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_wf_node_para-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

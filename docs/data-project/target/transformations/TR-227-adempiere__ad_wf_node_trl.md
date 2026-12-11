---
title: "TR-227 ADEMPIERE__AD_WF_NODE_TRL"
order: 626
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6898f3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-227 ADEMPIERE__AD_WF_NODE_TRL

|  |  |
|---|---|
| ID | TR-227 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_NODE_TRL` (from [ADEMPIERE.AD_WF_NODE_TRL](../../source/tables/adempiere.ad_wf_node_trl.md)) |
| Output | `silver_ADEMPIERE.AD_WF_NODE_TRL` — [model page](../../target/silver/tables/adempiere__ad_wf_node_trl.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_NODE_TRL`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_LANGUAGE`, `AD_WF_NODE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_WF_NODE_TRL_UU`, `HELP`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1080 | `silver_ADEMPIERE.AD_WF_NODE_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1925 | `silver_ADEMPIERE.AD_WF_NODE_TRL` has one row per `AD_LANGUAGE`, `AD_WF_NODE_ID`. | unique combination (AD_LANGUAGE, AD_WF_NODE_ID): not run |
| CON-3331 | `ADEMPIERE__AD_WF_NODE_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-3332 | `ADEMPIERE__AD_WF_NODE_TRL`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_WF_NODE_TRL` — [model page](../../target/silver/tables/adempiere__ad_wf_node_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_wf_node_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->

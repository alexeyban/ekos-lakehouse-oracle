---
title: "TR-225 ADEMPIERE__AD_WF_NODENEXT"
order: 624
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6ceb44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-225 ADEMPIERE__AD_WF_NODENEXT

How `silver_ADEMPIERE.AD_WF_NODENEXT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-225 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_NODENEXT` (from [ADEMPIERE.AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md)) |
| Output | `silver_ADEMPIERE.AD_WF_NODENEXT` — [model page](../../target/silver/tables/adempiere__ad_wf_nodenext.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_NODENEXT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSTDUSERWORKFLOW` = computed as `CASE "ISSTDUSERWORKFLOW" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_WF_NODENEXT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WF_NODE_ID`, `AD_WF_NEXT_ID`, `DESCRIPTION`, `SEQNO`, `ENTITYTYPE` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1619 | `silver_ADEMPIERE.AD_WF_NODENEXT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NEXT_ID`, `AD_WF_NODENEXT_ID`, `AD_WF_NODE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISSTDUSERWORKFLOW`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2464 | `silver_ADEMPIERE.AD_WF_NODENEXT` has one row per `AD_WF_NODENEXT_ID`. | unique: not run |
| CON-3864 | `ADEMPIERE__AD_WF_NODENEXT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3865 | `ADEMPIERE__AD_WF_NODENEXT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3866 | `ADEMPIERE__AD_WF_NODENEXT`.`AD_WF_NEXT_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3867 | `ADEMPIERE__AD_WF_NODENEXT`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3868 | `ADEMPIERE__AD_WF_NODENEXT`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- No row is dropped by a filter.
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_WF_NODENEXT` — [model page](../../target/silver/tables/adempiere__ad_wf_nodenext.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_wf_nodenext-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

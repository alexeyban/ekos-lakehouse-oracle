---
title: "TR-223 ADEMPIERE__AD_WF_NEXTCONDITION"
order: 622
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.add15f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-223 ADEMPIERE__AD_WF_NEXTCONDITION

How `silver_ADEMPIERE.AD_WF_NEXTCONDITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-223 |
| Input | `bronze_idem_ADEMPIERE.AD_WF_NEXTCONDITION` (from [ADEMPIERE.AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md)) |
| Output | `silver_ADEMPIERE.AD_WF_NEXTCONDITION` — [model page](../../target/silver/tables/adempiere__ad_wf_nextcondition.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WF_NEXTCONDITION`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_WF_NEXTCONDITION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WF_NODENEXT_ID`, `SEQNO`, `ENTITYTYPE`, `ANDOR`, `AD_COLUMN_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-135 | `ADEMPIERE__AD_WF_NEXTCONDITION`.`ANDOR`: accepted values `A` And, `O` Or (from application code). | accepted values `A` And, `O` Or: not run |
| CON-136 | `ADEMPIERE__AD_WF_NEXTCONDITION`.`OPERATION`: accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` |&lt;x&gt;|, `SQ` sql, `~~` ~ (from application code). | accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` \|&lt;x&gt;\|, `SQ` sql, `~~` ~: not run |
| CON-1617 | `silver_ADEMPIERE.AD_WF_NEXTCONDITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NEXTCONDITION_ID`, `AD_WF_NODENEXT_ID`, `ANDOR`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `OPERATION`, `SEQNO`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (14 columns): not run 14 |
| CON-2462 | `silver_ADEMPIERE.AD_WF_NEXTCONDITION` has one row per `AD_WF_NEXTCONDITION_ID`. | unique: not run |
| CON-3843 | `ADEMPIERE__AD_WF_NEXTCONDITION`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3844 | `ADEMPIERE__AD_WF_NEXTCONDITION`.`AD_WF_NODENEXT_ID` references ADEMPIERE__AD_WF_NODENEXT."AD_WF_NODENEXT_ID". | relationships → ADEMPIERE__AD_WF_NODENEXT."AD_WF_NODENEXT_ID": not run |
| CON-3845 | `ADEMPIERE__AD_WF_NEXTCONDITION`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- No row is dropped by a filter.
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WF_NEXTCONDITION` — [model page](../../target/silver/tables/adempiere__ad_wf_nextcondition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_wf_nextcondition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->

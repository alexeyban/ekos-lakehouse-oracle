---
title: "ADEMPIERE__ASP_CLIENTEXCEPTION"
order: 443
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e118d8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__ASP_CLIENTEXCEPTION

The silver table `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` holds the source table `ADEMPIERE.ASP_CLIENTEXCEPTION` cleaned and typed for use: 19 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) |
| Bronze | `bronze_idem_ADEMPIERE.ASP_CLIENTEXCEPTION` |
| Relation | `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__ASP_CLIENTEXCEPTION.sql` |
| Materialized | table |
| Key | ASP_CLIENTEXCEPTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_CLIENT_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_client_id"` |
| `AD_FIELD_ID` | `bigint` | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_FIELD_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_field_id"` |
| `AD_FORM_ID` | `bigint` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_FORM_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_form_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_ORG_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_org_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_PROCESS_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_process_id"` |
| `AD_PROCESS_PARA_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_PROCESS_PARA_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_process_para_id"` |
| `AD_TAB_ID` | `bigint` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_TAB_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_tab_id"` |
| `AD_TASK_ID` | `bigint` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_TASK_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_task_id"` |
| `AD_WF_NODE_ID` | `bigint` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_WF_NODE_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_wf_node_id"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_WINDOW_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_window_id"` |
| `AD_WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.ASP_CLIENTEXCEPTION.AD_WORKFLOW_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."ad_workflow_id"` |
| `ASP_CLIENTEXCEPTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.ASP_CLIENTEXCEPTION_ID](../../../source/data-model/asp/asp_clientexception.md) | `latest."asp_clientexception_id"` |
| `ASP_STATUS` | `varchar` | not_null, accepted values `H` Hide, `S` Show, `U` Undefined | [ADEMPIERE.ASP_CLIENTEXCEPTION.ASP_STATUS](../../../source/data-model/asp/asp_clientexception.md) | `latest."asp_status"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.CREATED](../../../source/data-model/asp/asp_clientexception.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.CREATEDBY](../../../source/data-model/asp/asp_clientexception.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.ISACTIVE](../../../source/data-model/asp/asp_clientexception.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.UPDATED](../../../source/data-model/asp/asp_clientexception.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.ASP_CLIENTEXCEPTION.UPDATEDBY](../../../source/data-model/asp/asp_clientexception.md) | `latest."updatedby"` |
| `ASP_CLIENTEXCEPTION_UU` | `varchar` |  | [ADEMPIERE.ASP_CLIENTEXCEPTION.ASP_CLIENTEXCEPTION_UU](../../../source/data-model/asp/asp_clientexception.md) | `latest."asp_clientexception_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_FIELD_ID` | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID" | foreign-key | foreign key ADFIELD_ASPCLIENTEXCEPTION |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ASPCLIENTEXCEPTION |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ASPCLIENTEXCEPTION |
| `AD_PROCESS_PARA_ID` | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | foreign-key | foreign key ADPROCESSPARA_ASPCLIENTEXCEPTI |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ASPCLIENTEXCEPTION |
| `AD_TASK_ID` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | foreign-key | foreign key ADTASK_ASPCLIENTEXCEPTION |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_ASPCLIENTEXCEPTION |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ASPCLIENTEXCEPTION |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ASPCLIENTEXCEPTION |
| `ASP_CLIENTEXCEPTION_ID` | unique | primary-key | the source's primary key |
| `ASP_CLIENTEXCEPTION_ID` | not_null | not-null | the source column is NOT NULL |
| `ASP_STATUS` | not_null | not-null | the source column is NOT NULL |
| `ASP_STATUS` | accepted values `H` Hide, `S` Show, `U` Undefined | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='ASP_CLIENTEXCEPTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'ASP_CLIENTEXCEPTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "ASP_CLIENTEXCEPTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_FIELD_ID",
    "AD_FORM_ID",
    "AD_ORG_ID",
    "AD_PROCESS_ID",
    "AD_PROCESS_PARA_ID",
    "AD_TAB_ID",
    "AD_TASK_ID",
    "AD_WF_NODE_ID",
    "AD_WINDOW_ID",
    "AD_WORKFLOW_ID",
    "ASP_CLIENTEXCEPTION_ID",
    "ASP_STATUS",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "ASP_CLIENTEXCEPTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

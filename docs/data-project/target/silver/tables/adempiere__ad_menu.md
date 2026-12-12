---
title: "ADEMPIERE__AD_MENU"
order: 274
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5e0a5a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_MENU

The silver table `silver_ADEMPIERE.AD_MENU` holds the source table `ADEMPIERE.AD_MENU` cleaned and typed for use: 25 column(s) checked by 25 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_MENU](../../../source/data-model/ad/ad_menu.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_MENU` |
| Relation | `silver_ADEMPIERE.AD_MENU` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_MENU.sql` |
| Materialized | table |
| Key | AD_MENU_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_MENU_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_MENU.AD_MENU_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_menu_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_MENU.AD_CLIENT_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_MENU.AD_ORG_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_MENU.ISACTIVE](../../../source/data-model/ad/ad_menu.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_MENU.CREATED](../../../source/data-model/ad/ad_menu.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_MENU.CREATEDBY](../../../source/data-model/ad/ad_menu.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_MENU.UPDATED](../../../source/data-model/ad/ad_menu.md) | `bronze."updated"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_MENU.NAME](../../../source/data-model/ad/ad_menu.md) | `bronze."name"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_MENU.UPDATEDBY](../../../source/data-model/ad/ad_menu.md) | `bronze."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_MENU.DESCRIPTION](../../../source/data-model/ad/ad_menu.md) | `bronze."description"` |
| `ISSUMMARY` | `boolean` | not_null | [ADEMPIERE.AD_MENU.ISSUMMARY](../../../source/data-model/ad/ad_menu.md) | `CASE bronze."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.AD_MENU.ISSOTRX](../../../source/data-model/ad/ad_menu.md) | `CASE bronze."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREADONLY` | `boolean` | not_null | [ADEMPIERE.AD_MENU.ISREADONLY](../../../source/data-model/ad/ad_menu.md) | `CASE bronze."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACTION` | `varchar` | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form | [ADEMPIERE.AD_MENU.ACTION](../../../source/data-model/ad/ad_menu.md) | `bronze."action"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_MENU.AD_WINDOW_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_window_id"` |
| `AD_WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.AD_MENU.AD_WORKFLOW_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_workflow_id"` |
| `AD_TASK_ID` | `bigint` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | [ADEMPIERE.AD_MENU.AD_TASK_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_task_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_MENU.AD_PROCESS_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_process_id"` |
| `AD_FORM_ID` | `bigint` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_MENU.AD_FORM_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_form_id"` |
| `AD_WORKBENCH_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | [ADEMPIERE.AD_MENU.AD_WORKBENCH_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_workbench_id"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_MENU.ENTITYTYPE](../../../source/data-model/ad/ad_menu.md) | `bronze."entitytype"` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  | [ADEMPIERE.AD_MENU.ISCENTRALLYMAINTAINED](../../../source/data-model/ad/ad_menu.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_MENU_UU` | `varchar` |  | [ADEMPIERE.AD_MENU.AD_MENU_UU](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_menu_uu"` |
| `AD_INFOWINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_MENU.AD_INFOWINDOW_ID](../../../source/data-model/ad/ad_menu.md) | `bronze."ad_infowindow_id"` |
| `PREDEFINEDCONTEXTVARIABLES` | `varchar` |  | [ADEMPIERE.AD_MENU.PREDEFINEDCONTEXTVARIABLES](../../../source/data-model/ad/ad_menu.md) | `bronze."predefinedcontextvariables"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_MENU_ID` | unique | primary-key | the source's primary key |
| `AD_MENU_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADMENU |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_MENU_ORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `ISREADONLY` | not_null | not-null | the source column is NOT NULL |
| `ACTION` | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADMENU |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ADMENU |
| `AD_TASK_ID` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | foreign-key | foreign key ADTASK_ADMENU |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADMENU |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADMENU |
| `AD_WORKBENCH_ID` | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | foreign-key | foreign key ADMENU_ADWORKBENCH |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADMENU |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADMENU |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_MENU') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_MENU') }}
)

select
    "AD_MENU_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "NAME",
    "UPDATEDBY",
    "DESCRIPTION",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    "ACTION",
    "AD_WINDOW_ID",
    "AD_WORKFLOW_ID",
    "AD_TASK_ID",
    "AD_PROCESS_ID",
    "AD_FORM_ID",
    "AD_WORKBENCH_ID",
    "ENTITYTYPE",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    "AD_MENU_UU",
    "AD_INFOWINDOW_ID",
    "PREDEFINEDCONTEXTVARIABLES",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```

---
title: "ADEMPIERE__AD_PROCESS"
order: 317
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.76ecb7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PROCESS

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PROCESS](../../../source/tables/adempiere.ad_process.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PROCESS` |
| Relation | `silver_ADEMPIERE.AD_PROCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PROCESS.sql` |
| Materialized | table |
| Key | AD_PROCESS_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PROCESS_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_process_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS.AD_CLIENT_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS.AD_ORG_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS.ISACTIVE](../../../source/tables/adempiere.ad_process.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PROCESS.CREATED](../../../source/tables/adempiere.ad_process.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS.CREATEDBY](../../../source/tables/adempiere.ad_process.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PROCESS.UPDATED](../../../source/tables/adempiere.ad_process.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PROCESS.UPDATEDBY](../../../source/tables/adempiere.ad_process.md) | `bronze."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.AD_PROCESS.VALUE](../../../source/tables/adempiere.ad_process.md) | `bronze."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PROCESS.NAME](../../../source/tables/adempiere.ad_process.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.DESCRIPTION](../../../source/tables/adempiere.ad_process.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.HELP](../../../source/tables/adempiere.ad_process.md) | `bronze."help"` |
| `ACCESSLEVEL` | `varchar` |  | not_null, accepted_values ['1', '2', '3', '4', '6', '7'] | [ADEMPIERE.AD_PROCESS.ACCESSLEVEL](../../../source/tables/adempiere.ad_process.md) | `bronze."accesslevel"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_PROCESS.ENTITYTYPE](../../../source/tables/adempiere.ad_process.md) | `bronze."entitytype"` |
| `PROCEDURENAME` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.PROCEDURENAME](../../../source/tables/adempiere.ad_process.md) | `bronze."procedurename"` |
| `ISREPORT` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS.ISREPORT](../../../source/tables/adempiere.ad_process.md) | `CASE bronze."isreport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDIRECTPRINT` | `boolean` |  |  | [ADEMPIERE.AD_PROCESS.ISDIRECTPRINT](../../../source/tables/adempiere.ad_process.md) | `CASE bronze."isdirectprint" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_REPORTVIEW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | [ADEMPIERE.AD_PROCESS.AD_REPORTVIEW_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_reportview_id"` |
| `CLASSNAME` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.CLASSNAME](../../../source/tables/adempiere.ad_process.md) | `bronze."classname"` |
| `STATISTIC_COUNT` | `bigint` |  |  | [ADEMPIERE.AD_PROCESS.STATISTIC_COUNT](../../../source/tables/adempiere.ad_process.md) | `bronze."statistic_count"` |
| `STATISTIC_SECONDS` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_PROCESS.STATISTIC_SECONDS](../../../source/tables/adempiere.ad_process.md) | `bronze."statistic_seconds"` |
| `AD_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PROCESS.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_printformat_id"` |
| `WORKFLOWVALUE` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.WORKFLOWVALUE](../../../source/tables/adempiere.ad_process.md) | `bronze."workflowvalue"` |
| `AD_WORKFLOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.AD_PROCESS.AD_WORKFLOW_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_workflow_id"` |
| `ISBETAFUNCTIONALITY` | `boolean` |  | not_null | [ADEMPIERE.AD_PROCESS.ISBETAFUNCTIONALITY](../../../source/tables/adempiere.ad_process.md) | `CASE bronze."isbetafunctionality" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSERVERPROCESS` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.ISSERVERPROCESS](../../../source/tables/adempiere.ad_process.md) | `bronze."isserverprocess"` |
| `SHOWHELP` | `varchar` |  | accepted_values ['A', 'N', 'S', 'Y'] | [ADEMPIERE.AD_PROCESS.SHOWHELP](../../../source/tables/adempiere.ad_process.md) | `bronze."showhelp"` |
| `JASPERREPORT` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.JASPERREPORT](../../../source/tables/adempiere.ad_process.md) | `bronze."jasperreport"` |
| `AD_FORM_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_PROCESS.AD_FORM_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_form_id"` |
| `COPYFROMPROCESS` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.COPYFROMPROCESS](../../../source/tables/adempiere.ad_process.md) | `bronze."copyfromprocess"` |
| `AD_PROCESS_UU` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_UU](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_process_uu"` |
| `AD_CTXHELP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_PROCESS.AD_CTXHELP_ID](../../../source/tables/adempiere.ad_process.md) | `bronze."ad_ctxhelp_id"` |
| `EXECUTIONTYPE` | `varchar` |  | accepted_values ['B', 'F'] | [ADEMPIERE.AD_PROCESS.EXECUTIONTYPE](../../../source/tables/adempiere.ad_process.md) | `bronze."executiontype"` |
| `ALLOWMULTIPLEEXECUTION` | `varchar` |  | not_null, accepted_values ['N', 'NA', 'P', 'PA', 'Y'] | [ADEMPIERE.AD_PROCESS.ALLOWMULTIPLEEXECUTION](../../../source/tables/adempiere.ad_process.md) | `bronze."allowmultipleexecution"` |
| `FILENAMEPATTERN` | `varchar` |  |  | [ADEMPIERE.AD_PROCESS.FILENAMEPATTERN](../../../source/tables/adempiere.ad_process.md) | `bronze."filenamepattern"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PROCESS_ID` | unique | primary-key | the source's primary key | — |
| `AD_PROCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | accepted_values ['1', '2', '3', '4', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADPROCESS | — |
| `ISREPORT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_REPORTVIEW_ID` | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | foreign-key | foreign key ADREPORTVIEW_ADPROCESS | — |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_ADPROCESS | — |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ADPROCESS | — |
| `ISBETAFUNCTIONALITY` | not_null | not-null | the source column is NOT NULL | — |
| `SHOWHELP` | accepted_values ['A', 'N', 'S', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADPROCESS | — |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADPROCESS | — |
| `EXECUTIONTYPE` | accepted_values ['B', 'F'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ALLOWMULTIPLEEXECUTION` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOWMULTIPLEEXECUTION` | accepted_values ['N', 'NA', 'P', 'PA', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PROCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PROCESS') }}
)

select
    "AD_PROCESS_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "ACCESSLEVEL",
    "ENTITYTYPE",
    "PROCEDURENAME",
    case "ISREPORT" when 'Y' then true when 'N' then false end as "ISREPORT",
    case "ISDIRECTPRINT" when 'Y' then true when 'N' then false end as "ISDIRECTPRINT",
    "AD_REPORTVIEW_ID",
    "CLASSNAME",
    "STATISTIC_COUNT",
    "STATISTIC_SECONDS",
    "AD_PRINTFORMAT_ID",
    "WORKFLOWVALUE",
    "AD_WORKFLOW_ID",
    case "ISBETAFUNCTIONALITY" when 'Y' then true when 'N' then false end as "ISBETAFUNCTIONALITY",
    "ISSERVERPROCESS",
    "SHOWHELP",
    "JASPERREPORT",
    "AD_FORM_ID",
    "COPYFROMPROCESS",
    "AD_PROCESS_UU",
    "AD_CTXHELP_ID",
    "EXECUTIONTYPE",
    "ALLOWMULTIPLEEXECUTION",
    "FILENAMEPATTERN",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```

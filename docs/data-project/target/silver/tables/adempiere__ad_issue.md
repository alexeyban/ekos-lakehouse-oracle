---
title: "ADEMPIERE__AD_ISSUE"
order: 262
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8c12db
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ISSUE

The silver table `silver_ADEMPIERE.AD_ISSUE` holds the source table `ADEMPIERE.AD_ISSUE` cleaned and typed for use: 50 column(s) checked by 27 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Compiere Automatic Issue Reporting

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ISSUE](../../../source/data-model/ad/ad_issue.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ISSUE` |
| Relation | `silver_ADEMPIERE.AD_ISSUE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ISSUE.sql` |
| Materialized | table |
| Key | AD_ISSUE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ISSUE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ISSUE.AD_ISSUE_ID](../../../source/data-model/ad/ad_issue.md) | `latest."ad_issue_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ISSUE.AD_CLIENT_ID](../../../source/data-model/ad/ad_issue.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ISSUE.AD_ORG_ID](../../../source/data-model/ad/ad_issue.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ISSUE.ISACTIVE](../../../source/data-model/ad/ad_issue.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ISSUE.CREATED](../../../source/data-model/ad/ad_issue.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ISSUE.CREATEDBY](../../../source/data-model/ad/ad_issue.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ISSUE.UPDATED](../../../source/data-model/ad/ad_issue.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ISSUE.UPDATEDBY](../../../source/data-model/ad/ad_issue.md) | `latest."updatedby"` |
| `RELEASENO` | `varchar` | not_null | [ADEMPIERE.AD_ISSUE.RELEASENO](../../../source/data-model/ad/ad_issue.md) | `latest."releaseno"` |
| `VERSION` | `varchar` | not_null | [ADEMPIERE.AD_ISSUE.VERSION](../../../source/data-model/ad/ad_issue.md) | `latest."version"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ISSUE.NAME](../../../source/data-model/ad/ad_issue.md) | `latest."name"` |
| `USERNAME` | `varchar` | not_null | [ADEMPIERE.AD_ISSUE.USERNAME](../../../source/data-model/ad/ad_issue.md) | `latest."username"` |
| `SUPPORTEMAIL` | `varchar` |  | [ADEMPIERE.AD_ISSUE.SUPPORTEMAIL](../../../source/data-model/ad/ad_issue.md) | `latest."supportemail"` |
| `DBADDRESS` | `varchar` |  | [ADEMPIERE.AD_ISSUE.DBADDRESS](../../../source/data-model/ad/ad_issue.md) | `latest."dbaddress"` |
| `LOCAL_HOST` | `varchar` |  | [ADEMPIERE.AD_ISSUE.LOCAL_HOST](../../../source/data-model/ad/ad_issue.md) | `latest."local_host"` |
| `OPERATINGSYSTEMINFO` | `varchar` |  | [ADEMPIERE.AD_ISSUE.OPERATINGSYSTEMINFO](../../../source/data-model/ad/ad_issue.md) | `latest."operatingsysteminfo"` |
| `RELEASETAG` | `varchar` |  | [ADEMPIERE.AD_ISSUE.RELEASETAG](../../../source/data-model/ad/ad_issue.md) | `latest."releasetag"` |
| `DATABASEINFO` | `varchar` |  | [ADEMPIERE.AD_ISSUE.DATABASEINFO](../../../source/data-model/ad/ad_issue.md) | `latest."databaseinfo"` |
| `JAVAINFO` | `varchar` |  | [ADEMPIERE.AD_ISSUE.JAVAINFO](../../../source/data-model/ad/ad_issue.md) | `latest."javainfo"` |
| `REMOTE_ADDR` | `varchar` |  | [ADEMPIERE.AD_ISSUE.REMOTE_ADDR](../../../source/data-model/ad/ad_issue.md) | `latest."remote_addr"` |
| `REMOTE_HOST` | `varchar` |  | [ADEMPIERE.AD_ISSUE.REMOTE_HOST](../../../source/data-model/ad/ad_issue.md) | `latest."remote_host"` |
| `ISSUESUMMARY` | `varchar` | not_null | [ADEMPIERE.AD_ISSUE.ISSUESUMMARY](../../../source/data-model/ad/ad_issue.md) | `latest."issuesummary"` |
| `COMMENTS` | `varchar` |  | [ADEMPIERE.AD_ISSUE.COMMENTS](../../../source/data-model/ad/ad_issue.md) | `latest."comments"` |
| `SOURCECLASSNAME` | `varchar` |  | [ADEMPIERE.AD_ISSUE.SOURCECLASSNAME](../../../source/data-model/ad/ad_issue.md) | `latest."sourceclassname"` |
| `SOURCEMETHODNAME` | `varchar` |  | [ADEMPIERE.AD_ISSUE.SOURCEMETHODNAME](../../../source/data-model/ad/ad_issue.md) | `latest."sourcemethodname"` |
| `LOGGERNAME` | `varchar` |  | [ADEMPIERE.AD_ISSUE.LOGGERNAME](../../../source/data-model/ad/ad_issue.md) | `latest."loggername"` |
| `LINENO` | `bigint` |  | [ADEMPIERE.AD_ISSUE.LINENO](../../../source/data-model/ad/ad_issue.md) | `latest."lineno"` |
| `STACKTRACE` | `varchar` |  | [ADEMPIERE.AD_ISSUE.STACKTRACE](../../../source/data-model/ad/ad_issue.md) | `latest."stacktrace"` |
| `ERRORTRACE` | `varchar` |  | [ADEMPIERE.AD_ISSUE.ERRORTRACE](../../../source/data-model/ad/ad_issue.md) | `latest."errortrace"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.AD_ISSUE.RECORD_ID](../../../source/data-model/ad/ad_issue.md) | `latest."record_id"` |
| `REQUESTDOCUMENTNO` | `varchar` |  | [ADEMPIERE.AD_ISSUE.REQUESTDOCUMENTNO](../../../source/data-model/ad/ad_issue.md) | `latest."requestdocumentno"` |
| `A_ASSET_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.AD_ISSUE.A_ASSET_ID](../../../source/data-model/ad/ad_issue.md) | `latest."a_asset_id"` |
| `R_REQUEST_ID` | `bigint` | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | [ADEMPIERE.AD_ISSUE.R_REQUEST_ID](../../../source/data-model/ad/ad_issue.md) | `latest."r_request_id"` |
| `RESPONSETEXT` | `varchar` |  | [ADEMPIERE.AD_ISSUE.RESPONSETEXT](../../../source/data-model/ad/ad_issue.md) | `latest."responsetext"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_ISSUE.PROCESSING](../../../source/data-model/ad/ad_issue.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.AD_ISSUE.PROCESSED](../../../source/data-model/ad/ad_issue.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVANILLASYSTEM` | `boolean` |  | [ADEMPIERE.AD_ISSUE.ISVANILLASYSTEM](../../../source/data-model/ad/ad_issue.md) | `CASE latest."isvanillasystem" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREPRODUCIBLE` | `boolean` |  | [ADEMPIERE.AD_ISSUE.ISREPRODUCIBLE](../../../source/data-model/ad/ad_issue.md) | `CASE latest."isreproducible" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_ISSUEKNOWN_ID` | `bigint` | relationships → ADEMPIERE__R_ISSUEKNOWN."R_ISSUEKNOWN_ID" | [ADEMPIERE.AD_ISSUE.R_ISSUEKNOWN_ID](../../../source/data-model/ad/ad_issue.md) | `latest."r_issueknown_id"` |
| `STATISTICSINFO` | `varchar` |  | [ADEMPIERE.AD_ISSUE.STATISTICSINFO](../../../source/data-model/ad/ad_issue.md) | `latest."statisticsinfo"` |
| `PROFILEINFO` | `varchar` |  | [ADEMPIERE.AD_ISSUE.PROFILEINFO](../../../source/data-model/ad/ad_issue.md) | `latest."profileinfo"` |
| `SYSTEMSTATUS` | `varchar` | not_null, accepted values `E` Evaluation, `I` Implementation, `P` Production | [ADEMPIERE.AD_ISSUE.SYSTEMSTATUS](../../../source/data-model/ad/ad_issue.md) | `latest."systemstatus"` |
| `R_ISSUEPROJECT_ID` | `bigint` | relationships → ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID" | [ADEMPIERE.AD_ISSUE.R_ISSUEPROJECT_ID](../../../source/data-model/ad/ad_issue.md) | `latest."r_issueproject_id"` |
| `R_ISSUEUSER_ID` | `bigint` | relationships → ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID" | [ADEMPIERE.AD_ISSUE.R_ISSUEUSER_ID](../../../source/data-model/ad/ad_issue.md) | `latest."r_issueuser_id"` |
| `R_ISSUESYSTEM_ID` | `bigint` | relationships → ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID" | [ADEMPIERE.AD_ISSUE.R_ISSUESYSTEM_ID](../../../source/data-model/ad/ad_issue.md) | `latest."r_issuesystem_id"` |
| `ISSUESOURCE` | `varchar` | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form | [ADEMPIERE.AD_ISSUE.ISSUESOURCE](../../../source/data-model/ad/ad_issue.md) | `latest."issuesource"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_ISSUE.AD_WINDOW_ID](../../../source/data-model/ad/ad_issue.md) | `latest."ad_window_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_ISSUE.AD_PROCESS_ID](../../../source/data-model/ad/ad_issue.md) | `latest."ad_process_id"` |
| `AD_FORM_ID` | `bigint` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_ISSUE.AD_FORM_ID](../../../source/data-model/ad/ad_issue.md) | `latest."ad_form_id"` |
| `AD_ISSUE_UU` | `varchar` |  | [ADEMPIERE.AD_ISSUE.AD_ISSUE_UU](../../../source/data-model/ad/ad_issue.md) | `latest."ad_issue_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ISSUE_ID` | unique | primary-key | the source's primary key |
| `AD_ISSUE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `RELEASENO` | not_null | not-null | the source column is NOT NULL |
| `VERSION` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `USERNAME` | not_null | not-null | the source column is NOT NULL |
| `ISSUESUMMARY` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_ADISSUE |
| `R_REQUEST_ID` | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | foreign-key | foreign key RREQUEST_ADISSUE |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `R_ISSUEKNOWN_ID` | relationships → ADEMPIERE__R_ISSUEKNOWN."R_ISSUEKNOWN_ID" | foreign-key | foreign key RKNOWNISSUE_ADISSUE |
| `SYSTEMSTATUS` | not_null | not-null | the source column is NOT NULL |
| `SYSTEMSTATUS` | accepted values `E` Evaluation, `I` Implementation, `P` Production | code-list | the application model's list (code-declared; the dictionary can add values) |
| `R_ISSUEPROJECT_ID` | relationships → ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID" | foreign-key | foreign key RISSUEPROJECT_ADISSUE |
| `R_ISSUEUSER_ID` | relationships → ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID" | foreign-key | foreign key RISSUEUSER_ADISSUE |
| `R_ISSUESYSTEM_ID` | relationships → ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID" | foreign-key | foreign key RISSUESYSTEM_AD_ISSUE |
| `ISSUESOURCE` | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADISSUE |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADISSUE |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADISSUE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ISSUE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ISSUE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ISSUE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ISSUE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "RELEASENO",
    "VERSION",
    "NAME",
    "USERNAME",
    "SUPPORTEMAIL",
    "DBADDRESS",
    "LOCAL_HOST",
    "OPERATINGSYSTEMINFO",
    "RELEASETAG",
    "DATABASEINFO",
    "JAVAINFO",
    "REMOTE_ADDR",
    "REMOTE_HOST",
    "ISSUESUMMARY",
    "COMMENTS",
    "SOURCECLASSNAME",
    "SOURCEMETHODNAME",
    "LOGGERNAME",
    "LINENO",
    "STACKTRACE",
    "ERRORTRACE",
    "RECORD_ID",
    "REQUESTDOCUMENTNO",
    "A_ASSET_ID",
    "R_REQUEST_ID",
    "RESPONSETEXT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "ISVANILLASYSTEM" when 'Y' then true when 'N' then false end as "ISVANILLASYSTEM",
    case "ISREPRODUCIBLE" when 'Y' then true when 'N' then false end as "ISREPRODUCIBLE",
    "R_ISSUEKNOWN_ID",
    "STATISTICSINFO",
    "PROFILEINFO",
    "SYSTEMSTATUS",
    "R_ISSUEPROJECT_ID",
    "R_ISSUEUSER_ID",
    "R_ISSUESYSTEM_ID",
    "ISSUESOURCE",
    "AD_WINDOW_ID",
    "AD_PROCESS_ID",
    "AD_FORM_ID",
    "AD_ISSUE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

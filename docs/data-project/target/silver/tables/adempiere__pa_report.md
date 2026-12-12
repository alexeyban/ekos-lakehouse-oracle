---
title: "ADEMPIERE__PA_REPORT"
order: 946
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.253e7f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_REPORT

The silver table `silver_ADEMPIERE.PA_REPORT` holds the source table `ADEMPIERE.PA_REPORT` cleaned and typed for use: 24 column(s) checked by 26 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_REPORT](../../../source/data-model/pa/pa_report.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_REPORT` |
| Relation | `silver_ADEMPIERE.PA_REPORT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_REPORT.sql` |
| Materialized | table |
| Key | PA_REPORT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_REPORT_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_REPORT.PA_REPORT_ID](../../../source/data-model/pa/pa_report.md) | `latest."pa_report_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORT.AD_CLIENT_ID](../../../source/data-model/pa/pa_report.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_REPORT.AD_ORG_ID](../../../source/data-model/pa/pa_report.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_REPORT.ISACTIVE](../../../source/data-model/pa/pa_report.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORT.CREATED](../../../source/data-model/pa/pa_report.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORT.CREATEDBY](../../../source/data-model/pa/pa_report.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORT.UPDATED](../../../source/data-model/pa/pa_report.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORT.UPDATEDBY](../../../source/data-model/pa/pa_report.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_REPORT.NAME](../../../source/data-model/pa/pa_report.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_REPORT.DESCRIPTION](../../../source/data-model/pa/pa_report.md) | `latest."description"` |
| `PA_REPORTLINESET_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID" | [ADEMPIERE.PA_REPORT.PA_REPORTLINESET_ID](../../../source/data-model/pa/pa_report.md) | `latest."pa_reportlineset_id"` |
| `PA_REPORTCOLUMNSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID" | [ADEMPIERE.PA_REPORT.PA_REPORTCOLUMNSET_ID](../../../source/data-model/pa/pa_report.md) | `latest."pa_reportcolumnset_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.PA_REPORT.C_ACCTSCHEMA_ID](../../../source/data-model/pa/pa_report.md) | `latest."c_acctschema_id"` |
| `C_CALENDAR_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | [ADEMPIERE.PA_REPORT.C_CALENDAR_ID](../../../source/data-model/pa/pa_report.md) | `latest."c_calendar_id"` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.PA_REPORT.PROCESSING](../../../source/data-model/pa/pa_report.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTFORMAT_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.PA_REPORT.AD_PRINTFORMAT_ID](../../../source/data-model/pa/pa_report.md) | `latest."ad_printformat_id"` |
| `LISTSOURCES` | `boolean` | not_null | [ADEMPIERE.PA_REPORT.LISTSOURCES](../../../source/data-model/pa/pa_report.md) | `CASE latest."listsources" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LISTTRX` | `boolean` | not_null | [ADEMPIERE.PA_REPORT.LISTTRX](../../../source/data-model/pa/pa_report.md) | `CASE latest."listtrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `JASPERPROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.PA_REPORT.JASPERPROCESS_ID](../../../source/data-model/pa/pa_report.md) | `latest."jasperprocess_id"` |
| `JASPERPROCESSING` | `varchar` |  | [ADEMPIERE.PA_REPORT.JASPERPROCESSING](../../../source/data-model/pa/pa_report.md) | `latest."jasperprocessing"` |
| `PA_REPORTCUBE_ID` | `bigint` | relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID" | [ADEMPIERE.PA_REPORT.PA_REPORTCUBE_ID](../../../source/data-model/pa/pa_report.md) | `latest."pa_reportcube_id"` |
| `PA_REPORT_UU` | `varchar` |  | [ADEMPIERE.PA_REPORT.PA_REPORT_UU](../../../source/data-model/pa/pa_report.md) | `latest."pa_report_uu"` |
| `LISTSOURCESXTRX` | `boolean` |  | [ADEMPIERE.PA_REPORT.LISTSOURCESXTRX](../../../source/data-model/pa/pa_report.md) | `CASE latest."listsourcesxtrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EXCLUDEADJUSTMENTPERIODS` | `varchar` | not_null, accepted values `0` No, `1` Only Report Period, `2` All Adjustment Periods | [ADEMPIERE.PA_REPORT.EXCLUDEADJUSTMENTPERIODS](../../../source/data-model/pa/pa_report.md) | `latest."excludeadjustmentperiods"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_REPORT_ID` | unique | primary-key | the source's primary key |
| `PA_REPORT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_PAREPORT |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTLINESET_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTLINESET_ID` | relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID" | foreign-key | foreign key PAREPORT_LINESET |
| `PA_REPORTCOLUMNSET_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTCOLUMNSET_ID` | relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID" | foreign-key | foreign key PAREPORT_COLUMNSET |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_PAREPORT |
| `C_CALENDAR_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CALENDAR_ID` | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | foreign-key | foreign key CCALENDAR_PAREPORT |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_PAREPORT |
| `LISTSOURCES` | not_null | not-null | the source column is NOT NULL |
| `LISTTRX` | not_null | not-null | the source column is NOT NULL |
| `JASPERPROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key JASPERPROCESS_PAREPORT |
| `PA_REPORTCUBE_ID` | relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID" | foreign-key | foreign key PAREPORTCUBE_PAREPORT |
| `EXCLUDEADJUSTMENTPERIODS` | not_null | not-null | the source column is NOT NULL |
| `EXCLUDEADJUSTMENTPERIODS` | accepted values `0` No, `1` Only Report Period, `2` All Adjustment Periods | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_REPORT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_REPORT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_REPORT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_REPORT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "PA_REPORTLINESET_ID",
    "PA_REPORTCOLUMNSET_ID",
    "C_ACCTSCHEMA_ID",
    "C_CALENDAR_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_PRINTFORMAT_ID",
    case "LISTSOURCES" when 'Y' then true when 'N' then false end as "LISTSOURCES",
    case "LISTTRX" when 'Y' then true when 'N' then false end as "LISTTRX",
    "JASPERPROCESS_ID",
    "JASPERPROCESSING",
    "PA_REPORTCUBE_ID",
    "PA_REPORT_UU",
    case "LISTSOURCESXTRX" when 'Y' then true when 'N' then false end as "LISTSOURCESXTRX",
    "EXCLUDEADJUSTMENTPERIODS",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

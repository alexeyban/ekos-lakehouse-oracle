---
title: "ADEMPIERE__PA_REPORTCUBE"
order: 950
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.a69fa0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_REPORTCUBE

The silver table `silver_ADEMPIERE.PA_REPORTCUBE` holds the source table `ADEMPIERE.PA_REPORTCUBE` cleaned and typed for use: 31 column(s) checked by 12 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_REPORTCUBE` |
| Relation | `silver_ADEMPIERE.PA_REPORTCUBE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_REPORTCUBE.sql` |
| Materialized | table |
| Key | PA_REPORTCUBE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCUBE.AD_CLIENT_ID](../../../source/data-model/pa/pa_reportcube.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCUBE.AD_ORG_ID](../../../source/data-model/pa/pa_reportcube.md) | `bronze."ad_org_id"` |
| `C_CALENDAR_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | [ADEMPIERE.PA_REPORTCUBE.C_CALENDAR_ID](../../../source/data-model/pa/pa_reportcube.md) | `bronze."c_calendar_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTCUBE.CREATED](../../../source/data-model/pa/pa_reportcube.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCUBE.CREATEDBY](../../../source/data-model/pa/pa_reportcube.md) | `bronze."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_REPORTCUBE.DESCRIPTION](../../../source/data-model/pa/pa_reportcube.md) | `bronze."description"` |
| `ISACTIVE` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISACTIVE](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACTIVITYDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISACTIVITYDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isactivitydim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBPARTNERDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISBPARTNERDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isbpartnerdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCAMPAIGNDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISCAMPAIGNDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."iscampaigndim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISGLBUDGETDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISGLBUDGETDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isglbudgetdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISLOCFROMDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISLOCFROMDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."islocfromdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISLOCTODIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISLOCTODIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isloctodim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISORGTRXDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISORGTRXDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isorgtrxdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRODUCTDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISPRODUCTDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isproductdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPROJECTDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISPROJECTDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isprojectdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPROJECTPHASEDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISPROJECTPHASEDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isprojectphasedim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPROJECTTASKDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISPROJECTTASKDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isprojecttaskdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSALESREGIONDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISSALESREGIONDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."issalesregiondim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUBACCTDIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISSUBACCTDIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."issubacctdim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSER1DIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISUSER1DIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isuser1dim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSER2DIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISUSER2DIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isuser2dim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_REPORTCUBE.NAME](../../../source/data-model/pa/pa_reportcube.md) | `bronze."name"` |
| `PA_REPORTCUBE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_REPORTCUBE.PA_REPORTCUBE_ID](../../../source/data-model/pa/pa_reportcube.md) | `bronze."pa_reportcube_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTCUBE.UPDATED](../../../source/data-model/pa/pa_reportcube.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTCUBE.UPDATEDBY](../../../source/data-model/pa/pa_reportcube.md) | `bronze."updatedby"` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.PA_REPORTCUBE.PROCESSING](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LASTRECALCULATED` | `timestamp(6)` |  | [ADEMPIERE.PA_REPORTCUBE.LASTRECALCULATED](../../../source/data-model/pa/pa_reportcube.md) | `bronze."lastrecalculated"` |
| `ISUSERELEMENT2DIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISUSERELEMENT2DIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isuserelement2dim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSERELEMENT1DIM` | `boolean` |  | [ADEMPIERE.PA_REPORTCUBE.ISUSERELEMENT1DIM](../../../source/data-model/pa/pa_reportcube.md) | `CASE bronze."isuserelement1dim" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PA_REPORTCUBE_UU` | `varchar` |  | [ADEMPIERE.PA_REPORTCUBE.PA_REPORTCUBE_UU](../../../source/data-model/pa/pa_reportcube.md) | `bronze."pa_reportcube_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CALENDAR_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CALENDAR_ID` | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | foreign-key | foreign key CCALENDAR_PAREPORTCUBE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTCUBE_ID` | unique | primary-key | the source's primary key |
| `PA_REPORTCUBE_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_REPORTCUBE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_REPORTCUBE') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_CALENDAR_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISACTIVITYDIM" when 'Y' then true when 'N' then false end as "ISACTIVITYDIM",
    case "ISBPARTNERDIM" when 'Y' then true when 'N' then false end as "ISBPARTNERDIM",
    case "ISCAMPAIGNDIM" when 'Y' then true when 'N' then false end as "ISCAMPAIGNDIM",
    case "ISGLBUDGETDIM" when 'Y' then true when 'N' then false end as "ISGLBUDGETDIM",
    case "ISLOCFROMDIM" when 'Y' then true when 'N' then false end as "ISLOCFROMDIM",
    case "ISLOCTODIM" when 'Y' then true when 'N' then false end as "ISLOCTODIM",
    case "ISORGTRXDIM" when 'Y' then true when 'N' then false end as "ISORGTRXDIM",
    case "ISPRODUCTDIM" when 'Y' then true when 'N' then false end as "ISPRODUCTDIM",
    case "ISPROJECTDIM" when 'Y' then true when 'N' then false end as "ISPROJECTDIM",
    case "ISPROJECTPHASEDIM" when 'Y' then true when 'N' then false end as "ISPROJECTPHASEDIM",
    case "ISPROJECTTASKDIM" when 'Y' then true when 'N' then false end as "ISPROJECTTASKDIM",
    case "ISSALESREGIONDIM" when 'Y' then true when 'N' then false end as "ISSALESREGIONDIM",
    case "ISSUBACCTDIM" when 'Y' then true when 'N' then false end as "ISSUBACCTDIM",
    case "ISUSER1DIM" when 'Y' then true when 'N' then false end as "ISUSER1DIM",
    case "ISUSER2DIM" when 'Y' then true when 'N' then false end as "ISUSER2DIM",
    "NAME",
    "PA_REPORTCUBE_ID",
    "UPDATED",
    "UPDATEDBY",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "LASTRECALCULATED",
    case "ISUSERELEMENT2DIM" when 'Y' then true when 'N' then false end as "ISUSERELEMENT2DIM",
    case "ISUSERELEMENT1DIM" when 'Y' then true when 'N' then false end as "ISUSERELEMENT1DIM",
    "PA_REPORTCUBE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```

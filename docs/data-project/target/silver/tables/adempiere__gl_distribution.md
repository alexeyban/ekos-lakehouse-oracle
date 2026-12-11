---
title: "ADEMPIERE__GL_DISTRIBUTION"
order: 757
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.9f608e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__GL_DISTRIBUTION

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_DISTRIBUTION](../../../source/tables/adempiere.gl_distribution.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_DISTRIBUTION` |
| Relation | `silver_ADEMPIERE.GL_DISTRIBUTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_DISTRIBUTION.sql` |
| Materialized | table |
| Key | GL_DISTRIBUTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `GL_DISTRIBUTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.GL_DISTRIBUTION.GL_DISTRIBUTION_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."gl_distribution_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.AD_CLIENT_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_DISTRIBUTION.AD_ORG_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ISACTIVE](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.CREATED](../../../source/tables/adempiere.gl_distribution.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.CREATEDBY](../../../source/tables/adempiere.gl_distribution.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.UPDATED](../../../source/tables/adempiere.gl_distribution.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.UPDATEDBY](../../../source/tables/adempiere.gl_distribution.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.NAME](../../../source/tables/adempiere.gl_distribution.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.GL_DISTRIBUTION.DESCRIPTION](../../../source/tables/adempiere.gl_distribution.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.GL_DISTRIBUTION.HELP](../../../source/tables/adempiere.gl_distribution.md) | `latest."help"` |
| `POSTINGTYPE` | `varchar` |  | accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.GL_DISTRIBUTION.POSTINGTYPE](../../../source/tables/adempiere.gl_distribution.md) | `latest."postingtype"` |
| `C_DOCTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_DOCTYPE_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_doctype_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_acctschema_id"` |
| `ANYORG` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYORG](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyorg" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ORG_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_DISTRIBUTION.ORG_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."org_id"` |
| `ANYACCT` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYACCT](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyacct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_DISTRIBUTION.ACCOUNT_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."account_id"` |
| `ANYPRODUCT` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYPRODUCT](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.GL_DISTRIBUTION.M_PRODUCT_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."m_product_id"` |
| `ANYBPARTNER` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYBPARTNER](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anybpartner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_BPARTNER_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_bpartner_id"` |
| `ANYPROJECT` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYPROJECT](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyproject" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_PROJECT_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_project_id"` |
| `ANYCAMPAIGN` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYCAMPAIGN](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anycampaign" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_CAMPAIGN_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_campaign_id"` |
| `ANYACTIVITY` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYACTIVITY](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyactivity" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_ACTIVITY_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_activity_id"` |
| `ANYSALESREGION` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYSALESREGION](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anysalesregion" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_SALESREGION_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_salesregion_id"` |
| `ANYORGTRX` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYORGTRX](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyorgtrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_DISTRIBUTION.AD_ORGTRX_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."ad_orgtrx_id"` |
| `ANYLOCTO` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYLOCTO](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anylocto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_LOCTO_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_LOCTO_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_locto_id"` |
| `ANYLOCFROM` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYLOCFROM](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anylocfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_LOCFROM_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.GL_DISTRIBUTION.C_LOCFROM_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."c_locfrom_id"` |
| `ANYUSER1` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYUSER1](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyuser1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_DISTRIBUTION.USER1_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."user1_id"` |
| `ANYUSER2` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ANYUSER2](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."anyuser2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_DISTRIBUTION.USER2_ID](../../../source/tables/adempiere.gl_distribution.md) | `latest."user2_id"` |
| `PERCENTTOTAL` | `decimal(38,0)` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.PERCENTTOTAL](../../../source/tables/adempiere.gl_distribution.md) | `latest."percenttotal"` |
| `ISVALID` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ISVALID](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.GL_DISTRIBUTION.PROCESSING](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCREATEREVERSAL` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.ISCREATEREVERSAL](../../../source/tables/adempiere.gl_distribution.md) | `CASE latest."iscreatereversal" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GL_DISTRIBUTION_UU` | `varchar` |  |  | [ADEMPIERE.GL_DISTRIBUTION.GL_DISTRIBUTION_UU](../../../source/tables/adempiere.gl_distribution.md) | `latest."gl_distribution_uu"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTION.SEQNO](../../../source/tables/adempiere.gl_distribution.md) | `latest."seqno"` |
| `VALIDFROM` | `timestamp(6)` |  |  | [ADEMPIERE.GL_DISTRIBUTION.VALIDFROM](../../../source/tables/adempiere.gl_distribution.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.GL_DISTRIBUTION.VALIDTO](../../../source/tables/adempiere.gl_distribution.md) | `latest."validto"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `GL_DISTRIBUTION_ID` | unique | primary-key | the source's primary key | — |
| `GL_DISTRIBUTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_GLDIST | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_GLDISTRIBUTION | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_GLDIST | — |
| `ANYORG` | not_null | not-null | the source column is NOT NULL | — |
| `ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGORG_GLDIST | — |
| `ANYACCT` | not_null | not-null | the source column is NOT NULL | — |
| `ACCOUNT_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CEVALUEACCT_GLDIST | — |
| `ANYPRODUCT` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_GLDIST | — |
| `ANYBPARTNER` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_GLDIST | — |
| `ANYPROJECT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_GLDIST | — |
| `ANYCAMPAIGN` | not_null | not-null | the source column is NOT NULL | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_GLDIST | — |
| `ANYACTIVITY` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_GLDIST | — |
| `ANYSALESREGION` | not_null | not-null | the source column is NOT NULL | — |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGOPN_GLDIST | — |
| `ANYORGTRX` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_GLDIST | — |
| `ANYLOCTO` | not_null | not-null | the source column is NOT NULL | — |
| `C_LOCTO_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCTO_GLDIST | — |
| `ANYLOCFROM` | not_null | not-null | the source column is NOT NULL | — |
| `C_LOCFROM_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCFROM_GLDIST | — |
| `ANYUSER1` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CEVALUEUSER1_GLDIST | — |
| `ANYUSER2` | not_null | not-null | the source column is NOT NULL | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CEVALUEUSER2_GLDIST | — |
| `PERCENTTOTAL` | not_null | not-null | the source column is NOT NULL | — |
| `ISVALID` | not_null | not-null | the source column is NOT NULL | — |
| `ISCREATEREVERSAL` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_DISTRIBUTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_DISTRIBUTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "GL_DISTRIBUTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "GL_DISTRIBUTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "POSTINGTYPE",
    "C_DOCTYPE_ID",
    "C_ACCTSCHEMA_ID",
    case "ANYORG" when 'Y' then true when 'N' then false end as "ANYORG",
    "ORG_ID",
    case "ANYACCT" when 'Y' then true when 'N' then false end as "ANYACCT",
    "ACCOUNT_ID",
    case "ANYPRODUCT" when 'Y' then true when 'N' then false end as "ANYPRODUCT",
    "M_PRODUCT_ID",
    case "ANYBPARTNER" when 'Y' then true when 'N' then false end as "ANYBPARTNER",
    "C_BPARTNER_ID",
    case "ANYPROJECT" when 'Y' then true when 'N' then false end as "ANYPROJECT",
    "C_PROJECT_ID",
    case "ANYCAMPAIGN" when 'Y' then true when 'N' then false end as "ANYCAMPAIGN",
    "C_CAMPAIGN_ID",
    case "ANYACTIVITY" when 'Y' then true when 'N' then false end as "ANYACTIVITY",
    "C_ACTIVITY_ID",
    case "ANYSALESREGION" when 'Y' then true when 'N' then false end as "ANYSALESREGION",
    "C_SALESREGION_ID",
    case "ANYORGTRX" when 'Y' then true when 'N' then false end as "ANYORGTRX",
    "AD_ORGTRX_ID",
    case "ANYLOCTO" when 'Y' then true when 'N' then false end as "ANYLOCTO",
    "C_LOCTO_ID",
    case "ANYLOCFROM" when 'Y' then true when 'N' then false end as "ANYLOCFROM",
    "C_LOCFROM_ID",
    case "ANYUSER1" when 'Y' then true when 'N' then false end as "ANYUSER1",
    "USER1_ID",
    case "ANYUSER2" when 'Y' then true when 'N' then false end as "ANYUSER2",
    "USER2_ID",
    "PERCENTTOTAL",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "ISCREATEREVERSAL" when 'Y' then true when 'N' then false end as "ISCREATEREVERSAL",
    "GL_DISTRIBUTION_UU",
    "SEQNO",
    "VALIDFROM",
    "VALIDTO",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

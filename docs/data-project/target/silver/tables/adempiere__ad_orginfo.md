---
title: "ADEMPIERE__AD_ORGINFO"
order: 284
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.a336e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_ORGINFO

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ORGINFO](../../../source/tables/adempiere.ad_orginfo.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ORGINFO` |
| Relation | `silver_ADEMPIERE.AD_ORGINFO` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ORGINFO.sql` |
| Materialized | table |
| Key | AD_ORG_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_ORG_ID` | `bigint` |  | unique, not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_ORGINFO.AD_ORG_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."ad_org_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_ORGINFO.AD_CLIENT_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."ad_client_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_ORGINFO.ISACTIVE](../../../source/tables/adempiere.ad_orginfo.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_ORGINFO.CREATED](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_ORGINFO.CREATEDBY](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_ORGINFO.UPDATED](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_ORGINFO.UPDATEDBY](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."updatedby"` |
| `C_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.AD_ORGINFO.C_LOCATION_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."c_location_id"` |
| `DUNS` | `varchar` |  | not_null | [ADEMPIERE.AD_ORGINFO.DUNS](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."duns"` |
| `TAXID` | `varchar` |  | not_null | [ADEMPIERE.AD_ORGINFO.TAXID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."taxid"` |
| `PA_GOAL_ID` | `bigint` |  |  | [ADEMPIERE.AD_ORGINFO.PA_GOAL_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."pa_goal_id"` |
| `SUPERVISOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_ORGINFO.SUPERVISOR_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."supervisor_id"` |
| `PARENT_ORG_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_ORGINFO.PARENT_ORG_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."parent_org_id"` |
| `AD_ORGTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID" | [ADEMPIERE.AD_ORGINFO.AD_ORGTYPE_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."ad_orgtype_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.AD_ORGINFO.M_WAREHOUSE_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."m_warehouse_id"` |
| `TRANSFERBANK_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANK."C_BANK_ID" | [ADEMPIERE.AD_ORGINFO.TRANSFERBANK_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."transferbank_id"` |
| `TRANSFERCASHBOOK_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.AD_ORGINFO.TRANSFERCASHBOOK_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."transfercashbook_id"` |
| `RECEIPTFOOTERMSG` | `varchar` |  |  | [ADEMPIERE.AD_ORGINFO.RECEIPTFOOTERMSG](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."receiptfootermsg"` |
| `DROPSHIP_WAREHOUSE_ID` | `bigint` |  | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.AD_ORGINFO.DROPSHIP_WAREHOUSE_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."dropship_warehouse_id"` |
| `C_CALENDAR_ID` | `bigint` |  | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | [ADEMPIERE.AD_ORGINFO.C_CALENDAR_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."c_calendar_id"` |
| `LOGO_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_ORGINFO.LOGO_ID](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."logo_id"` |
| `PHONE` | `varchar` |  |  | [ADEMPIERE.AD_ORGINFO.PHONE](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."phone"` |
| `PHONE2` | `varchar` |  |  | [ADEMPIERE.AD_ORGINFO.PHONE2](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."phone2"` |
| `FAX` | `varchar` |  |  | [ADEMPIERE.AD_ORGINFO.FAX](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."fax"` |
| `EMAIL` | `varchar` |  |  | [ADEMPIERE.AD_ORGINFO.EMAIL](../../../source/tables/adempiere.ad_orginfo.md) | `LOWER(TO_HEX(HMAC_SHA256(TO_UTF8(CAST(bronze."email" AS VARCHAR)), TO_UTF8('var:ekos_pii_key'))))` |
| `AD_ORGINFO_UU` | `varchar` |  |  | [ADEMPIERE.AD_ORGINFO.AD_ORGINFO_UU](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."ad_orginfo_uu"` |
| `TIMEZONE` | `varchar` |  |  | [ADEMPIERE.AD_ORGINFO.TIMEZONE](../../../source/tables/adempiere.ad_orginfo.md) | `bronze."timezone"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_ORG_ID` | unique | primary-key | the source's primary key | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADORGINFO | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key C_LOCATION_AD_ORGINFO | — |
| `DUNS` | not_null | not-null | the source column is NOT NULL | — |
| `TAXID` | not_null | not-null | the source column is NOT NULL | — |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADORGINFO | — |
| `PARENT_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGPARENT_ADORGINFO | — |
| `AD_ORGTYPE_ID` | relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID" | foreign-key | foreign key ADORGTYPE_ADORGINFO | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_ADORGINFO | — |
| `TRANSFERBANK_ID` | relationships → ADEMPIERE__C_BANK."C_BANK_ID" | foreign-key | foreign key CBANK_ADORGINFO | — |
| `TRANSFERCASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CCASHBOOK_ADORGINFO | — |
| `DROPSHIP_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key DROPSHIPWAREHOUSE_ADORGINFO | — |
| `C_CALENDAR_ID` | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | foreign-key | foreign key CCALENDAR_ADORGINFO | — |
| `LOGO_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key LOGO_ADORGINFO | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ORGINFO') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ORGINFO') }}
)

select
    "AD_ORG_ID",
    "AD_CLIENT_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_LOCATION_ID",
    "DUNS",
    "TAXID",
    "PA_GOAL_ID",
    "SUPERVISOR_ID",
    "PARENT_ORG_ID",
    "AD_ORGTYPE_ID",
    "M_WAREHOUSE_ID",
    "TRANSFERBANK_ID",
    "TRANSFERCASHBOOK_ID",
    "RECEIPTFOOTERMSG",
    "DROPSHIP_WAREHOUSE_ID",
    "C_CALENDAR_ID",
    "LOGO_ID",
    "PHONE",
    "PHONE2",
    "FAX",
    lower(to_hex(hmac_sha256(
        to_utf8(cast("EMAIL" as varchar)),
        to_utf8('{{ var("ekos_pii_key") }}')
    ))) as "EMAIL",
    "AD_ORGINFO_UU",
    "TIMEZONE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```

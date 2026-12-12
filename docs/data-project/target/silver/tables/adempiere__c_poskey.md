---
title: "ADEMPIERE__C_POSKEY"
order: 675
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fbf0fb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_POSKEY

The silver table `silver_ADEMPIERE.C_POSKEY` holds the source table `ADEMPIERE.C_POSKEY` cleaned and typed for use: 22 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_POSKEY](../../../source/data-model/c/c_poskey.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_POSKEY` |
| Relation | `silver_ADEMPIERE.C_POSKEY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_POSKEY.sql` |
| Materialized | table |
| Key | C_POSKEY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_POSKEY_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_POSKEY.C_POSKEY_ID](../../../source/data-model/c/c_poskey.md) | `latest."c_poskey_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_POSKEY.AD_CLIENT_ID](../../../source/data-model/c/c_poskey.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_POSKEY.AD_ORG_ID](../../../source/data-model/c/c_poskey.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_POSKEY.ISACTIVE](../../../source/data-model/c/c_poskey.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_POSKEY.CREATED](../../../source/data-model/c/c_poskey.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_POSKEY.CREATEDBY](../../../source/data-model/c/c_poskey.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_POSKEY.UPDATED](../../../source/data-model/c/c_poskey.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_POSKEY.UPDATEDBY](../../../source/data-model/c/c_poskey.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_POSKEY.NAME](../../../source/data-model/c/c_poskey.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_POSKEY.DESCRIPTION](../../../source/data-model/c/c_poskey.md) | `latest."description"` |
| `C_POSKEYLAYOUT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | [ADEMPIERE.C_POSKEY.C_POSKEYLAYOUT_ID](../../../source/data-model/c/c_poskey.md) | `latest."c_poskeylayout_id"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.C_POSKEY.SEQNO](../../../source/data-model/c/c_poskey.md) | `latest."seqno"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_POSKEY.M_PRODUCT_ID](../../../source/data-model/c/c_poskey.md) | `latest."m_product_id"` |
| `QTY` | `decimal(38,0)` |  | [ADEMPIERE.C_POSKEY.QTY](../../../source/data-model/c/c_poskey.md) | `latest."qty"` |
| `AD_PRINTCOLOR_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.C_POSKEY.AD_PRINTCOLOR_ID](../../../source/data-model/c/c_poskey.md) | `latest."ad_printcolor_id"` |
| `C_POSKEY_UU` | `varchar` |  | [ADEMPIERE.C_POSKEY.C_POSKEY_UU](../../../source/data-model/c/c_poskey.md) | `latest."c_poskey_uu"` |
| `SUBKEYLAYOUT_ID` | `bigint` | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | [ADEMPIERE.C_POSKEY.SUBKEYLAYOUT_ID](../../../source/data-model/c/c_poskey.md) | `latest."subkeylayout_id"` |
| `TEXT` | `varchar` |  | [ADEMPIERE.C_POSKEY.TEXT](../../../source/data-model/c/c_poskey.md) | `latest."text"` |
| `SPANX` | `bigint` |  | [ADEMPIERE.C_POSKEY.SPANX](../../../source/data-model/c/c_poskey.md) | `latest."spanx"` |
| `SPANY` | `bigint` |  | [ADEMPIERE.C_POSKEY.SPANY](../../../source/data-model/c/c_poskey.md) | `latest."spany"` |
| `AD_IMAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.C_POSKEY.AD_IMAGE_ID](../../../source/data-model/c/c_poskey.md) | `latest."ad_image_id"` |
| `AD_PRINTFONT_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | [ADEMPIERE.C_POSKEY.AD_PRINTFONT_ID](../../../source/data-model/c/c_poskey.md) | `latest."ad_printfont_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_POSKEY_ID` | unique | primary-key | the source's primary key |
| `C_POSKEY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `C_POSKEYLAYOUT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_POSKEYLAYOUT_ID` | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | foreign-key | foreign key CPOSKEYLAYOUT_C_POSKEY |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CPOSKEY |
| `AD_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_CPOSKEY |
| `SUBKEYLAYOUT_ID` | relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID" | foreign-key | foreign key SUBKEYLAYOUT_CPOSKEY |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_CPOSKEY |
| `AD_PRINTFONT_ID` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | foreign-key | foreign key ADPRINTFONT_CPOSKEY |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_POSKEY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_POSKEY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_POSKEY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_POSKEY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_POSKEYLAYOUT_ID",
    "SEQNO",
    "M_PRODUCT_ID",
    "QTY",
    "AD_PRINTCOLOR_ID",
    "C_POSKEY_UU",
    "SUBKEYLAYOUT_ID",
    "TEXT",
    "SPANX",
    "SPANY",
    "AD_IMAGE_ID",
    "AD_PRINTFONT_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

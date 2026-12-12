---
title: "ADEMPIERE__R_REQUESTUPDATE"
order: 1004
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.57b55a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__R_REQUESTUPDATE

The silver table `silver_ADEMPIERE.R_REQUESTUPDATE` holds the source table `ADEMPIERE.R_REQUESTUPDATE` cleaned and typed for use: 17 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.R_REQUESTUPDATE](../../../source/data-model/r/r_requestupdate.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_REQUESTUPDATE` |
| Relation | `silver_ADEMPIERE.R_REQUESTUPDATE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_REQUESTUPDATE.sql` |
| Materialized | table |
| Key | R_REQUESTUPDATE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `R_REQUESTUPDATE_ID` | `bigint` | unique, not_null | [ADEMPIERE.R_REQUESTUPDATE.R_REQUESTUPDATE_ID](../../../source/data-model/r/r_requestupdate.md) | `latest."r_requestupdate_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUESTUPDATE.AD_CLIENT_ID](../../../source/data-model/r/r_requestupdate.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUESTUPDATE.AD_ORG_ID](../../../source/data-model/r/r_requestupdate.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.R_REQUESTUPDATE.ISACTIVE](../../../source/data-model/r/r_requestupdate.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUESTUPDATE.CREATED](../../../source/data-model/r/r_requestupdate.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUESTUPDATE.CREATEDBY](../../../source/data-model/r/r_requestupdate.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUESTUPDATE.UPDATED](../../../source/data-model/r/r_requestupdate.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUESTUPDATE.UPDATEDBY](../../../source/data-model/r/r_requestupdate.md) | `latest."updatedby"` |
| `R_REQUEST_ID` | `bigint` | not_null, relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | [ADEMPIERE.R_REQUESTUPDATE.R_REQUEST_ID](../../../source/data-model/r/r_requestupdate.md) | `latest."r_request_id"` |
| `CONFIDENTIALTYPEENTRY` | `varchar` | not_null, accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | [ADEMPIERE.R_REQUESTUPDATE.CONFIDENTIALTYPEENTRY](../../../source/data-model/r/r_requestupdate.md) | `latest."confidentialtypeentry"` |
| `STARTTIME` | `timestamp(6)` |  | [ADEMPIERE.R_REQUESTUPDATE.STARTTIME](../../../source/data-model/r/r_requestupdate.md) | `latest."starttime"` |
| `ENDTIME` | `timestamp(6)` |  | [ADEMPIERE.R_REQUESTUPDATE.ENDTIME](../../../source/data-model/r/r_requestupdate.md) | `latest."endtime"` |
| `QTYSPENT` | `decimal(38,0)` |  | [ADEMPIERE.R_REQUESTUPDATE.QTYSPENT](../../../source/data-model/r/r_requestupdate.md) | `latest."qtyspent"` |
| `QTYINVOICED` | `decimal(38,0)` |  | [ADEMPIERE.R_REQUESTUPDATE.QTYINVOICED](../../../source/data-model/r/r_requestupdate.md) | `latest."qtyinvoiced"` |
| `M_PRODUCTSPENT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.R_REQUESTUPDATE.M_PRODUCTSPENT_ID](../../../source/data-model/r/r_requestupdate.md) | `latest."m_productspent_id"` |
| `RESULT` | `varchar` |  | [ADEMPIERE.R_REQUESTUPDATE.RESULT](../../../source/data-model/r/r_requestupdate.md) | `latest."result"` |
| `R_REQUESTUPDATE_UU` | `varchar` |  | [ADEMPIERE.R_REQUESTUPDATE.R_REQUESTUPDATE_UU](../../../source/data-model/r/r_requestupdate.md) | `latest."r_requestupdate_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `R_REQUESTUPDATE_ID` | unique | primary-key | the source's primary key |
| `R_REQUESTUPDATE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `R_REQUEST_ID` | not_null | not-null | the source column is NOT NULL |
| `R_REQUEST_ID` | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | foreign-key | foreign key RREQUEST_RREQUESTUPDATE |
| `CONFIDENTIALTYPEENTRY` | not_null | not-null | the source column is NOT NULL |
| `CONFIDENTIALTYPEENTRY` | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_PRODUCTSPENT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCTSPENT_RREQUESTUPDATE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_REQUESTUPDATE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_REQUESTUPDATE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "R_REQUESTUPDATE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "R_REQUESTUPDATE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "R_REQUEST_ID",
    "CONFIDENTIALTYPEENTRY",
    "STARTTIME",
    "ENDTIME",
    "QTYSPENT",
    "QTYINVOICED",
    "M_PRODUCTSPENT_ID",
    "RESULT",
    "R_REQUESTUPDATE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

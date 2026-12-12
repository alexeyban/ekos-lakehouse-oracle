---
title: "ADEMPIERE__AD_USERMAIL"
order: 407
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b8f139
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERMAIL

The silver table `silver_ADEMPIERE.AD_USERMAIL` holds the source table `ADEMPIERE.AD_USERMAIL` cleaned and typed for use: 21 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERMAIL](../../../source/data-model/ad/ad_usermail.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERMAIL` |
| Relation | `silver_ADEMPIERE.AD_USERMAIL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERMAIL.sql` |
| Materialized | table |
| Key | AD_USERMAIL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERMAIL_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERMAIL.AD_USERMAIL_ID](../../../source/data-model/ad/ad_usermail.md) | `latest."ad_usermail_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERMAIL.AD_CLIENT_ID](../../../source/data-model/ad/ad_usermail.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERMAIL.AD_ORG_ID](../../../source/data-model/ad/ad_usermail.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERMAIL.ISACTIVE](../../../source/data-model/ad/ad_usermail.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERMAIL.CREATED](../../../source/data-model/ad/ad_usermail.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERMAIL.CREATEDBY](../../../source/data-model/ad/ad_usermail.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERMAIL.UPDATED](../../../source/data-model/ad/ad_usermail.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERMAIL.UPDATEDBY](../../../source/data-model/ad/ad_usermail.md) | `latest."updatedby"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERMAIL.AD_USER_ID](../../../source/data-model/ad/ad_usermail.md) | `latest."ad_user_id"` |
| `R_MAILTEXT_ID` | `bigint` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_USERMAIL.R_MAILTEXT_ID](../../../source/data-model/ad/ad_usermail.md) | `latest."r_mailtext_id"` |
| `W_MAILMSG_ID` | `bigint` | relationships → ADEMPIERE__W_MAILMSG."W_MAILMSG_ID" | [ADEMPIERE.AD_USERMAIL.W_MAILMSG_ID](../../../source/data-model/ad/ad_usermail.md) | `latest."w_mailmsg_id"` |
| `MESSAGEID` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.MESSAGEID](../../../source/data-model/ad/ad_usermail.md) | `latest."messageid"` |
| `DELIVERYCONFIRMATION` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.DELIVERYCONFIRMATION](../../../source/data-model/ad/ad_usermail.md) | `latest."deliveryconfirmation"` |
| `ISDELIVERED` | `varchar` | accepted values `N` No, `Y` Yes | [ADEMPIERE.AD_USERMAIL.ISDELIVERED](../../../source/data-model/ad/ad_usermail.md) | `latest."isdelivered"` |
| `SUBJECT` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.SUBJECT](../../../source/data-model/ad/ad_usermail.md) | `latest."subject"` |
| `MAILTEXT` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.MAILTEXT](../../../source/data-model/ad/ad_usermail.md) | `latest."mailtext"` |
| `AD_USERMAIL_UU` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.AD_USERMAIL_UU](../../../source/data-model/ad/ad_usermail.md) | `latest."ad_usermail_uu"` |
| `EMAILFROM` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.EMAILFROM](../../../source/data-model/ad/ad_usermail.md) | `latest."emailfrom"` |
| `RECIPIENTBCC` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.RECIPIENTBCC](../../../source/data-model/ad/ad_usermail.md) | `latest."recipientbcc"` |
| `RECIPIENTCC` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.RECIPIENTCC](../../../source/data-model/ad/ad_usermail.md) | `latest."recipientcc"` |
| `RECIPIENTTO` | `varchar` |  | [ADEMPIERE.AD_USERMAIL.RECIPIENTTO](../../../source/data-model/ad/ad_usermail.md) | `latest."recipientto"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERMAIL_ID` | unique | primary-key | the source's primary key |
| `AD_USERMAIL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERMAIL |
| `R_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_ADUSERMAIL |
| `W_MAILMSG_ID` | relationships → ADEMPIERE__W_MAILMSG."W_MAILMSG_ID" | foreign-key | foreign key WMAILMSG_ADUSERMAIL |
| `ISDELIVERED` | accepted values `N` No, `Y` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERMAIL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERMAIL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERMAIL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERMAIL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USER_ID",
    "R_MAILTEXT_ID",
    "W_MAILMSG_ID",
    "MESSAGEID",
    "DELIVERYCONFIRMATION",
    "ISDELIVERED",
    "SUBJECT",
    "MAILTEXT",
    "AD_USERMAIL_UU",
    "EMAILFROM",
    "RECIPIENTBCC",
    "RECIPIENTCC",
    "RECIPIENTTO",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

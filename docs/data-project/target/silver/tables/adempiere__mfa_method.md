---
title: "ADEMPIERE__MFA_METHOD"
order: 801
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c66096
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__MFA_METHOD

The silver table `silver_ADEMPIERE.MFA_METHOD` holds the source table `ADEMPIERE.MFA_METHOD` cleaned and typed for use: 21 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) |
| Bronze | `bronze_idem_ADEMPIERE.MFA_METHOD` |
| Relation | `silver_ADEMPIERE.MFA_METHOD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__MFA_METHOD.sql` |
| Materialized | table |
| Key | MFA_METHOD_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `MFA_METHOD_ID` | `bigint` | unique, not_null | [ADEMPIERE.MFA_METHOD.MFA_METHOD_ID](../../../source/data-model/mfa/mfa_method.md) | `latest."mfa_method_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.MFA_METHOD.AD_CLIENT_ID](../../../source/data-model/mfa/mfa_method.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.MFA_METHOD.AD_ORG_ID](../../../source/data-model/mfa/mfa_method.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.MFA_METHOD.CREATED](../../../source/data-model/mfa/mfa_method.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.MFA_METHOD.CREATEDBY](../../../source/data-model/mfa/mfa_method.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.MFA_METHOD.DESCRIPTION](../../../source/data-model/mfa/mfa_method.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.MFA_METHOD.HELP](../../../source/data-model/mfa/mfa_method.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.MFA_METHOD.ISACTIVE](../../../source/data-model/mfa/mfa_method.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MFA_METHOD_UU` | `varchar` |  | [ADEMPIERE.MFA_METHOD.MFA_METHOD_UU](../../../source/data-model/mfa/mfa_method.md) | `latest."mfa_method_uu"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.MFA_METHOD.NAME](../../../source/data-model/mfa/mfa_method.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.MFA_METHOD.UPDATED](../../../source/data-model/mfa/mfa_method.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.MFA_METHOD.UPDATEDBY](../../../source/data-model/mfa/mfa_method.md) | `latest."updatedby"` |
| `METHOD` | `varchar` | not_null, accepted values `EMail` EMail, `TOTP` Time-Based One-Time Password | [ADEMPIERE.MFA_METHOD.METHOD](../../../source/data-model/mfa/mfa_method.md) | `latest."method"` |
| `MFATYPE` | `varchar` | accepted values `A` Something you Are (Biometrics), `H` Something you Have, `K` Something you Know, `L` Location | [ADEMPIERE.MFA_METHOD.MFATYPE](../../../source/data-model/mfa/mfa_method.md) | `latest."mfatype"` |
| `MFAISSUER` | `varchar` |  | [ADEMPIERE.MFA_METHOD.MFAISSUER](../../../source/data-model/mfa/mfa_method.md) | `latest."mfaissuer"` |
| `MFAALLOWEDTIMEDISCREPANCY` | `bigint` |  | [ADEMPIERE.MFA_METHOD.MFAALLOWEDTIMEDISCREPANCY](../../../source/data-model/mfa/mfa_method.md) | `latest."mfaallowedtimediscrepancy"` |
| `MFATIMEPROVIDER` | `varchar` | accepted values `N` Ntp, `S` System | [ADEMPIERE.MFA_METHOD.MFATIMEPROVIDER](../../../source/data-model/mfa/mfa_method.md) | `latest."mfatimeprovider"` |
| `MFATIMESERVER` | `varchar` |  | [ADEMPIERE.MFA_METHOD.MFATIMESERVER](../../../source/data-model/mfa/mfa_method.md) | `latest."mfatimeserver"` |
| `EXPIREINMINUTES` | `bigint` |  | [ADEMPIERE.MFA_METHOD.EXPIREINMINUTES](../../../source/data-model/mfa/mfa_method.md) | `latest."expireinminutes"` |
| `R_MAILTEXT_ID` | `bigint` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.MFA_METHOD.R_MAILTEXT_ID](../../../source/data-model/mfa/mfa_method.md) | `latest."r_mailtext_id"` |
| `MFA_ELEMENTPRM_ID` | `bigint` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | [ADEMPIERE.MFA_METHOD.MFA_ELEMENTPRM_ID](../../../source/data-model/mfa/mfa_method.md) | `latest."mfa_elementprm_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `MFA_METHOD_ID` | unique | primary-key | the source's primary key |
| `MFA_METHOD_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `METHOD` | not_null | not-null | the source column is NOT NULL |
| `METHOD` | accepted values `EMail` EMail, `TOTP` Time-Based One-Time Password | code-list | the application model's list (code-declared; the dictionary can add values) |
| `MFATYPE` | accepted values `A` Something you Are (Biometrics), `H` Something you Have, `K` Something you Know, `L` Location | code-list | the application model's list (code-declared; the dictionary can add values) |
| `MFATIMEPROVIDER` | accepted values `N` Ntp, `S` System | code-list | the application model's list (code-declared; the dictionary can add values) |
| `R_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_MFAMETHOD |
| `MFA_ELEMENTPRM_ID` | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID" | foreign-key | foreign key MFAELEMENTPRM_MFAMETHOD |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='MFA_METHOD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'MFA_METHOD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "MFA_METHOD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "MFA_METHOD_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "MFA_METHOD_UU",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "METHOD",
    "MFATYPE",
    "MFAISSUER",
    "MFAALLOWEDTIMEDISCREPANCY",
    "MFATIMEPROVIDER",
    "MFATIMESERVER",
    "EXPIREINMINUTES",
    "R_MAILTEXT_ID",
    "MFA_ELEMENTPRM_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

---
title: "ADEMPIERE__GL_JOURNALGENERATOR"
order: 763
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.694d30
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__GL_JOURNALGENERATOR

The silver table `silver_ADEMPIERE.GL_JOURNALGENERATOR` holds the source table `ADEMPIERE.GL_JOURNALGENERATOR` cleaned and typed for use: 19 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATOR` |
| Relation | `silver_ADEMPIERE.GL_JOURNALGENERATOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_JOURNALGENERATOR.sql` |
| Materialized | table |
| Key | GL_JOURNALGENERATOR_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `GL_JOURNALGENERATOR_ID` | `bigint` | unique, not_null | [ADEMPIERE.GL_JOURNALGENERATOR.GL_JOURNALGENERATOR_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."gl_journalgenerator_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.AD_CLIENT_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.AD_ORG_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.CREATED](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.CREATEDBY](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.GL_JOURNALGENERATOR.DESCRIPTION](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.GL_JOURNALGENERATOR.HELP](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.ISACTIVE](../../../source/data-model/gl/gl_journalgenerator.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.NAME](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.UPDATED](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATOR.UPDATEDBY](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."updatedby"` |
| `C_ELEMENTVALUEADJUSTDR_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALGENERATOR.C_ELEMENTVALUEADJUSTDR_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."c_elementvalueadjustdr_id"` |
| `C_ELEMENTVALUEADJUSTCR_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALGENERATOR.C_ELEMENTVALUEADJUSTCR_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."c_elementvalueadjustcr_id"` |
| `C_DOCTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.GL_JOURNALGENERATOR.C_DOCTYPE_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."c_doctype_id"` |
| `GL_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.GL_JOURNALGENERATOR.GL_CATEGORY_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."gl_category_id"` |
| `GENERATEGLJOURNAL` | `varchar` |  | [ADEMPIERE.GL_JOURNALGENERATOR.GENERATEGLJOURNAL](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."generategljournal"` |
| `C_ACCTSCHEMA_ID` | `bigint` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.GL_JOURNALGENERATOR.C_ACCTSCHEMA_ID](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."c_acctschema_id"` |
| `POSTINGTYPE` | `varchar` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.GL_JOURNALGENERATOR.POSTINGTYPE](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."postingtype"` |
| `GL_JOURNALGENERATOR_UU` | `varchar` |  | [ADEMPIERE.GL_JOURNALGENERATOR.GL_JOURNALGENERATOR_UU](../../../source/data-model/gl/gl_journalgenerator.md) | `latest."gl_journalgenerator_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `GL_JOURNALGENERATOR_ID` | unique | primary-key | the source's primary key |
| `GL_JOURNALGENERATOR_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_ELEMENTVALUEADJUSTDR_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEADJUSTDR_QSSJOURN |
| `C_ELEMENTVALUEADJUSTCR_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEADJUSTCR_QSSJOURN |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_QSSJOURNALGENERATOR |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_QSSJOURNALGENERATOR |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_QSSJOURNALGENERATO |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_JOURNALGENERATOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_JOURNALGENERATOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "GL_JOURNALGENERATOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "GL_JOURNALGENERATOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "C_ELEMENTVALUEADJUSTDR_ID",
    "C_ELEMENTVALUEADJUSTCR_ID",
    "C_DOCTYPE_ID",
    "GL_CATEGORY_ID",
    "GENERATEGLJOURNAL",
    "C_ACCTSCHEMA_ID",
    "POSTINGTYPE",
    "GL_JOURNALGENERATOR_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

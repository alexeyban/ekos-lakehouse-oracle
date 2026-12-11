---
title: "ADEMPIERE__C_BP_EDI"
order: 574
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5a7d9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BP_EDI

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BP_EDI](../../../source/tables/adempiere.c_bp_edi.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BP_EDI` |
| Relation | `silver_ADEMPIERE.C_BP_EDI` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BP_EDI.sql` |
| Materialized | table |
| Key | C_BP_EDI_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BP_EDI_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BP_EDI.C_BP_EDI_ID](../../../source/tables/adempiere.c_bp_edi.md) | `latest."c_bp_edi_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_EDI.AD_CLIENT_ID](../../../source/tables/adempiere.c_bp_edi.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_EDI.AD_ORG_ID](../../../source/tables/adempiere.c_bp_edi.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BP_EDI.ISACTIVE](../../../source/tables/adempiere.c_bp_edi.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_EDI.CREATED](../../../source/tables/adempiere.c_bp_edi.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_EDI.CREATEDBY](../../../source/tables/adempiere.c_bp_edi.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_EDI.UPDATED](../../../source/tables/adempiere.c_bp_edi.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_EDI.UPDATEDBY](../../../source/tables/adempiere.c_bp_edi.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_BP_EDI.NAME](../../../source/tables/adempiere.c_bp_edi.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BP_EDI.DESCRIPTION](../../../source/tables/adempiere.c_bp_edi.md) | `latest."description"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BP_EDI.C_BPARTNER_ID](../../../source/tables/adempiere.c_bp_edi.md) | `latest."c_bpartner_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.C_BP_EDI.M_WAREHOUSE_ID](../../../source/tables/adempiere.c_bp_edi.md) | `latest."m_warehouse_id"` |
| `EDITYPE` | `varchar` |  | not_null, accepted_values ['E', 'M', 'X'] | [ADEMPIERE.C_BP_EDI.EDITYPE](../../../source/tables/adempiere.c_bp_edi.md) | `latest."editype"` |
| `ISAUDITED` | `boolean` |  | not_null | [ADEMPIERE.C_BP_EDI.ISAUDITED](../../../source/tables/adempiere.c_bp_edi.md) | `CASE latest."isaudited" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CUSTOMERNO` | `varchar` |  | not_null | [ADEMPIERE.C_BP_EDI.CUSTOMERNO](../../../source/tables/adempiere.c_bp_edi.md) | `latest."customerno"` |
| `AD_SEQUENCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | [ADEMPIERE.C_BP_EDI.AD_SEQUENCE_ID](../../../source/tables/adempiere.c_bp_edi.md) | `latest."ad_sequence_id"` |
| `EMAIL_TO` | `varchar` |  |  | [ADEMPIERE.C_BP_EDI.EMAIL_TO](../../../source/tables/adempiere.c_bp_edi.md) | `latest."email_to"` |
| `EMAIL_FROM` | `varchar` |  |  | [ADEMPIERE.C_BP_EDI.EMAIL_FROM](../../../source/tables/adempiere.c_bp_edi.md) | `latest."email_from"` |
| `EMAIL_FROM_UID` | `varchar` |  |  | [ADEMPIERE.C_BP_EDI.EMAIL_FROM_UID](../../../source/tables/adempiere.c_bp_edi.md) | `latest."email_from_uid"` |
| `EMAIL_FROM_PWD` | `varchar` |  |  | [ADEMPIERE.C_BP_EDI.EMAIL_FROM_PWD](../../../source/tables/adempiere.c_bp_edi.md) | `latest."email_from_pwd"` |
| `EMAIL_ERROR_TO` | `varchar` |  | not_null | [ADEMPIERE.C_BP_EDI.EMAIL_ERROR_TO](../../../source/tables/adempiere.c_bp_edi.md) | `latest."email_error_to"` |
| `ISINFOSENT` | `boolean` |  | not_null | [ADEMPIERE.C_BP_EDI.ISINFOSENT](../../../source/tables/adempiere.c_bp_edi.md) | `CASE latest."isinfosent" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EMAIL_INFO_TO` | `varchar` |  | not_null | [ADEMPIERE.C_BP_EDI.EMAIL_INFO_TO](../../../source/tables/adempiere.c_bp_edi.md) | `latest."email_info_to"` |
| `SENDINQUIRY` | `boolean` |  | not_null | [ADEMPIERE.C_BP_EDI.SENDINQUIRY](../../../source/tables/adempiere.c_bp_edi.md) | `CASE latest."sendinquiry" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RECEIVEINQUIRYREPLY` | `boolean` |  | not_null | [ADEMPIERE.C_BP_EDI.RECEIVEINQUIRYREPLY](../../../source/tables/adempiere.c_bp_edi.md) | `CASE latest."receiveinquiryreply" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SENDORDER` | `boolean` |  | not_null | [ADEMPIERE.C_BP_EDI.SENDORDER](../../../source/tables/adempiere.c_bp_edi.md) | `CASE latest."sendorder" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RECEIVEORDERREPLY` | `boolean` |  | not_null | [ADEMPIERE.C_BP_EDI.RECEIVEORDERREPLY](../../../source/tables/adempiere.c_bp_edi.md) | `CASE latest."receiveorderreply" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BP_EDI_UU` | `varchar` |  |  | [ADEMPIERE.C_BP_EDI.C_BP_EDI_UU](../../../source/tables/adempiere.c_bp_edi.md) | `latest."c_bp_edi_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BP_EDI_ID` | unique | primary-key | the source's primary key | — |
| `C_BP_EDI_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key C_BPARTNER_CBPEDI | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_CBPEDI | — |
| `EDITYPE` | not_null | not-null | the source column is NOT NULL | — |
| `EDITYPE` | accepted_values ['E', 'M', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISAUDITED` | not_null | not-null | the source column is NOT NULL | — |
| `CUSTOMERNO` | not_null | not-null | the source column is NOT NULL | — |
| `AD_SEQUENCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_SEQUENCE_ID` | relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID" | foreign-key | foreign key ADSEQUENCE_CBPEDI | — |
| `EMAIL_ERROR_TO` | not_null | not-null | the source column is NOT NULL | — |
| `ISINFOSENT` | not_null | not-null | the source column is NOT NULL | — |
| `EMAIL_INFO_TO` | not_null | not-null | the source column is NOT NULL | — |
| `SENDINQUIRY` | not_null | not-null | the source column is NOT NULL | — |
| `RECEIVEINQUIRYREPLY` | not_null | not-null | the source column is NOT NULL | — |
| `SENDORDER` | not_null | not-null | the source column is NOT NULL | — |
| `RECEIVEORDERREPLY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BP_EDI') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BP_EDI') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BP_EDI_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BP_EDI_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_BPARTNER_ID",
    "M_WAREHOUSE_ID",
    "EDITYPE",
    case "ISAUDITED" when 'Y' then true when 'N' then false end as "ISAUDITED",
    "CUSTOMERNO",
    "AD_SEQUENCE_ID",
    "EMAIL_TO",
    "EMAIL_FROM",
    "EMAIL_FROM_UID",
    "EMAIL_FROM_PWD",
    "EMAIL_ERROR_TO",
    case "ISINFOSENT" when 'Y' then true when 'N' then false end as "ISINFOSENT",
    "EMAIL_INFO_TO",
    case "SENDINQUIRY" when 'Y' then true when 'N' then false end as "SENDINQUIRY",
    case "RECEIVEINQUIRYREPLY" when 'Y' then true when 'N' then false end as "RECEIVEINQUIRYREPLY",
    case "SENDORDER" when 'Y' then true when 'N' then false end as "SENDORDER",
    case "RECEIVEORDERREPLY" when 'Y' then true when 'N' then false end as "RECEIVEORDERREPLY",
    "C_BP_EDI_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

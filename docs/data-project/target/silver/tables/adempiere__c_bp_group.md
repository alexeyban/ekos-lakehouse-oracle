---
title: "ADEMPIERE__C_BP_GROUP"
order: 576
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.e1931a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BP_GROUP

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BP_GROUP](../../../source/tables/adempiere.c_bp_group.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BP_GROUP` |
| Relation | `silver_ADEMPIERE.C_BP_GROUP` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BP_GROUP.sql` |
| Materialized | table |
| Key | C_BP_GROUP_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BP_GROUP_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BP_GROUP.C_BP_GROUP_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."c_bp_group_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP.AD_CLIENT_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP.AD_ORG_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BP_GROUP.ISACTIVE](../../../source/tables/adempiere.c_bp_group.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_GROUP.CREATED](../../../source/tables/adempiere.c_bp_group.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP.CREATEDBY](../../../source/tables/adempiere.c_bp_group.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BP_GROUP.UPDATED](../../../source/tables/adempiere.c_bp_group.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BP_GROUP.UPDATEDBY](../../../source/tables/adempiere.c_bp_group.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.C_BP_GROUP.VALUE](../../../source/tables/adempiere.c_bp_group.md) | `latest."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_BP_GROUP.NAME](../../../source/tables/adempiere.c_bp_group.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BP_GROUP.DESCRIPTION](../../../source/tables/adempiere.c_bp_group.md) | `latest."description"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.C_BP_GROUP.ISDEFAULT](../../../source/tables/adempiere.c_bp_group.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.C_BP_GROUP.AD_PRINTCOLOR_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."ad_printcolor_id"` |
| `ISCONFIDENTIALINFO` | `boolean` |  | not_null | [ADEMPIERE.C_BP_GROUP.ISCONFIDENTIALINFO](../../../source/tables/adempiere.c_bp_group.md) | `CASE latest."isconfidentialinfo" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRIORITYBASE` | `varchar` |  | accepted_values ['H', 'L', 'S'] | [ADEMPIERE.C_BP_GROUP.PRIORITYBASE](../../../source/tables/adempiere.c_bp_group.md) | `latest."prioritybase"` |
| `M_PRICELIST_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.C_BP_GROUP.M_PRICELIST_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."m_pricelist_id"` |
| `PO_PRICELIST_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.C_BP_GROUP.PO_PRICELIST_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."po_pricelist_id"` |
| `M_DISCOUNTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | [ADEMPIERE.C_BP_GROUP.M_DISCOUNTSCHEMA_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."m_discountschema_id"` |
| `PO_DISCOUNTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | [ADEMPIERE.C_BP_GROUP.PO_DISCOUNTSCHEMA_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."po_discountschema_id"` |
| `CREDITWATCHPERCENT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_BP_GROUP.CREDITWATCHPERCENT](../../../source/tables/adempiere.c_bp_group.md) | `latest."creditwatchpercent"` |
| `PRICEMATCHTOLERANCE` | `decimal(38,10)` |  |  | [ADEMPIERE.C_BP_GROUP.PRICEMATCHTOLERANCE](../../../source/tables/adempiere.c_bp_group.md) | `latest."pricematchtolerance"` |
| `C_DUNNING_ID` | `bigint` |  | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID" | [ADEMPIERE.C_BP_GROUP.C_DUNNING_ID](../../../source/tables/adempiere.c_bp_group.md) | `latest."c_dunning_id"` |
| `C_BP_GROUP_UU` | `varchar` |  |  | [ADEMPIERE.C_BP_GROUP.C_BP_GROUP_UU](../../../source/tables/adempiere.c_bp_group.md) | `latest."c_bp_group_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BP_GROUP_ID` | unique | primary-key | the source's primary key | — |
| `C_BP_GROUP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_CBPGROUP | — |
| `ISCONFIDENTIALINFO` | not_null | not-null | the source column is NOT NULL | — |
| `PRIORITYBASE` | accepted_values ['H', 'L', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_CBPGROUP | — |
| `PO_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELISTPO_CBPGROUP | — |
| `M_DISCOUNTSCHEMA_ID` | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | foreign-key | foreign key MDISCOUNTSCHEMA_CBPGROUP | — |
| `PO_DISCOUNTSCHEMA_ID` | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | foreign-key | foreign key MDISCOUNTSCHEMAPO_CBPGROUP | — |
| `C_DUNNING_ID` | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID" | foreign-key | foreign key CDUNNING_CBPGROUP | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BP_GROUP') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BP_GROUP') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BP_GROUP_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BP_GROUP_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "AD_PRINTCOLOR_ID",
    case "ISCONFIDENTIALINFO" when 'Y' then true when 'N' then false end as "ISCONFIDENTIALINFO",
    "PRIORITYBASE",
    "M_PRICELIST_ID",
    "PO_PRICELIST_ID",
    "M_DISCOUNTSCHEMA_ID",
    "PO_DISCOUNTSCHEMA_ID",
    "CREDITWATCHPERCENT",
    "PRICEMATCHTOLERANCE",
    "C_DUNNING_ID",
    "C_BP_GROUP_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

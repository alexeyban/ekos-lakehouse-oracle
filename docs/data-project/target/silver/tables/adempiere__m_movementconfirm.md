---
title: "ADEMPIERE__M_MOVEMENTCONFIRM"
order: 859
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.3ee1ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_MOVEMENTCONFIRM

The silver table `silver_ADEMPIERE.M_MOVEMENTCONFIRM` holds the source table `ADEMPIERE.M_MOVEMENTCONFIRM` cleaned and typed for use: 19 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_MOVEMENTCONFIRM](../../../source/data-model/m/m_movementconfirm.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_MOVEMENTCONFIRM` |
| Relation | `silver_ADEMPIERE.M_MOVEMENTCONFIRM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_MOVEMENTCONFIRM.sql` |
| Materialized | table |
| Key | M_MOVEMENTCONFIRM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_MOVEMENTCONFIRM_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.M_MOVEMENTCONFIRM_ID](../../../source/data-model/m/m_movementconfirm.md) | `latest."m_movementconfirm_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.AD_CLIENT_ID](../../../source/data-model/m/m_movementconfirm.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.AD_ORG_ID](../../../source/data-model/m/m_movementconfirm.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.ISACTIVE](../../../source/data-model/m/m_movementconfirm.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.CREATED](../../../source/data-model/m/m_movementconfirm.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.CREATEDBY](../../../source/data-model/m/m_movementconfirm.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.UPDATED](../../../source/data-model/m/m_movementconfirm.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.UPDATEDBY](../../../source/data-model/m/m_movementconfirm.md) | `latest."updatedby"` |
| `M_MOVEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID" | [ADEMPIERE.M_MOVEMENTCONFIRM.M_MOVEMENT_ID](../../../source/data-model/m/m_movementconfirm.md) | `latest."m_movement_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_MOVEMENTCONFIRM.DESCRIPTION](../../../source/data-model/m/m_movementconfirm.md) | `latest."description"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.ISAPPROVED](../../../source/data-model/m/m_movementconfirm.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `APPROVALAMT` | `decimal(38,10)` |  | [ADEMPIERE.M_MOVEMENTCONFIRM.APPROVALAMT](../../../source/data-model/m/m_movementconfirm.md) | `latest."approvalamt"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_MOVEMENTCONFIRM.DOCACTION](../../../source/data-model/m/m_movementconfirm.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_MOVEMENTCONFIRM.DOCSTATUS](../../../source/data-model/m/m_movementconfirm.md) | `latest."docstatus"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_MOVEMENTCONFIRM.PROCESSING](../../../source/data-model/m/m_movementconfirm.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.PROCESSED](../../../source/data-model/m/m_movementconfirm.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_INVENTORY_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | [ADEMPIERE.M_MOVEMENTCONFIRM.M_INVENTORY_ID](../../../source/data-model/m/m_movementconfirm.md) | `latest."m_inventory_id"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_MOVEMENTCONFIRM.DOCUMENTNO](../../../source/data-model/m/m_movementconfirm.md) | `latest."documentno"` |
| `M_MOVEMENTCONFIRM_UU` | `varchar` |  | [ADEMPIERE.M_MOVEMENTCONFIRM.M_MOVEMENTCONFIRM_UU](../../../source/data-model/m/m_movementconfirm.md) | `latest."m_movementconfirm_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_MOVEMENTCONFIRM_ID` | unique | primary-key | the source's primary key |
| `M_MOVEMENTCONFIRM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_MOVEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_MOVEMENT_ID` | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID" | foreign-key | foreign key MMOVEMENT_MMOVEMENTCONFIRM |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `M_INVENTORY_ID` | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID" | foreign-key | foreign key MINVENTORY_MMOVCONFIRM |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_MOVEMENTCONFIRM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_MOVEMENTCONFIRM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_MOVEMENTCONFIRM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_MOVEMENTCONFIRM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_MOVEMENT_ID",
    "DESCRIPTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "APPROVALAMT",
    "DOCACTION",
    "DOCSTATUS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "M_INVENTORY_ID",
    "DOCUMENTNO",
    "M_MOVEMENTCONFIRM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

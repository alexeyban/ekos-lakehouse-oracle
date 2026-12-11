---
title: "ADEMPIERE__AD_PRINTFORM"
order: 304
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.fc1f78
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PRINTFORM

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTFORM](../../../source/tables/adempiere.ad_printform.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTFORM` |
| Relation | `silver_ADEMPIERE.AD_PRINTFORM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTFORM.sql` |
| Materialized | table |
| Key | AD_PRINTFORM_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PRINTFORM_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PRINTFORM.AD_PRINTFORM_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."ad_printform_id"` |
| `AD_CLIENT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_PRINTFORM.AD_CLIENT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORM.AD_ORG_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORM.ISACTIVE](../../../source/tables/adempiere.ad_printform.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTFORM.CREATED](../../../source/tables/adempiere.ad_printform.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORM.CREATEDBY](../../../source/tables/adempiere.ad_printform.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTFORM.UPDATED](../../../source/tables/adempiere.ad_printform.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORM.UPDATEDBY](../../../source/tables/adempiere.ad_printform.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PRINTFORM.NAME](../../../source/tables/adempiere.ad_printform.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORM.DESCRIPTION](../../../source/tables/adempiere.ad_printform.md) | `latest."description"` |
| `INVOICE_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORM.INVOICE_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."invoice_printformat_id"` |
| `ORDER_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORM.ORDER_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."order_printformat_id"` |
| `REMITTANCE_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORM.REMITTANCE_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."remittance_printformat_id"` |
| `SHIPMENT_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORM.SHIPMENT_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."shipment_printformat_id"` |
| `INVOICE_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_PRINTFORM.INVOICE_MAILTEXT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."invoice_mailtext_id"` |
| `ORDER_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_PRINTFORM.ORDER_MAILTEXT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."order_mailtext_id"` |
| `REMITTANCE_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_PRINTFORM.REMITTANCE_MAILTEXT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."remittance_mailtext_id"` |
| `SHIPMENT_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_PRINTFORM.SHIPMENT_MAILTEXT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."shipment_mailtext_id"` |
| `PROJECT_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_PRINTFORM.PROJECT_MAILTEXT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."project_mailtext_id"` |
| `PROJECT_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORM.PROJECT_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."project_printformat_id"` |
| `MANUF_ORDER_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_PRINTFORM.MANUF_ORDER_MAILTEXT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."manuf_order_mailtext_id"` |
| `MANUF_ORDER_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORM.MANUF_ORDER_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."manuf_order_printformat_id"` |
| `DISTRIB_ORDER_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_PRINTFORM.DISTRIB_ORDER_MAILTEXT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."distrib_order_mailtext_id"` |
| `DISTRIB_ORDER_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTFORM.DISTRIB_ORDER_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printform.md) | `latest."distrib_order_printformat_id"` |
| `AD_PRINTFORM_UU` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORM.AD_PRINTFORM_UU](../../../source/tables/adempiere.ad_printform.md) | `latest."ad_printform_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PRINTFORM_ID` | unique | primary-key | the source's primary key | — |
| `AD_PRINTFORM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADPRINTFORM | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `INVOICE_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_FORMINVOICE | — |
| `ORDER_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_FORMORDER | — |
| `REMITTANCE_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_FORMREMITTANCE | — |
| `SHIPMENT_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_FORMSHIPMENT | — |
| `INVOICE_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_INVOICEADPRINTFORM | — |
| `ORDER_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_ORDERADPRINTFORM | — |
| `REMITTANCE_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_REMITADPRINTFORM | — |
| `SHIPMENT_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_SHIPADPRINTFORM | — |
| `PROJECT_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_PROJECTADPRINTFORM | — |
| `PROJECT_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_FORMPROJECT | — |
| `MANUF_ORDER_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key MANUFORDERMAILTEXT_ADPRINTFORM | — |
| `MANUF_ORDER_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key MANUFORDERPRINTFORMAT_ADPRINTF | — |
| `DISTRIB_ORDER_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key DISTRIBORDERMAILTEXT_ADPRINTFO | — |
| `DISTRIB_ORDER_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key DISTRIBORDERPRINTFORMAT_ADPRIN | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTFORM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTFORM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PRINTFORM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PRINTFORM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "INVOICE_PRINTFORMAT_ID",
    "ORDER_PRINTFORMAT_ID",
    "REMITTANCE_PRINTFORMAT_ID",
    "SHIPMENT_PRINTFORMAT_ID",
    "INVOICE_MAILTEXT_ID",
    "ORDER_MAILTEXT_ID",
    "REMITTANCE_MAILTEXT_ID",
    "SHIPMENT_MAILTEXT_ID",
    "PROJECT_MAILTEXT_ID",
    "PROJECT_PRINTFORMAT_ID",
    "MANUF_ORDER_MAILTEXT_ID",
    "MANUF_ORDER_PRINTFORMAT_ID",
    "DISTRIB_ORDER_MAILTEXT_ID",
    "DISTRIB_ORDER_PRINTFORMAT_ID",
    "AD_PRINTFORM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

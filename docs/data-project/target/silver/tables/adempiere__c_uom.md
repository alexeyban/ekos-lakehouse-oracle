---
title: "ADEMPIERE__C_UOM"
order: 732
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.e1293d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_UOM

|  |  |
|---|---|
| Source | [ADEMPIERE.C_UOM](../../../source/tables/adempiere.c_uom.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_UOM` |
| Relation | `silver_ADEMPIERE.C_UOM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_UOM.sql` |
| Materialized | table |
| Key | C_UOM_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_UOM_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_UOM.C_UOM_ID](../../../source/tables/adempiere.c_uom.md) | `latest."c_uom_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_UOM.AD_CLIENT_ID](../../../source/tables/adempiere.c_uom.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_UOM.AD_ORG_ID](../../../source/tables/adempiere.c_uom.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_UOM.ISACTIVE](../../../source/tables/adempiere.c_uom.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_UOM.CREATED](../../../source/tables/adempiere.c_uom.md) | `latest."created"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_UOM.UPDATED](../../../source/tables/adempiere.c_uom.md) | `latest."updated"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_UOM.CREATEDBY](../../../source/tables/adempiere.c_uom.md) | `latest."createdby"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_UOM.UPDATEDBY](../../../source/tables/adempiere.c_uom.md) | `latest."updatedby"` |
| `X12DE355` | `varchar` | EDI X12 Data Element 355 (Unit or Basis for Measurement) | not_null | [ADEMPIERE.C_UOM.X12DE355](../../../source/tables/adempiere.c_uom.md) | `latest."x12de355"` |
| `UOMSYMBOL` | `varchar` |  |  | [ADEMPIERE.C_UOM.UOMSYMBOL](../../../source/tables/adempiere.c_uom.md) | `latest."uomsymbol"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_UOM.NAME](../../../source/tables/adempiere.c_uom.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_UOM.DESCRIPTION](../../../source/tables/adempiere.c_uom.md) | `latest."description"` |
| `STDPRECISION` | `bigint` |  | not_null | [ADEMPIERE.C_UOM.STDPRECISION](../../../source/tables/adempiere.c_uom.md) | `latest."stdprecision"` |
| `COSTINGPRECISION` | `bigint` |  | not_null | [ADEMPIERE.C_UOM.COSTINGPRECISION](../../../source/tables/adempiere.c_uom.md) | `latest."costingprecision"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.C_UOM.ISDEFAULT](../../../source/tables/adempiere.c_uom.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UOMTYPE` | `varchar` |  | accepted_values ['AN', 'AR', 'CU', 'DE', 'DS', 'DV', 'EN', 'FO', 'FR', 'KI', 'LE', 'OT', 'PO', 'PR', 'TE', 'TM', 'TO', 'VD', 'VE', 'VL', 'WE'] | [ADEMPIERE.C_UOM.UOMTYPE](../../../source/tables/adempiere.c_uom.md) | `latest."uomtype"` |
| `C_UOM_UU` | `varchar` |  |  | [ADEMPIERE.C_UOM.C_UOM_UU](../../../source/tables/adempiere.c_uom.md) | `latest."c_uom_uu"` |
| `UNCEFACT` | `varchar` |  |  | [ADEMPIERE.C_UOM.UNCEFACT](../../../source/tables/adempiere.c_uom.md) | `latest."uncefact"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_UOM_ID` | unique | primary-key | the source's primary key | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key C_UOMCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_UOMORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `X12DE355` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `STDPRECISION` | not_null | not-null | the source column is NOT NULL | — |
| `COSTINGPRECISION` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `UOMTYPE` | accepted_values ['AN', 'AR', 'CU', 'DE', 'DS', 'DV', 'EN', 'FO', 'FR', 'KI', 'LE', 'OT', 'PO', 'PR', 'TE', 'TM', 'TO', 'VD', 'VE', 'VL', 'WE'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_UOM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_UOM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_UOM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_UOM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "UPDATED",
    "CREATEDBY",
    "UPDATEDBY",
    "X12DE355",
    "UOMSYMBOL",
    "NAME",
    "DESCRIPTION",
    "STDPRECISION",
    "COSTINGPRECISION",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "UOMTYPE",
    "C_UOM_UU",
    "UNCEFACT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```

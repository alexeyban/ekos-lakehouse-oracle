---
title: "ADEMPIERE__C_UOM"
order: 732
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.671572
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_UOM

The silver table `silver_ADEMPIERE.C_UOM` holds the source table `ADEMPIERE.C_UOM` cleaned and typed for use: 18 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_UOM](../../../source/data-model/c/c_uom.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_UOM` |
| Relation | `silver_ADEMPIERE.C_UOM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_UOM.sql` |
| Materialized | table |
| Key | C_UOM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_UOM_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_UOM.C_UOM_ID](../../../source/data-model/c/c_uom.md) | `latest."c_uom_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_UOM.AD_CLIENT_ID](../../../source/data-model/c/c_uom.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_UOM.AD_ORG_ID](../../../source/data-model/c/c_uom.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_UOM.ISACTIVE](../../../source/data-model/c/c_uom.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_UOM.CREATED](../../../source/data-model/c/c_uom.md) | `latest."created"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_UOM.UPDATED](../../../source/data-model/c/c_uom.md) | `latest."updated"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_UOM.CREATEDBY](../../../source/data-model/c/c_uom.md) | `latest."createdby"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_UOM.UPDATEDBY](../../../source/data-model/c/c_uom.md) | `latest."updatedby"` |
| `X12DE355` | `varchar` | not_null | [ADEMPIERE.C_UOM.X12DE355](../../../source/data-model/c/c_uom.md) | `latest."x12de355"` |
| `UOMSYMBOL` | `varchar` |  | [ADEMPIERE.C_UOM.UOMSYMBOL](../../../source/data-model/c/c_uom.md) | `latest."uomsymbol"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_UOM.NAME](../../../source/data-model/c/c_uom.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_UOM.DESCRIPTION](../../../source/data-model/c/c_uom.md) | `latest."description"` |
| `STDPRECISION` | `bigint` | not_null | [ADEMPIERE.C_UOM.STDPRECISION](../../../source/data-model/c/c_uom.md) | `latest."stdprecision"` |
| `COSTINGPRECISION` | `bigint` | not_null | [ADEMPIERE.C_UOM.COSTINGPRECISION](../../../source/data-model/c/c_uom.md) | `latest."costingprecision"` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.C_UOM.ISDEFAULT](../../../source/data-model/c/c_uom.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UOMTYPE` | `varchar` | accepted values `AN` Angle, `AR` Area, `CU` Currency, `DE` Density, `DS` Data Storage, `DV` Data Speed, `EN` Energy, `FO` Force, `FR` Frequency, `KI` Kitchen Measures, `LE` Length, `OT` Other, `PO` Power, `PR` Pressure, `TE` Temperature, `TM` Time, `TO` Torque, `VD` Volume Dry, `VE` Velocity, `VL` Volume Liquid, `WE` Weight | [ADEMPIERE.C_UOM.UOMTYPE](../../../source/data-model/c/c_uom.md) | `latest."uomtype"` |
| `C_UOM_UU` | `varchar` |  | [ADEMPIERE.C_UOM.C_UOM_UU](../../../source/data-model/c/c_uom.md) | `latest."c_uom_uu"` |
| `UNCEFACT` | `varchar` |  | [ADEMPIERE.C_UOM.UNCEFACT](../../../source/data-model/c/c_uom.md) | `latest."uncefact"` |

Description is given for 1 of 18 rows only: `X12DE355` (EDI X12 Data Element 355 (Unit or Basis for Measurement)).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_UOM_ID` | unique | primary-key | the source's primary key |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key C_UOMCLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_UOMORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `X12DE355` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `STDPRECISION` | not_null | not-null | the source column is NOT NULL |
| `COSTINGPRECISION` | not_null | not-null | the source column is NOT NULL |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `UOMTYPE` | accepted values `AN` Angle, `AR` Area, `CU` Currency, `DE` Density, `DS` Data Storage, `DV` Data Speed, `EN` Energy, `FO` Force, `FR` Frequency, `KI` Kitchen Measures, `LE` Length, `OT` Other, `PO` Power, `PR` Pressure, `TE` Temperature, `TM` Time, `TO` Torque, `VD` Volume Dry, `VE` Velocity, `VL` Volume Liquid, `WE` Weight | code-list | the application model's list (code-declared; the dictionary can add values) |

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

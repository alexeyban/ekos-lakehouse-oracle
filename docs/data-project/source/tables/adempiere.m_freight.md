---
title: "ADEMPIERE.M_FREIGHT"
order: 741
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d49f15
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_FREIGHT

<!-- ekos:manual id="source-adempiere.m_freight" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_FREIGHT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_SHIPPER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_SHIPPER.M_SHIPPER_ID](../../source/tables/adempiere.m_shipper.md) |  |  |  |
| 10 | `M_FREIGHTCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_FREIGHTCATEGORY.M_FREIGHTCATEGORY_ID](../../source/tables/adempiere.m_freightcategory.md) |  |  |  |
| 11 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_COUNTRY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |
| 13 | `TO_COUNTRY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |
| 14 | `C_REGION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_REGION.C_REGION_ID](../../source/tables/adempiere.c_region.md) |  |  |  |
| 15 | `TO_REGION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_REGION.C_REGION_ID](../../source/tables/adempiere.c_region.md) |  |  |  |
| 16 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 17 | `FREIGHTAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 18 | `M_FREIGHT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `MAXWEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 20 | `MAXDIMENSION` | `NUMBER` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | TO_COUNTRY_ID → C_COUNTRY_ID | CCOUNTRYTO_MFREIGHT |
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | C_COUNTRY_ID → C_COUNTRY_ID | CCOUNTRY_MFREIGHT |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_MFREIGHT |
| → references | [ADEMPIERE.C_REGION](../../source/tables/adempiere.c_region.md) | TO_REGION_ID → C_REGION_ID | CREGIONTO_MFREIGHT |
| → references | [ADEMPIERE.C_REGION](../../source/tables/adempiere.c_region.md) | C_REGION_ID → C_REGION_ID | CREGION_MFREIGHT |
| → references | [ADEMPIERE.M_FREIGHTCATEGORY](../../source/tables/adempiere.m_freightcategory.md) | M_FREIGHTCATEGORY_ID → M_FREIGHTCATEGORY_ID | MFREIGHTCATEGORY_MFREIGHT |
| → references | [ADEMPIERE.M_SHIPPER](../../source/tables/adempiere.m_shipper.md) | M_SHIPPER_ID → M_SHIPPER_ID | MSHIPPER_MFREIGHT |

```mermaid
erDiagram
  ADEMPIERE_M_FREIGHT {
    NUMBER M_FREIGHT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_SHIPPER_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    DATE VALIDFROM
    NUMBER C_COUNTRY_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER FREIGHTAMT
    VARCHAR2 M_FREIGHT_UU
    NUMBER MAXWEIGHT
    NUMBER MAXDIMENSION
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_REGION {
    NUMBER C_REGION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
  }
  ADEMPIERE_M_FREIGHTCATEGORY {
    NUMBER M_FREIGHTCATEGORY_ID PK
  }
  ADEMPIERE_M_SHIPPER {
    NUMBER M_SHIPPER_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPERCFG_ID FK
  }
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_COUNTRY : "TO_COUNTRY_ID"
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_M_FREIGHT }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_REGION : "TO_REGION_ID"
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_M_FREIGHT }o--|| ADEMPIERE_M_FREIGHTCATEGORY : "M_FREIGHTCATEGORY_ID"
  ADEMPIERE_M_FREIGHT }o--|| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRY }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_FREIGHT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_FREIGHT](../../target/silver/tables/adempiere__m_freight.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_FREIGHT_ID` | `ADEMPIERE__M_FREIGHT.M_FREIGHT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_FREIGHT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_FREIGHT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_FREIGHT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_FREIGHT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_FREIGHT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_FREIGHT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_FREIGHT.UPDATEDBY` |  |  |
| `M_SHIPPER_ID` | `ADEMPIERE__M_FREIGHT.M_SHIPPER_ID` |  |  |
| `M_FREIGHTCATEGORY_ID` | `ADEMPIERE__M_FREIGHT.M_FREIGHTCATEGORY_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__M_FREIGHT.VALIDFROM` |  |  |
| `C_COUNTRY_ID` | `ADEMPIERE__M_FREIGHT.C_COUNTRY_ID` |  |  |
| `TO_COUNTRY_ID` | `ADEMPIERE__M_FREIGHT.TO_COUNTRY_ID` |  |  |
| `C_REGION_ID` | `ADEMPIERE__M_FREIGHT.C_REGION_ID` |  |  |
| `TO_REGION_ID` | `ADEMPIERE__M_FREIGHT.TO_REGION_ID` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__M_FREIGHT.C_CURRENCY_ID` |  |  |
| `FREIGHTAMT` | `ADEMPIERE__M_FREIGHT.FREIGHTAMT` |  |  |
| `M_FREIGHT_UU` | `ADEMPIERE__M_FREIGHT.M_FREIGHT_UU` |  |  |
| `MAXWEIGHT` | `ADEMPIERE__M_FREIGHT.MAXWEIGHT` |  |  |
| `MAXDIMENSION` | `ADEMPIERE__M_FREIGHT.MAXDIMENSION` |  |  |

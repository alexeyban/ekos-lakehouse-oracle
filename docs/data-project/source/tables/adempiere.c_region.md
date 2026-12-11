---
title: "ADEMPIERE.C_REGION"
order: 590
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.deae46
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_REGION

<!-- ekos:manual id="source-adempiere.c_region" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_REGION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_COUNTRY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |
| 12 | `ISDEFAULT` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `C_REGION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | C_COUNTRY_ID → C_COUNTRY_ID | CCOUNTRY_CREGION |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | C_REGIONCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | C_REGIONORG |
| ← referenced by | [ADEMPIERE.C_CITY](../../source/tables/adempiere.c_city.md) | C_REGION_ID → C_REGION_ID | CREGION_CCITY |
| ← referenced by | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_REGION_ID → C_REGION_ID | C_REGION_LOCATION |
| ← referenced by | [ADEMPIERE.C_REGION_TRL](../../source/tables/adempiere.c_region_trl.md) | C_REGION_ID → C_REGION_ID | CREGION_CREGIONTRL |
| ← referenced by | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | TO_REGION_ID → C_REGION_ID | C_REGIONTO_C_TAX |
| ← referenced by | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_REGION_ID → C_REGION_ID | C_REGION_C_TAX |
| ← referenced by | [ADEMPIERE.M_FREIGHT](../../source/tables/adempiere.m_freight.md) | TO_REGION_ID → C_REGION_ID | CREGIONTO_MFREIGHT |
| ← referenced by | [ADEMPIERE.M_FREIGHT](../../source/tables/adempiere.m_freight.md) | C_REGION_ID → C_REGION_ID | CREGION_MFREIGHT |

```mermaid
erDiagram
  ADEMPIERE_C_REGION {
    NUMBER C_REGION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_COUNTRY_ID FK
    CHAR ISDEFAULT
    VARCHAR2 C_REGION_UU
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_C_CITY {
    NUMBER C_CITY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
  }
  ADEMPIERE_C_LOCATION {
    NUMBER C_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER C_CITY_ID FK
    NUMBER C_ADDRESSVALIDATION_ID FK
  }
  ADEMPIERE_C_REGION_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_REGION_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_TAX {
    NUMBER C_TAX_ID PK
    NUMBER PARENT_TAX_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER AD_RULE_ID FK
    NUMBER C_TAXPROVIDER_ID FK
    NUMBER C_COUNTRYGROUPFROM_ID FK
    NUMBER C_COUNTRYGROUPTO_ID FK
  }
  ADEMPIERE_M_FREIGHT {
    NUMBER M_FREIGHT_ID PK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CITY }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_CITY }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_C_CITY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CITY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_CITY : "C_CITY_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_COUNTRY : "TO_COUNTRY_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_REGION : "TO_REGION_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_COUNTRY : "TO_COUNTRY_ID"
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_REGION : "TO_REGION_ID"
  ADEMPIERE_M_FREIGHT }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_REGION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_REGION](../../target/silver/tables/adempiere__c_region.md) · read by [gold__category_region_sales](../../target/gold/marts/category_region_sales.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_REGION_ID` | `ADEMPIERE__C_REGION.C_REGION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_REGION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_REGION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_REGION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_REGION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_REGION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_REGION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_REGION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_REGION.NAME` | `gold__category_region_sales.region` |  |
| `DESCRIPTION` | `ADEMPIERE__C_REGION.DESCRIPTION` |  |  |
| `C_COUNTRY_ID` | `ADEMPIERE__C_REGION.C_COUNTRY_ID` |  |  |
| `ISDEFAULT` | `ADEMPIERE__C_REGION.ISDEFAULT` |  |  |
| `C_REGION_UU` | `ADEMPIERE__C_REGION.C_REGION_UU` |  |  |

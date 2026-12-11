---
title: "ADEMPIERE.C_CITY"
order: 497
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.09fe8f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CITY

<!-- ekos:manual id="source-adempiere.c_city" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CITY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `LOCODE` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 11 | `COORDINATES` | `VARCHAR2(15 CHAR)` | null |  |  |  |  |  |  |
| 12 | `POSTAL` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 13 | `AREACODE` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 14 | `C_COUNTRY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |
| 15 | `C_REGION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_REGION.C_REGION_ID](../../source/tables/adempiere.c_region.md) |  |  |  |
| 16 | `C_CITY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | C_COUNTRY_ID → C_COUNTRY_ID | CCOUNTRY_CCITY |
| → references | [ADEMPIERE.C_REGION](../../source/tables/adempiere.c_region.md) | C_REGION_ID → C_REGION_ID | CREGION_CCITY |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | C_CITYCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | C_CITYORG |
| ← referenced by | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_CITY_ID → C_CITY_ID | CCITY_CLOCATION |

```mermaid
erDiagram
  ADEMPIERE_C_CITY {
    NUMBER C_CITY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 LOCODE
    VARCHAR2 COORDINATES
    VARCHAR2 POSTAL
    VARCHAR2 AREACODE
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    VARCHAR2 C_CITY_UU
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_REGION {
    NUMBER C_REGION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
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
  ADEMPIERE_C_LOCATION {
    NUMBER C_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER C_CITY_ID FK
    NUMBER C_ADDRESSVALIDATION_ID FK
  }
  ADEMPIERE_C_CITY }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_CITY }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_C_CITY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CITY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_CITY : "C_CITY_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CITY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CITY](../../target/silver/tables/adempiere__c_city.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CITY_ID` | `ADEMPIERE__C_CITY.C_CITY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CITY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CITY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CITY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CITY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CITY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CITY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CITY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_CITY.NAME` |  |  |
| `LOCODE` | `ADEMPIERE__C_CITY.LOCODE` |  |  |
| `COORDINATES` | `ADEMPIERE__C_CITY.COORDINATES` |  |  |
| `POSTAL` | `ADEMPIERE__C_CITY.POSTAL` |  |  |
| `AREACODE` | `ADEMPIERE__C_CITY.AREACODE` |  |  |
| `C_COUNTRY_ID` | `ADEMPIERE__C_CITY.C_COUNTRY_ID` |  |  |
| `C_REGION_ID` | `ADEMPIERE__C_CITY.C_REGION_ID` |  |  |
| `C_CITY_UU` | `ADEMPIERE__C_CITY.C_CITY_UU` |  |  |

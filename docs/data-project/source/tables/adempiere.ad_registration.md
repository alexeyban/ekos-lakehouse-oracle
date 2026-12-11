---
title: "ADEMPIERE.AD_REGISTRATION"
order: 232
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8e8467
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REGISTRATION

System Registration (Singeton)

<!-- ekos:manual id="source-adempiere.ad_registration" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REGISTRATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_SYSTEM.AD_CLIENT_ID](../../source/tables/adempiere.ad_system.md) |  |  |  |
| 3 | `AD_SYSTEM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_SYSTEM.AD_SYSTEM_ID](../../source/tables/adempiere.ad_system.md) |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISREGISTERED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `C_LOCATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 14 | `ISINPRODUCTION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `STARTPRODUCTIONDATE` | `DATE` | null |  |  |  |  |  |  |
| 16 | `ISALLOWPUBLISH` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `ISALLOWSTATISTICS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `PLATFORMINFO` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 19 | `INDUSTRYINFO` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 20 | `SALESVOLUME` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 21 | `C_CURRENCY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 22 | `NUMBEREMPLOYEES` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 23 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 24 | `REMOTE_HOST` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 25 | `REMOTE_ADDR` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 26 | `AD_REGISTRATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SYSTEM](../../source/tables/adempiere.ad_system.md) | AD_SYSTEM_ID, AD_CLIENT_ID → AD_SYSTEM_ID, AD_CLIENT_ID | ADSYSTEM_ADREGISTRATION |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_ADREGISTRATION |
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_LOCATION_ID → C_LOCATION_ID | CLOCATION_ADREGISTRATION |

```mermaid
erDiagram
  ADEMPIERE_AD_REGISTRATION {
    NUMBER AD_REGISTRATION_ID PK
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER AD_SYSTEM_ID PK,FK
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISREGISTERED
    NUMBER RECORD_ID
    VARCHAR2 DESCRIPTION
    NUMBER C_LOCATION_ID FK
    CHAR ISINPRODUCTION
    DATE STARTPRODUCTIONDATE
    CHAR ISALLOWPUBLISH
    CHAR ISALLOWSTATISTICS
    VARCHAR2 PLATFORMINFO
    VARCHAR2 INDUSTRYINFO
    NUMBER SALESVOLUME
    NUMBER C_CURRENCY_ID FK
    NUMBER NUMBEREMPLOYEES
    CHAR PROCESSING
    VARCHAR2 REMOTE_HOST
    VARCHAR2 REMOTE_ADDR
    VARCHAR2 AD_REGISTRATION_UU
  }
  ADEMPIERE_AD_SYSTEM {
    NUMBER AD_SYSTEM_ID PK
    NUMBER AD_CLIENT_ID PK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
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
  ADEMPIERE_AD_REGISTRATION }o--|| ADEMPIERE_AD_SYSTEM : "AD_SYSTEM_ID, AD_CLIENT_ID"
  ADEMPIERE_AD_REGISTRATION }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_AD_REGISTRATION }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REGISTRATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REGISTRATION](../../target/silver/tables/adempiere__ad_registration.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REGISTRATION_ID` | `ADEMPIERE__AD_REGISTRATION.AD_REGISTRATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REGISTRATION.AD_CLIENT_ID` |  |  |
| `AD_SYSTEM_ID` | `ADEMPIERE__AD_REGISTRATION.AD_SYSTEM_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REGISTRATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REGISTRATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REGISTRATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REGISTRATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REGISTRATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REGISTRATION.UPDATEDBY` |  |  |
| `ISREGISTERED` | `ADEMPIERE__AD_REGISTRATION.ISREGISTERED` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_REGISTRATION.RECORD_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REGISTRATION.DESCRIPTION` |  |  |
| `C_LOCATION_ID` | `ADEMPIERE__AD_REGISTRATION.C_LOCATION_ID` |  |  |
| `ISINPRODUCTION` | `ADEMPIERE__AD_REGISTRATION.ISINPRODUCTION` |  |  |
| `STARTPRODUCTIONDATE` | `ADEMPIERE__AD_REGISTRATION.STARTPRODUCTIONDATE` |  |  |
| `ISALLOWPUBLISH` | `ADEMPIERE__AD_REGISTRATION.ISALLOWPUBLISH` |  |  |
| `ISALLOWSTATISTICS` | `ADEMPIERE__AD_REGISTRATION.ISALLOWSTATISTICS` |  |  |
| `PLATFORMINFO` | `ADEMPIERE__AD_REGISTRATION.PLATFORMINFO` |  |  |
| `INDUSTRYINFO` | `ADEMPIERE__AD_REGISTRATION.INDUSTRYINFO` |  |  |
| `SALESVOLUME` | `ADEMPIERE__AD_REGISTRATION.SALESVOLUME` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__AD_REGISTRATION.C_CURRENCY_ID` |  |  |
| `NUMBEREMPLOYEES` | `ADEMPIERE__AD_REGISTRATION.NUMBEREMPLOYEES` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_REGISTRATION.PROCESSING` |  |  |
| `REMOTE_HOST` | `ADEMPIERE__AD_REGISTRATION.REMOTE_HOST` |  |  |
| `REMOTE_ADDR` | `ADEMPIERE__AD_REGISTRATION.REMOTE_ADDR` |  |  |
| `AD_REGISTRATION_UU` | `ADEMPIERE__AD_REGISTRATION.AD_REGISTRATION_UU` |  |  |

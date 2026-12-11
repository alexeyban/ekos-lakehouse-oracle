---
title: "ADEMPIERE.C_COUNTRYGROUPCOUNTRY"
order: 507
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.81c220
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_COUNTRYGROUPCOUNTRY

<!-- ekos:manual id="source-adempiere.c_countrygroupcountry" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `C_COUNTRYGROUPCOUNTRY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `C_COUNTRYGROUPCOUNTRY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `C_COUNTRYGROUP_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_COUNTRYGROUP.C_COUNTRYGROUP_ID](../../source/tables/adempiere.c_countrygroup.md) |  |  |  |
| 6 | `C_COUNTRY_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 9 | `DATEFROM` | `DATE` | null | yes |  |  |  |  |  |
| 10 | `DATETO` | `DATE` | null | yes |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CCOUNTRYGROUPCOUNTRY |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCOUNTRYGROUPCOUNTRY |
| → references | [ADEMPIERE.C_COUNTRYGROUP](../../source/tables/adempiere.c_countrygroup.md) | C_COUNTRYGROUP_ID → C_COUNTRYGROUP_ID | CCOUNTRYGROUP_CCOUNTRYGROUPCOU |
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | C_COUNTRY_ID → C_COUNTRY_ID | CCOUNTRY_CCOUNTRYGROUPCOUNTRY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CCOUNTRYGROUPCOUNTRY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CCOUNTRYGROUPCOUNTRY |

```mermaid
erDiagram
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUPCOUNTRY_ID PK
    VARCHAR2 C_COUNTRYGROUPCOUNTRY_UU
    NUMBER C_COUNTRYGROUP_ID FK
    NUMBER C_COUNTRY_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    DATE DATEFROM
    DATE DATETO
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_C_COUNTRYGROUP {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUP_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--o| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUP_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_COUNTRYGROUPCOUNTRY](../../target/silver/tables/adempiere__c_countrygroupcountry.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.AD_ORG_ID` |  |  |
| `C_COUNTRYGROUPCOUNTRY_ID` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.C_COUNTRYGROUPCOUNTRY_ID` |  |  |
| `C_COUNTRYGROUPCOUNTRY_UU` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.C_COUNTRYGROUPCOUNTRY_UU` |  |  |
| `C_COUNTRYGROUP_ID` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.C_COUNTRYGROUP_ID` |  |  |
| `C_COUNTRY_ID` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.C_COUNTRY_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.CREATEDBY` |  |  |
| `DATEFROM` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.DATEFROM` |  |  |
| `DATETO` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.DATETO` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_COUNTRYGROUPCOUNTRY.UPDATEDBY` |  |  |

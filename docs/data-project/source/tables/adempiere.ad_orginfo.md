---
title: "ADEMPIERE.AD_ORGINFO"
order: 184
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e75c3d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ORGINFO

<!-- ekos:manual id="source-adempiere.ad_orginfo" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `C_LOCATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 9 | `DUNS` | `VARCHAR2(11 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `TAXID` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `PA_GOAL_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 12 | `SUPERVISOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `PARENT_ORG_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 14 | `AD_ORGTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORGTYPE.AD_ORGTYPE_ID](../../source/tables/adempiere.ad_orgtype.md) |  |  |  |
| 15 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 16 | `TRANSFERBANK_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BANK.C_BANK_ID](../../source/tables/adempiere.c_bank.md) |  |  |  |
| 17 | `TRANSFERCASHBOOK_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CASHBOOK.C_CASHBOOK_ID](../../source/tables/adempiere.c_cashbook.md) |  |  |  |
| 18 | `RECEIPTFOOTERMSG` | `VARCHAR2(1023 CHAR)` | null |  |  |  |  |  |  |
| 19 | `DROPSHIP_WAREHOUSE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 20 | `C_CALENDAR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CALENDAR.C_CALENDAR_ID](../../source/tables/adempiere.c_calendar.md) |  |  |  |
| 21 | `LOGO_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_IMAGE.AD_IMAGE_ID](../../source/tables/adempiere.ad_image.md) |  |  |  |
| 22 | `PHONE` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  | phone |  |
| 23 | `PHONE2` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  | phone |  |
| 24 | `FAX` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  |  |  |
| 25 | `EMAIL` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | email |  |
| 26 | `AD_ORGINFO_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 27 | `TIMEZONE` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | PARENT_ORG_ID → AD_ORG_ID | ADORGPARENT_ADORGINFO |
| → references | [ADEMPIERE.AD_ORGTYPE](../../source/tables/adempiere.ad_orgtype.md) | AD_ORGTYPE_ID → AD_ORGTYPE_ID | ADORGTYPE_ADORGINFO |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADORGINFO |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADORGINFO |
| → references | [ADEMPIERE.C_BANK](../../source/tables/adempiere.c_bank.md) | TRANSFERBANK_ID → C_BANK_ID | CBANK_ADORGINFO |
| → references | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_ADORGINFO |
| → references | [ADEMPIERE.C_CASHBOOK](../../source/tables/adempiere.c_cashbook.md) | TRANSFERCASHBOOK_ID → C_CASHBOOK_ID | CCASHBOOK_ADORGINFO |
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_LOCATION_ID → C_LOCATION_ID | C_LOCATION_AD_ORGINFO |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | DROPSHIP_WAREHOUSE_ID → M_WAREHOUSE_ID | DROPSHIPWAREHOUSE_ADORGINFO |
| → references | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | LOGO_ID → AD_IMAGE_ID | LOGO_ADORGINFO |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_ADORGINFO |

```mermaid
erDiagram
  ADEMPIERE_AD_ORGINFO {
    NUMBER AD_ORG_ID PK,FK
    NUMBER AD_CLIENT_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_LOCATION_ID FK
    VARCHAR2 DUNS
    VARCHAR2 TAXID
    NUMBER PA_GOAL_ID
    NUMBER SUPERVISOR_ID FK
    NUMBER PARENT_ORG_ID FK
    NUMBER AD_ORGTYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER TRANSFERBANK_ID FK
    NUMBER TRANSFERCASHBOOK_ID FK
    VARCHAR2 RECEIPTFOOTERMSG
    NUMBER DROPSHIP_WAREHOUSE_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER LOGO_ID FK
    VARCHAR2 PHONE
    VARCHAR2 PHONE2
    VARCHAR2 FAX
    VARCHAR2 EMAIL
    VARCHAR2 AD_ORGINFO_UU
    VARCHAR2 TIMEZONE
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_ORGTYPE {
    NUMBER AD_ORGTYPE_ID PK
    NUMBER AD_PRINTCOLOR_ID FK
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
  ADEMPIERE_C_BANK {
    NUMBER C_BANK_ID PK
    NUMBER C_LOCATION_ID FK
  }
  ADEMPIERE_C_CALENDAR {
    NUMBER C_CALENDAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_CASHBOOK {
    NUMBER C_CASHBOOK_ID PK
    NUMBER C_CURRENCY_ID FK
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
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_ORG : "PARENT_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_ORGTYPE : "AD_ORGTYPE_ID"
  ADEMPIERE_AD_ORGINFO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_BANK : "TRANSFERBANK_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_CASHBOOK : "TRANSFERCASHBOOK_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_M_WAREHOUSE : "DROPSHIP_WAREHOUSE_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGO_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "BP_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BANK }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_WAREHOUSE }o--|| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_WAREHOUSE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ORGINFO` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 10 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_ORGINFO](../../target/silver/tables/adempiere__ad_orginfo.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ORG_ID` | `ADEMPIERE__AD_ORGINFO.AD_ORG_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ORGINFO.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ORGINFO.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ORGINFO.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ORGINFO.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ORGINFO.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ORGINFO.UPDATEDBY` |  |  |
| `C_LOCATION_ID` | `ADEMPIERE__AD_ORGINFO.C_LOCATION_ID` |  |  |
| `DUNS` | `ADEMPIERE__AD_ORGINFO.DUNS` |  |  |
| `TAXID` | `ADEMPIERE__AD_ORGINFO.TAXID` |  |  |
| `PA_GOAL_ID` | `ADEMPIERE__AD_ORGINFO.PA_GOAL_ID` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__AD_ORGINFO.SUPERVISOR_ID` |  |  |
| `PARENT_ORG_ID` | `ADEMPIERE__AD_ORGINFO.PARENT_ORG_ID` |  |  |
| `AD_ORGTYPE_ID` | `ADEMPIERE__AD_ORGINFO.AD_ORGTYPE_ID` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__AD_ORGINFO.M_WAREHOUSE_ID` |  |  |
| `TRANSFERBANK_ID` | `ADEMPIERE__AD_ORGINFO.TRANSFERBANK_ID` |  |  |
| `TRANSFERCASHBOOK_ID` | `ADEMPIERE__AD_ORGINFO.TRANSFERCASHBOOK_ID` |  |  |
| `RECEIPTFOOTERMSG` | `ADEMPIERE__AD_ORGINFO.RECEIPTFOOTERMSG` |  |  |
| `DROPSHIP_WAREHOUSE_ID` | `ADEMPIERE__AD_ORGINFO.DROPSHIP_WAREHOUSE_ID` |  |  |
| `C_CALENDAR_ID` | `ADEMPIERE__AD_ORGINFO.C_CALENDAR_ID` |  |  |
| `LOGO_ID` | `ADEMPIERE__AD_ORGINFO.LOGO_ID` |  |  |
| `PHONE` | `ADEMPIERE__AD_ORGINFO.PHONE` |  |  |
| `PHONE2` | `ADEMPIERE__AD_ORGINFO.PHONE2` |  |  |
| `FAX` | `ADEMPIERE__AD_ORGINFO.FAX` |  |  |
| `EMAIL` | `ADEMPIERE__AD_ORGINFO.EMAIL` |  |  |
| `AD_ORGINFO_UU` | `ADEMPIERE__AD_ORGINFO.AD_ORGINFO_UU` |  |  |
| `TIMEZONE` | `ADEMPIERE__AD_ORGINFO.TIMEZONE` |  |  |

---
title: "ADEMPIERE.C_CASH"
order: 485
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c7ab8c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CASH

<!-- ekos:manual id="source-adempiere.c_cash" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CASH_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_CASHBOOK_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CASHBOOK.C_CASHBOOK_ID](../../source/tables/adempiere.c_cashbook.md) |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `STATEMENTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `DATEACCT` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `BEGINNINGBALANCE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ENDINGBALANCE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `STATEMENTDIFFERENCE` | `NUMBER` | null | yes |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `POSTED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `AD_ORGTRX_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 21 | `C_PROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PROJECT.C_PROJECT_ID](../../source/tables/adempiere.c_project.md) |  |  |  |
| 22 | `C_CAMPAIGN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CAMPAIGN.C_CAMPAIGN_ID](../../source/tables/adempiere.c_campaign.md) |  |  |  |
| 23 | `C_ACTIVITY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ACTIVITY.C_ACTIVITY_ID](../../source/tables/adempiere.c_activity.md) |  |  |  |
| 24 | `USER1_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 25 | `USER2_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 26 | `ISAPPROVED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 27 | `DOCSTATUS` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 28 | `DOCACTION` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 29 | `PROCESSEDON` | `NUMBER` | null | yes |  |  |  |  |  |
| 30 | `C_CASH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CCASH |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCASH |
| → references | [ADEMPIERE.C_ACTIVITY](../../source/tables/adempiere.c_activity.md) | C_ACTIVITY_ID → C_ACTIVITY_ID | CACTIVITY_CCASH |
| → references | [ADEMPIERE.C_CAMPAIGN](../../source/tables/adempiere.c_campaign.md) | C_CAMPAIGN_ID → C_CAMPAIGN_ID | CCAMPAIGN_CCASH |
| → references | [ADEMPIERE.C_CASHBOOK](../../source/tables/adempiere.c_cashbook.md) | C_CASHBOOK_ID → C_CASHBOOK_ID | CCASHBOOK_CCASH |
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | USER1_ID → C_ELEMENTVALUE_ID | CELEMENTVALUEUSER1_CCASH |
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | USER2_ID → C_ELEMENTVALUE_ID | CELEMENTVALUEUSER2_CCASH |
| → references | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_PROJECT_ID → C_PROJECT_ID | CPROJECT_CCASH |
| ← referenced by | [ADEMPIERE.C_CASHLINE](../../source/tables/adempiere.c_cashline.md) | C_CASH_ID → C_CASH_ID | CCASH_CCASHLINE |

```mermaid
erDiagram
  ADEMPIERE_C_CASH {
    NUMBER C_CASH_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_CASHBOOK_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    DATE STATEMENTDATE
    DATE DATEACCT
    NUMBER BEGINNINGBALANCE
    NUMBER ENDINGBALANCE
    NUMBER STATEMENTDIFFERENCE
    CHAR PROCESSING
    CHAR PROCESSED
    CHAR POSTED
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    CHAR ISAPPROVED
    CHAR DOCSTATUS
    CHAR DOCACTION
    NUMBER PROCESSEDON
    VARCHAR2 C_CASH_UU
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_C_ACTIVITY {
    NUMBER C_ACTIVITY_ID PK
  }
  ADEMPIERE_C_CAMPAIGN {
    NUMBER C_CAMPAIGN_ID PK
    NUMBER C_CHANNEL_ID FK
  }
  ADEMPIERE_C_CASHBOOK {
    NUMBER C_CASHBOOK_ID PK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_C_CASHLINE {
    NUMBER C_CASHLINE_ID PK
    NUMBER C_CASH_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENT_ID FK
  }
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_CASH }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_ACTIVITY : "C_ACTIVITY_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_CASH }o--|| ADEMPIERE_C_CASHBOOK : "C_CASHBOOK_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_ACTIVITY : "C_ACTIVITY_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_CASHLINE }o--|| ADEMPIERE_C_CASH : "C_CASH_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CASH` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 3 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_CASH](../../target/silver/tables/adempiere__c_cash.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CASH_ID` | `ADEMPIERE__C_CASH.C_CASH_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CASH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CASH.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CASH.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CASH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CASH.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CASH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CASH.UPDATEDBY` |  |  |
| `C_CASHBOOK_ID` | `ADEMPIERE__C_CASH.C_CASHBOOK_ID` |  |  |
| `NAME` | `ADEMPIERE__C_CASH.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_CASH.DESCRIPTION` |  |  |
| `STATEMENTDATE` | `ADEMPIERE__C_CASH.STATEMENTDATE` |  |  |
| `DATEACCT` | `ADEMPIERE__C_CASH.DATEACCT` |  |  |
| `BEGINNINGBALANCE` | `ADEMPIERE__C_CASH.BEGINNINGBALANCE` |  |  |
| `ENDINGBALANCE` | `ADEMPIERE__C_CASH.ENDINGBALANCE` |  |  |
| `STATEMENTDIFFERENCE` | `ADEMPIERE__C_CASH.STATEMENTDIFFERENCE` |  |  |
| `PROCESSING` | `ADEMPIERE__C_CASH.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__C_CASH.PROCESSED` |  |  |
| `POSTED` | `ADEMPIERE__C_CASH.POSTED` |  |  |
| `AD_ORGTRX_ID` | `ADEMPIERE__C_CASH.AD_ORGTRX_ID` |  |  |
| `C_PROJECT_ID` | `ADEMPIERE__C_CASH.C_PROJECT_ID` |  |  |
| `C_CAMPAIGN_ID` | `ADEMPIERE__C_CASH.C_CAMPAIGN_ID` |  |  |
| `C_ACTIVITY_ID` | `ADEMPIERE__C_CASH.C_ACTIVITY_ID` |  |  |
| `USER1_ID` | `ADEMPIERE__C_CASH.USER1_ID` |  |  |
| `USER2_ID` | `ADEMPIERE__C_CASH.USER2_ID` |  |  |
| `ISAPPROVED` | `ADEMPIERE__C_CASH.ISAPPROVED` |  |  |
| `DOCSTATUS` | `ADEMPIERE__C_CASH.DOCSTATUS` |  |  |
| `DOCACTION` | `ADEMPIERE__C_CASH.DOCACTION` |  |  |
| `PROCESSEDON` | `ADEMPIERE__C_CASH.PROCESSEDON` |  |  |
| `C_CASH_UU` | `ADEMPIERE__C_CASH.C_CASH_UU` |  |  |

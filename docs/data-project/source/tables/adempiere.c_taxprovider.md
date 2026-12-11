---
title: "ADEMPIERE.C_TAXPROVIDER"
order: 627
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f8a529
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXPROVIDER

<!-- ekos:manual id="source-adempiere.c_taxprovider" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `ACCOUNT` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `C_TAXPROVIDER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `C_TAXPROVIDER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `C_TAXPROVIDERCFG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_TAXPROVIDERCFG.C_TAXPROVIDERCFG_ID](../../source/tables/adempiere.c_taxprovidercfg.md) |  |  |  |
| 7 | `COMPANYCODE` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `LICENSE` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 15 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `VALIDATECONNECTION` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CTAXPROVIDER |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CTAXPROVIDER |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CTAXPROVIDER |
| → references | [ADEMPIERE.C_TAXPROVIDERCFG](../../source/tables/adempiere.c_taxprovidercfg.md) | C_TAXPROVIDERCFG_ID → C_TAXPROVIDERCFG_ID | CTAXPROVIDERCFG_CTAXPROVIDER |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CTAXPROVIDER |
| ← referenced by | [ADEMPIERE.C_INVOICETAX](../../source/tables/adempiere.c_invoicetax.md) | C_TAXPROVIDER_ID → C_TAXPROVIDER_ID | CTAXPROVIDER_CINVOICETAX |
| ← referenced by | [ADEMPIERE.C_ORDERTAX](../../source/tables/adempiere.c_ordertax.md) | C_TAXPROVIDER_ID → C_TAXPROVIDER_ID | CTAXPROVIDER_CORDERTAX |
| ← referenced by | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_TAXPROVIDER_ID → C_TAXPROVIDER_ID | CTAXPROVIDER_CTAX |
| ← referenced by | [ADEMPIERE.M_RMATAX](../../source/tables/adempiere.m_rmatax.md) | C_TAXPROVIDER_ID → C_TAXPROVIDER_ID | CTAXPROVIDER_MRMATAX |

```mermaid
erDiagram
  ADEMPIERE_C_TAXPROVIDER {
    VARCHAR2 ACCOUNT
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_TAXPROVIDER_ID PK
    VARCHAR2 C_TAXPROVIDER_UU
    NUMBER C_TAXPROVIDERCFG_ID FK
    VARCHAR2 COMPANYCODE
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    VARCHAR2 LICENSE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY FK
    NUMBER SEQNO
    CHAR VALIDATECONNECTION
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
  ADEMPIERE_C_TAXPROVIDERCFG {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_TAXPROVIDERCFG_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_INVOICETAX {
    NUMBER C_TAX_ID PK,FK
    NUMBER C_INVOICE_ID PK,FK
    NUMBER C_TAXPROVIDER_ID FK
  }
  ADEMPIERE_C_ORDERTAX {
    NUMBER C_ORDER_ID PK,FK
    NUMBER C_TAX_ID PK,FK
    NUMBER C_TAXPROVIDER_ID FK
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
  ADEMPIERE_M_RMATAX {
    NUMBER C_TAX_ID PK,FK
    NUMBER M_RMA_ID PK,FK
    NUMBER C_TAXPROVIDER_ID FK
  }
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_C_TAXPROVIDERCFG : "C_TAXPROVIDERCFG_ID"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_INVOICETAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_C_INVOICETAX }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_C_ORDERTAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_C_ORDERTAX }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
  ADEMPIERE_M_RMATAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_M_RMATAX }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXPROVIDER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXPROVIDER](../../target/silver/tables/adempiere__c_taxprovider.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `ACCOUNT` | `ADEMPIERE__C_TAXPROVIDER.ACCOUNT` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXPROVIDER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXPROVIDER.AD_ORG_ID` |  |  |
| `C_TAXPROVIDER_ID` | `ADEMPIERE__C_TAXPROVIDER.C_TAXPROVIDER_ID` |  |  |
| `C_TAXPROVIDER_UU` | `ADEMPIERE__C_TAXPROVIDER.C_TAXPROVIDER_UU` |  |  |
| `C_TAXPROVIDERCFG_ID` | `ADEMPIERE__C_TAXPROVIDER.C_TAXPROVIDERCFG_ID` |  |  |
| `COMPANYCODE` | `ADEMPIERE__C_TAXPROVIDER.COMPANYCODE` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXPROVIDER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXPROVIDER.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXPROVIDER.ISACTIVE` |  |  |
| `LICENSE` | `ADEMPIERE__C_TAXPROVIDER.LICENSE` |  |  |
| `NAME` | `ADEMPIERE__C_TAXPROVIDER.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXPROVIDER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXPROVIDER.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__C_TAXPROVIDER.SEQNO` |  |  |
| `VALIDATECONNECTION` | `ADEMPIERE__C_TAXPROVIDER.VALIDATECONNECTION` |  |  |

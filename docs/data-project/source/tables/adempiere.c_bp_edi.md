---
title: "ADEMPIERE.C_BP_EDI"
order: 474
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.67f48f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BP_EDI

<!-- ekos:manual id="source-adempiere.c_bp_edi" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BP_EDI_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 12 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 13 | `EDITYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `ISAUDITED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `CUSTOMERNO` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `AD_SEQUENCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_SEQUENCE.AD_SEQUENCE_ID](../../source/tables/adempiere.ad_sequence.md) |  |  |  |
| 17 | `EMAIL_TO` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 18 | `EMAIL_FROM` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 19 | `EMAIL_FROM_UID` | `VARCHAR2(20 CHAR)` | null |  |  |  |  | email |  |
| 20 | `EMAIL_FROM_PWD` | `VARCHAR2(20 CHAR)` | null |  |  |  |  | email |  |
| 21 | `EMAIL_ERROR_TO` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  | email |  |
| 22 | `ISINFOSENT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `EMAIL_INFO_TO` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  | email |  |
| 24 | `SENDINQUIRY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 25 | `RECEIVEINQUIRYREPLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 26 | `SENDORDER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 27 | `RECEIVEORDERREPLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 28 | `C_BP_EDI_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SEQUENCE](../../source/tables/adempiere.ad_sequence.md) | AD_SEQUENCE_ID → AD_SEQUENCE_ID | ADSEQUENCE_CBPEDI |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | C_BPARTNER_CBPEDI |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_CBPEDI |
| ← referenced by | [ADEMPIERE.M_EDI](../../source/tables/adempiere.m_edi.md) | C_BP_EDI_ID → C_BP_EDI_ID | CBPEDI_MEDI |

```mermaid
erDiagram
  ADEMPIERE_C_BP_EDI {
    NUMBER C_BP_EDI_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_BPARTNER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    CHAR EDITYPE
    CHAR ISAUDITED
    VARCHAR2 CUSTOMERNO
    NUMBER AD_SEQUENCE_ID FK
    VARCHAR2 EMAIL_TO
    VARCHAR2 EMAIL_FROM
    VARCHAR2 EMAIL_FROM_UID
    VARCHAR2 EMAIL_FROM_PWD
    VARCHAR2 EMAIL_ERROR_TO
    CHAR ISINFOSENT
    VARCHAR2 EMAIL_INFO_TO
    CHAR SENDINQUIRY
    CHAR RECEIVEINQUIRYREPLY
    CHAR SENDORDER
    CHAR RECEIVEORDERREPLY
    VARCHAR2 C_BP_EDI_UU
  }
  ADEMPIERE_AD_SEQUENCE {
    NUMBER AD_SEQUENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_M_EDI {
    NUMBER M_EDI_ID PK
    NUMBER C_BP_EDI_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_BP_EDI }o--|| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
  ADEMPIERE_C_BP_EDI }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_EDI }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_EDI }o--|| ADEMPIERE_C_BP_EDI : "C_BP_EDI_ID"
  ADEMPIERE_M_EDI }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BP_EDI` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_BP_EDI](../../target/silver/tables/adempiere__c_bp_edi.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BP_EDI_ID` | `ADEMPIERE__C_BP_EDI.C_BP_EDI_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BP_EDI.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BP_EDI.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BP_EDI.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BP_EDI.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BP_EDI.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BP_EDI.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BP_EDI.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_BP_EDI.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BP_EDI.DESCRIPTION` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__C_BP_EDI.C_BPARTNER_ID` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__C_BP_EDI.M_WAREHOUSE_ID` |  |  |
| `EDITYPE` | `ADEMPIERE__C_BP_EDI.EDITYPE` |  |  |
| `ISAUDITED` | `ADEMPIERE__C_BP_EDI.ISAUDITED` |  |  |
| `CUSTOMERNO` | `ADEMPIERE__C_BP_EDI.CUSTOMERNO` |  |  |
| `AD_SEQUENCE_ID` | `ADEMPIERE__C_BP_EDI.AD_SEQUENCE_ID` |  |  |
| `EMAIL_TO` | `ADEMPIERE__C_BP_EDI.EMAIL_TO` |  |  |
| `EMAIL_FROM` | `ADEMPIERE__C_BP_EDI.EMAIL_FROM` |  |  |
| `EMAIL_FROM_UID` | `ADEMPIERE__C_BP_EDI.EMAIL_FROM_UID` |  |  |
| `EMAIL_FROM_PWD` | `ADEMPIERE__C_BP_EDI.EMAIL_FROM_PWD` |  |  |
| `EMAIL_ERROR_TO` | `ADEMPIERE__C_BP_EDI.EMAIL_ERROR_TO` |  |  |
| `ISINFOSENT` | `ADEMPIERE__C_BP_EDI.ISINFOSENT` |  |  |
| `EMAIL_INFO_TO` | `ADEMPIERE__C_BP_EDI.EMAIL_INFO_TO` |  |  |
| `SENDINQUIRY` | `ADEMPIERE__C_BP_EDI.SENDINQUIRY` |  |  |
| `RECEIVEINQUIRYREPLY` | `ADEMPIERE__C_BP_EDI.RECEIVEINQUIRYREPLY` |  |  |
| `SENDORDER` | `ADEMPIERE__C_BP_EDI.SENDORDER` |  |  |
| `RECEIVEORDERREPLY` | `ADEMPIERE__C_BP_EDI.RECEIVEORDERREPLY` |  |  |
| `C_BP_EDI_UU` | `ADEMPIERE__C_BP_EDI.C_BP_EDI_UU` |  |  |

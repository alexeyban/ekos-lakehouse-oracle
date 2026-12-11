---
title: "ADEMPIERE.M_EDI"
order: 737
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.81fbcf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_EDI

<!-- ekos:manual id="source-adempiere.m_edi" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_EDI_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_BP_EDI_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BP_EDI.C_BP_EDI_ID](../../source/tables/adempiere.c_bp_edi.md) |  |  |  |
| 10 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `TRXTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `EDISTATUS` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 15 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 16 | `REQUEST_QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 17 | `REQUEST_SHIPDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 18 | `REQUEST_PRICE` | `NUMBER` | null | yes |  |  |  |  |  |
| 19 | `TRXSENT` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 20 | `TRXRECEIVED` | `DATE` | null |  |  |  |  |  |  |
| 21 | `REPLY_RECEIVED` | `DATE` | null |  |  |  |  |  |  |
| 22 | `REPLY_QTYCONFIRMED` | `NUMBER` | null | yes |  |  |  |  |  |
| 23 | `REPLY_QTYAVAILABLE` | `NUMBER` | null | yes |  |  |  |  |  |
| 24 | `REPLY_SHIPDATE` | `DATE` | null |  |  |  |  |  |  |
| 25 | `REPLY_PRICE` | `NUMBER` | null | yes |  |  |  |  |  |
| 26 | `REPLY_REMARKS` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 27 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BP_EDI](../../source/tables/adempiere.c_bp_edi.md) | C_BP_EDI_ID → C_BP_EDI_ID | CBPEDI_MEDI |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MEDI |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_MEDI |
| ← referenced by | [ADEMPIERE.M_EDI_INFO](../../source/tables/adempiere.m_edi_info.md) | M_EDI_ID → M_EDI_ID | MEDI_EDIINFO |

```mermaid
erDiagram
  ADEMPIERE_M_EDI {
    NUMBER M_EDI_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_BP_EDI_ID FK
    VARCHAR2 DOCUMENTNO
    NUMBER LINE
    CHAR TRXTYPE
    CHAR EDISTATUS
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER REQUEST_QTY
    DATE REQUEST_SHIPDATE
    NUMBER REQUEST_PRICE
    DATE TRXSENT
    DATE TRXRECEIVED
    DATE REPLY_RECEIVED
    NUMBER REPLY_QTYCONFIRMED
    NUMBER REPLY_QTYAVAILABLE
    DATE REPLY_SHIPDATE
    NUMBER REPLY_PRICE
    VARCHAR2 REPLY_REMARKS
    CHAR PROCESSED
  }
  ADEMPIERE_C_BP_EDI {
    NUMBER C_BP_EDI_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER AD_SEQUENCE_ID FK
  }
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER S_EXPENSETYPE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    NUMBER M_PARTTYPE_ID FK
  }
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_M_EDI_INFO {
    NUMBER M_EDI_INFO_ID PK
    NUMBER M_EDI_ID FK
  }
  ADEMPIERE_M_EDI }o--|| ADEMPIERE_C_BP_EDI : "C_BP_EDI_ID"
  ADEMPIERE_M_EDI }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_EDI }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_C_BP_EDI }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_EDI_INFO }o--|| ADEMPIERE_M_EDI : "M_EDI_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_EDI` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_EDI](../../target/silver/tables/adempiere__m_edi.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_EDI_ID` | `ADEMPIERE__M_EDI.M_EDI_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_EDI.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_EDI.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_EDI.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_EDI.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_EDI.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_EDI.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_EDI.UPDATEDBY` |  |  |
| `C_BP_EDI_ID` | `ADEMPIERE__M_EDI.C_BP_EDI_ID` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__M_EDI.DOCUMENTNO` |  |  |
| `LINE` | `ADEMPIERE__M_EDI.LINE` |  |  |
| `TRXTYPE` | `ADEMPIERE__M_EDI.TRXTYPE` |  |  |
| `EDISTATUS` | `ADEMPIERE__M_EDI.EDISTATUS` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__M_EDI.M_WAREHOUSE_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_EDI.M_PRODUCT_ID` |  |  |
| `REQUEST_QTY` | `ADEMPIERE__M_EDI.REQUEST_QTY` |  |  |
| `REQUEST_SHIPDATE` | `ADEMPIERE__M_EDI.REQUEST_SHIPDATE` |  |  |
| `REQUEST_PRICE` | `ADEMPIERE__M_EDI.REQUEST_PRICE` |  |  |
| `TRXSENT` | `ADEMPIERE__M_EDI.TRXSENT` |  |  |
| `TRXRECEIVED` | `ADEMPIERE__M_EDI.TRXRECEIVED` |  |  |
| `REPLY_RECEIVED` | `ADEMPIERE__M_EDI.REPLY_RECEIVED` |  |  |
| `REPLY_QTYCONFIRMED` | `ADEMPIERE__M_EDI.REPLY_QTYCONFIRMED` |  |  |
| `REPLY_QTYAVAILABLE` | `ADEMPIERE__M_EDI.REPLY_QTYAVAILABLE` |  |  |
| `REPLY_SHIPDATE` | `ADEMPIERE__M_EDI.REPLY_SHIPDATE` |  |  |
| `REPLY_PRICE` | `ADEMPIERE__M_EDI.REPLY_PRICE` |  |  |
| `REPLY_REMARKS` | `ADEMPIERE__M_EDI.REPLY_REMARKS` |  |  |
| `PROCESSED` | `ADEMPIERE__M_EDI.PROCESSED` |  |  |

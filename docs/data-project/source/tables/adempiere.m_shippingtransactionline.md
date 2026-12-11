---
title: "ADEMPIERE.M_SHIPPINGTRANSACTIONLINE"
order: 820
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.164783
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SHIPPINGTRANSACTIONLINE

<!-- ekos:manual id="source-adempiere.m_shippingtransactionline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_UOM_LENGTH_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 4 | `C_UOM_WEIGHT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `HEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `LENGTH` | `NUMBER` | null | yes |  |  |  |  |  |
| 11 | `M_SHIPPINGTRANSACTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_SHIPPINGTRANSACTION.M_SHIPPINGTRANSACTION_ID](../../source/tables/adempiere.m_shippingtransaction.md) |  |  |  |
| 12 | `M_SHIPPINGTRANSACTIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 13 | `M_SHIPPINGTRANSACTIONLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `MASTERTRACKINGNO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `PRICE` | `NUMBER` | null | yes |  |  |  |  |  |
| 16 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 18 | `TRACKINGNO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 20 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 21 | `WEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 22 | `WIDTH` | `NUMBER` | null | yes |  |  |  |  |  |
| 23 | `M_PACKAGEMPS_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PACKAGEMPS.M_PACKAGEMPS_ID](../../source/tables/adempiere.m_packagemps.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_LENGTH_ID → C_UOM_ID | CUOMLENGTH_MSHIPPINGTRANSACTLN |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_WEIGHT_ID → C_UOM_ID | CUOMWEIGHT_MSHIPPINGTRANSACTLN |
| → references | [ADEMPIERE.M_PACKAGEMPS](../../source/tables/adempiere.m_packagemps.md) | M_PACKAGEMPS_ID → M_PACKAGEMPS_ID | MPACKAGEMPS_MSHIPPINGTRANSACTI |
| → references | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md) | M_SHIPPINGTRANSACTION_ID → M_SHIPPINGTRANSACTION_ID | MSHIPPINGTRANSACTION_MSHIPPING |

```mermaid
erDiagram
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HEIGHT
    CHAR ISACTIVE
    NUMBER LENGTH
    NUMBER M_SHIPPINGTRANSACTION_ID FK
    NUMBER M_SHIPPINGTRANSACTIONLINE_ID PK
    VARCHAR2 M_SHIPPINGTRANSACTIONLINE_UU
    VARCHAR2 MASTERTRACKINGNO
    NUMBER PRICE
    CHAR PROCESSED
    NUMBER SEQNO
    VARCHAR2 TRACKINGNO
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WEIGHT
    NUMBER WIDTH
    NUMBER M_PACKAGEMPS_ID FK
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_PACKAGEMPS {
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_PACKAGEMPS_ID PK
  }
  ADEMPIERE_M_SHIPPINGTRANSACTION {
    NUMBER C_BP_SHIPPINGACCT_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_SHIPPERLABELS_ID FK
    NUMBER M_SHIPPERPACKAGING_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPINGTRANSACTION_ID PK
    NUMBER RETURNBPARTNER_ID FK
    NUMBER RETURNLOCATION_ID FK
    NUMBER RETURNUSER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER HOLDADDRESS_ID FK
  }
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_LENGTH_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_WEIGHT_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE }o--o| ADEMPIERE_M_PACKAGEMPS : "M_PACKAGEMPS_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE }o--|| ADEMPIERE_M_SHIPPINGTRANSACTION : "M_SHIPPINGTRANSACTION_ID"
  ADEMPIERE_M_PACKAGEMPS }o--o| ADEMPIERE_C_UOM : "C_UOM_LENGTH_ID"
  ADEMPIERE_M_PACKAGEMPS }o--o| ADEMPIERE_C_UOM : "C_UOM_WEIGHT_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_UOM : "C_UOM_LENGTH_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_UOM : "C_UOM_WEIGHT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SHIPPINGTRANSACTIONLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SHIPPINGTRANSACTIONLINE](../../target/silver/tables/adempiere__m_shippingtransactionline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.AD_ORG_ID` |  |  |
| `C_UOM_LENGTH_ID` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.C_UOM_LENGTH_ID` |  |  |
| `C_UOM_WEIGHT_ID` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.C_UOM_WEIGHT_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.DESCRIPTION` |  |  |
| `HEIGHT` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.HEIGHT` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.ISACTIVE` |  |  |
| `LENGTH` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.LENGTH` |  |  |
| `M_SHIPPINGTRANSACTION_ID` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.M_SHIPPINGTRANSACTION_ID` |  |  |
| `M_SHIPPINGTRANSACTIONLINE_ID` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.M_SHIPPINGTRANSACTIONLINE_ID` |  |  |
| `M_SHIPPINGTRANSACTIONLINE_UU` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.M_SHIPPINGTRANSACTIONLINE_UU` |  |  |
| `MASTERTRACKINGNO` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.MASTERTRACKINGNO` |  |  |
| `PRICE` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.PRICE` |  |  |
| `PROCESSED` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.PROCESSED` |  |  |
| `SEQNO` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.SEQNO` |  |  |
| `TRACKINGNO` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.TRACKINGNO` |  |  |
| `UPDATED` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.UPDATEDBY` |  |  |
| `WEIGHT` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.WEIGHT` |  |  |
| `WIDTH` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.WIDTH` |  |  |
| `M_PACKAGEMPS_ID` | `ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.M_PACKAGEMPS_ID` |  |  |

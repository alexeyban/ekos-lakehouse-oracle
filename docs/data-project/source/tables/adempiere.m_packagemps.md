---
title: "ADEMPIERE.M_PACKAGEMPS"
order: 766
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.19b9a9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PACKAGEMPS

<!-- ekos:manual id="source-adempiere.m_packagemps" -->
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
| 7 | `CREATEFROM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `HEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `LENGTH` | `NUMBER` | null | yes |  |  |  |  |  |
| 12 | `M_PACKAGE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PACKAGE.M_PACKAGE_ID](../../source/tables/adempiere.m_package.md) |  |  |  |
| 13 | `M_PACKAGEMPS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 14 | `M_PACKAGEMPS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `MASTERTRACKINGNO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `PRICE` | `NUMBER` | null | yes |  |  |  |  |  |
| 17 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 19 | `TRACKINGNO` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 21 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 22 | `WEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 23 | `WIDTH` | `NUMBER` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_LENGTH_ID → C_UOM_ID | CUOMLENGTH_MPACKAGEMPS |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_WEIGHT_ID → C_UOM_ID | CUOMWEIGHT_MPACKAGEMPS |
| → references | [ADEMPIERE.M_PACKAGE](../../source/tables/adempiere.m_package.md) | M_PACKAGE_ID → M_PACKAGE_ID | MPACKAGE_MPACKAGEMPS |
| ← referenced by | [ADEMPIERE.M_PACKAGELINE](../../source/tables/adempiere.m_packageline.md) | M_PACKAGEMPS_ID → M_PACKAGEMPS_ID | MPACKAGEMPS_MPACKAGELINE |
| ← referenced by | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE](../../source/tables/adempiere.m_shippingtransactionline.md) | M_PACKAGEMPS_ID → M_PACKAGEMPS_ID | MPACKAGEMPS_MSHIPPINGTRANSACTI |

```mermaid
erDiagram
  ADEMPIERE_M_PACKAGEMPS {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR CREATEFROM
    VARCHAR2 DESCRIPTION
    NUMBER HEIGHT
    CHAR ISACTIVE
    NUMBER LENGTH
    NUMBER M_PACKAGE_ID FK
    NUMBER M_PACKAGEMPS_ID PK
    VARCHAR2 M_PACKAGEMPS_UU
    VARCHAR2 MASTERTRACKINGNO
    NUMBER PRICE
    CHAR PROCESSED
    NUMBER SEQNO
    VARCHAR2 TRACKINGNO
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WEIGHT
    NUMBER WIDTH
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_PACKAGE {
    NUMBER M_PACKAGE_ID PK
    NUMBER M_INOUT_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_BP_SHIPPINGACCT_ID FK
    NUMBER M_SHIPPERLABELS_ID FK
    NUMBER M_SHIPPERPACKAGING_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID FK
    NUMBER HOLDADDRESS_ID FK
  }
  ADEMPIERE_M_PACKAGELINE {
    NUMBER M_PACKAGELINE_ID PK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PACKAGEMPS_ID FK
  }
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE {
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER M_SHIPPINGTRANSACTION_ID FK
    NUMBER M_SHIPPINGTRANSACTIONLINE_ID PK
    NUMBER M_PACKAGEMPS_ID FK
  }
  ADEMPIERE_M_PACKAGEMPS }o--o| ADEMPIERE_C_UOM : "C_UOM_LENGTH_ID"
  ADEMPIERE_M_PACKAGEMPS }o--o| ADEMPIERE_C_UOM : "C_UOM_WEIGHT_ID"
  ADEMPIERE_M_PACKAGEMPS }o--|| ADEMPIERE_M_PACKAGE : "M_PACKAGE_ID"
  ADEMPIERE_M_PACKAGE }o--o| ADEMPIERE_C_UOM : "C_UOM_LENGTH_ID"
  ADEMPIERE_M_PACKAGE }o--o| ADEMPIERE_C_UOM : "C_UOM_WEIGHT_ID"
  ADEMPIERE_M_PACKAGELINE }o--o| ADEMPIERE_M_PACKAGEMPS : "M_PACKAGEMPS_ID"
  ADEMPIERE_M_PACKAGELINE }o--|| ADEMPIERE_M_PACKAGE : "M_PACKAGE_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_LENGTH_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_WEIGHT_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTIONLINE }o--o| ADEMPIERE_M_PACKAGEMPS : "M_PACKAGEMPS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PACKAGEMPS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PACKAGEMPS](../../target/silver/tables/adempiere__m_packagemps.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_PACKAGEMPS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PACKAGEMPS.AD_ORG_ID` |  |  |
| `C_UOM_LENGTH_ID` | `ADEMPIERE__M_PACKAGEMPS.C_UOM_LENGTH_ID` |  |  |
| `C_UOM_WEIGHT_ID` | `ADEMPIERE__M_PACKAGEMPS.C_UOM_WEIGHT_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PACKAGEMPS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PACKAGEMPS.CREATEDBY` |  |  |
| `CREATEFROM` | `ADEMPIERE__M_PACKAGEMPS.CREATEFROM` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PACKAGEMPS.DESCRIPTION` |  |  |
| `HEIGHT` | `ADEMPIERE__M_PACKAGEMPS.HEIGHT` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PACKAGEMPS.ISACTIVE` |  |  |
| `LENGTH` | `ADEMPIERE__M_PACKAGEMPS.LENGTH` |  |  |
| `M_PACKAGE_ID` | `ADEMPIERE__M_PACKAGEMPS.M_PACKAGE_ID` |  |  |
| `M_PACKAGEMPS_ID` | `ADEMPIERE__M_PACKAGEMPS.M_PACKAGEMPS_ID` |  |  |
| `M_PACKAGEMPS_UU` | `ADEMPIERE__M_PACKAGEMPS.M_PACKAGEMPS_UU` |  |  |
| `MASTERTRACKINGNO` | `ADEMPIERE__M_PACKAGEMPS.MASTERTRACKINGNO` |  |  |
| `PRICE` | `ADEMPIERE__M_PACKAGEMPS.PRICE` |  |  |
| `PROCESSED` | `ADEMPIERE__M_PACKAGEMPS.PROCESSED` |  |  |
| `SEQNO` | `ADEMPIERE__M_PACKAGEMPS.SEQNO` |  |  |
| `TRACKINGNO` | `ADEMPIERE__M_PACKAGEMPS.TRACKINGNO` |  |  |
| `UPDATED` | `ADEMPIERE__M_PACKAGEMPS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PACKAGEMPS.UPDATEDBY` |  |  |
| `WEIGHT` | `ADEMPIERE__M_PACKAGEMPS.WEIGHT` |  |  |
| `WIDTH` | `ADEMPIERE__M_PACKAGEMPS.WIDTH` |  |  |

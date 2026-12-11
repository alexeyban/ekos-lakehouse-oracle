---
title: "ADEMPIERE.M_DISTRIBUTIONRUN"
order: 735
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8126a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DISTRIBUTIONRUN

<!-- ekos:manual id="source-adempiere.m_distributionrun" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DISTRIBUTIONRUN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISCREATESINGLEORDER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 13 | `C_BPARTNER_LOCATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_ID](../../source/tables/adempiere.c_bpartner_location.md) |  |  |  |
| 14 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `M_DISTRIBUTIONRUN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MDISTRIBUTIONRUN |
| → references | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | C_BPARTNER_LOCATION_ID → C_BPARTNER_LOCATION_ID | CBPLOCATION_MDISTRIBUTIONRUN |
| ← referenced by | [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../../source/tables/adempiere.m_distributionrunline.md) | M_DISTRIBUTIONRUN_ID → M_DISTRIBUTIONRUN_ID | MDISTRIBUTIONRUN_LINE |

```mermaid
erDiagram
  ADEMPIERE_M_DISTRIBUTIONRUN {
    NUMBER M_DISTRIBUTIONRUN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISCREATESINGLEORDER
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    CHAR PROCESSING
    VARCHAR2 M_DISTRIBUTIONRUN_UU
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
  ADEMPIERE_C_BPARTNER_LOCATION {
    NUMBER C_BPARTNER_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
  }
  ADEMPIERE_M_DISTRIBUTIONRUNLINE {
    NUMBER M_DISTRIBUTIONRUNLINE_ID PK
    NUMBER M_DISTRIBUTIONRUN_ID FK
    NUMBER M_DISTRIBUTIONLIST_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_DISTRIBUTIONRUN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_DISTRIBUTIONRUN }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_DISTRIBUTIONRUNLINE }o--|| ADEMPIERE_M_DISTRIBUTIONRUN : "M_DISTRIBUTIONRUN_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONRUN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_DISTRIBUTIONRUN](../../target/silver/tables/adempiere__m_distributionrun.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DISTRIBUTIONRUN_ID` | `ADEMPIERE__M_DISTRIBUTIONRUN.M_DISTRIBUTIONRUN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DISTRIBUTIONRUN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DISTRIBUTIONRUN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DISTRIBUTIONRUN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DISTRIBUTIONRUN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DISTRIBUTIONRUN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DISTRIBUTIONRUN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DISTRIBUTIONRUN.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_DISTRIBUTIONRUN.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_DISTRIBUTIONRUN.DESCRIPTION` |  |  |
| `ISCREATESINGLEORDER` | `ADEMPIERE__M_DISTRIBUTIONRUN.ISCREATESINGLEORDER` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__M_DISTRIBUTIONRUN.C_BPARTNER_ID` |  |  |
| `C_BPARTNER_LOCATION_ID` | `ADEMPIERE__M_DISTRIBUTIONRUN.C_BPARTNER_LOCATION_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__M_DISTRIBUTIONRUN.PROCESSING` |  |  |
| `M_DISTRIBUTIONRUN_UU` | `ADEMPIERE__M_DISTRIBUTIONRUN.M_DISTRIBUTIONRUN_UU` |  |  |

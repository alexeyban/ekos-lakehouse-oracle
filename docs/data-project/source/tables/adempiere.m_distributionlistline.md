---
title: "ADEMPIERE.M_DISTRIBUTIONLISTLINE"
order: 734
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.529b46
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DISTRIBUTIONLISTLINE

<!-- ekos:manual id="source-adempiere.m_distributionlistline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DISTRIBUTIONLISTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_DISTRIBUTIONLIST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_DISTRIBUTIONLIST.M_DISTRIBUTIONLIST_ID](../../source/tables/adempiere.m_distributionlist.md) |  |  |  |
| 10 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 11 | `C_BPARTNER_LOCATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_ID](../../source/tables/adempiere.c_bpartner_location.md) |  |  |  |
| 12 | `MINQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `RATIO` | `NUMBER` | null |  |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `M_DISTRIBUTIONLISTLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | C_BPARTNER_LOCATION_ID → C_BPARTNER_LOCATION_ID | CBPARTNERLOC_MDISTLISTLINE |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MDISTLISTLINE |
| → references | [ADEMPIERE.M_DISTRIBUTIONLIST](../../source/tables/adempiere.m_distributionlist.md) | M_DISTRIBUTIONLIST_ID → M_DISTRIBUTIONLIST_ID | MDISTRIBUTIONLIST_LINE |

```mermaid
erDiagram
  ADEMPIERE_M_DISTRIBUTIONLISTLINE {
    NUMBER M_DISTRIBUTIONLISTLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_DISTRIBUTIONLIST_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER MINQTY
    NUMBER RATIO
    VARCHAR2 DESCRIPTION
    VARCHAR2 M_DISTRIBUTIONLISTLINE_UU
  }
  ADEMPIERE_C_BPARTNER_LOCATION {
    NUMBER C_BPARTNER_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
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
  ADEMPIERE_M_DISTRIBUTIONLIST {
    NUMBER M_DISTRIBUTIONLIST_ID PK
  }
  ADEMPIERE_M_DISTRIBUTIONLISTLINE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_DISTRIBUTIONLISTLINE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_DISTRIBUTIONLISTLINE }o--|| ADEMPIERE_M_DISTRIBUTIONLIST : "M_DISTRIBUTIONLIST_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONLISTLINE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 3 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_DISTRIBUTIONLISTLINE](../../target/silver/tables/adempiere__m_distributionlistline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DISTRIBUTIONLISTLINE_ID` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.M_DISTRIBUTIONLISTLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.UPDATEDBY` |  |  |
| `M_DISTRIBUTIONLIST_ID` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.M_DISTRIBUTIONLIST_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.C_BPARTNER_ID` |  |  |
| `C_BPARTNER_LOCATION_ID` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.C_BPARTNER_LOCATION_ID` |  |  |
| `MINQTY` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.MINQTY` |  |  |
| `RATIO` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.RATIO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.DESCRIPTION` |  |  |
| `M_DISTRIBUTIONLISTLINE_UU` | `ADEMPIERE__M_DISTRIBUTIONLISTLINE.M_DISTRIBUTIONLISTLINE_UU` |  |  |

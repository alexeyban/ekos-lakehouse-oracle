---
title: "ADEMPIERE.M_RMATAX"
order: 805
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e630d3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_RMATAX

<!-- ekos:manual id="source-adempiere.m_rmatax" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_TAX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_TAX.C_TAX_ID](../../source/tables/adempiere.c_tax.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `ISTAXINCLUDED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 8 | `M_RMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_RMA.M_RMA_ID](../../source/tables/adempiere.m_rma.md) |  |  |  |
| 9 | `M_RMATAX_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `PROCESSED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `TAXAMT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 12 | `TAXBASEAMT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `C_TAXPROVIDER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_TAXPROVIDER.C_TAXPROVIDER_ID](../../source/tables/adempiere.c_taxprovider.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_TAXPROVIDER](../../source/tables/adempiere.c_taxprovider.md) | C_TAXPROVIDER_ID → C_TAXPROVIDER_ID | CTAXPROVIDER_MRMATAX |
| → references | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_TAX_ID → C_TAX_ID | CTAX_MRMATAX |
| → references | [ADEMPIERE.M_RMA](../../source/tables/adempiere.m_rma.md) | M_RMA_ID → M_RMA_ID | MRMA_MRMATAX |

```mermaid
erDiagram
  ADEMPIERE_M_RMATAX {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_TAX_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISTAXINCLUDED
    NUMBER M_RMA_ID PK,FK
    VARCHAR2 M_RMATAX_UU
    CHAR PROCESSED
    NUMBER TAXAMT
    NUMBER TAXBASEAMT
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_TAXPROVIDER_ID FK
  }
  ADEMPIERE_C_TAXPROVIDER {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_TAXPROVIDER_ID PK
    NUMBER C_TAXPROVIDERCFG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_M_RMA {
    NUMBER M_RMA_ID PK
    NUMBER INOUT_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_RMATYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REF_RMA_ID FK
  }
  ADEMPIERE_M_RMATAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_M_RMATAX }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_M_RMATAX }o--|| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_M_RMA : "REF_RMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_RMATAX` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_RMATAX](../../target/silver/tables/adempiere__m_rmatax.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_RMATAX.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_RMATAX.AD_ORG_ID` |  |  |
| `C_TAX_ID` | `ADEMPIERE__M_RMATAX.C_TAX_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_RMATAX.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_RMATAX.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_RMATAX.ISACTIVE` |  |  |
| `ISTAXINCLUDED` | `ADEMPIERE__M_RMATAX.ISTAXINCLUDED` |  |  |
| `M_RMA_ID` | `ADEMPIERE__M_RMATAX.M_RMA_ID` |  |  |
| `M_RMATAX_UU` | `ADEMPIERE__M_RMATAX.M_RMATAX_UU` |  |  |
| `PROCESSED` | `ADEMPIERE__M_RMATAX.PROCESSED` |  |  |
| `TAXAMT` | `ADEMPIERE__M_RMATAX.TAXAMT` |  |  |
| `TAXBASEAMT` | `ADEMPIERE__M_RMATAX.TAXBASEAMT` |  |  |
| `UPDATED` | `ADEMPIERE__M_RMATAX.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_RMATAX.UPDATEDBY` |  |  |
| `C_TAXPROVIDER_ID` | `ADEMPIERE__M_RMATAX.C_TAXPROVIDER_ID` |  |  |

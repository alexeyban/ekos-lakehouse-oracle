---
title: "ADEMPIERE.QM_SPECIFICATION"
order: 881
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e60819
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.QM_SPECIFICATION

<!-- ekos:manual id="source-adempiere.qm_specification" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `QM_SPECIFICATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `PP_PRODUCT_BOM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PP_PRODUCT_BOM.PP_PRODUCT_BOM_ID](../../source/tables/adempiere.pp_product_bom.md) |  |  |  |
| 13 | `AD_WORKFLOW_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_WORKFLOW.AD_WORKFLOW_ID](../../source/tables/adempiere.ad_workflow.md) |  |  |  |
| 14 | `M_ATTRIBUTESET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTESET.M_ATTRIBUTESET_ID](../../source/tables/adempiere.m_attributeset.md) |  |  |  |
| 15 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 16 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 17 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `QM_SPECIFICATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) | AD_WORKFLOW_ID → AD_WORKFLOW_ID | ADWORKFLOW_QMSPECIFICATION |
| → references | [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md) | M_ATTRIBUTESET_ID → M_ATTRIBUTESET_ID | MATTRIBUTESET_QMSPECIFICATION |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_QMSPECIFICATION |
| → references | [ADEMPIERE.PP_PRODUCT_BOM](../../source/tables/adempiere.pp_product_bom.md) | PP_PRODUCT_BOM_ID → PP_PRODUCT_BOM_ID | PPPRODUCTBOM_QMSPECIFICATION |
| ← referenced by | [ADEMPIERE.QM_SPECIFICATIONLINE](../../source/tables/adempiere.qm_specificationline.md) | QM_SPECIFICATION_ID → QM_SPECIFICATION_ID | QMSPECIFICATION_QMSPECIFICATIO |

```mermaid
erDiagram
  ADEMPIERE_QM_SPECIFICATION {
    NUMBER QM_SPECIFICATION_ID PK
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    NUMBER AD_CLIENT_ID
    VARCHAR2 QM_SPECIFICATION_UU
  }
  ADEMPIERE_AD_WORKFLOW {
    NUMBER AD_WORKFLOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WF_NODE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESET {
    NUMBER M_ATTRIBUTESET_ID PK
    NUMBER M_SERNOCTL_ID FK
    NUMBER M_LOTCTL_ID FK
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
  ADEMPIERE_PP_PRODUCT_BOM {
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOM_ID PK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_QM_SPECIFICATIONLINE {
    NUMBER QM_SPECIFICATIONLINE_ID PK
    NUMBER M_ATTRIBUTE_ID FK
    NUMBER QM_SPECIFICATION_ID FK
  }
  ADEMPIERE_QM_SPECIFICATION }o--o| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_QM_SPECIFICATION }o--|| ADEMPIERE_M_ATTRIBUTESET : "M_ATTRIBUTESET_ID"
  ADEMPIERE_QM_SPECIFICATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_QM_SPECIFICATION }o--o| ADEMPIERE_PP_PRODUCT_BOM : "PP_PRODUCT_BOM_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESET : "M_ATTRIBUTESET_ID"
  ADEMPIERE_PP_PRODUCT_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_QM_SPECIFICATIONLINE }o--o| ADEMPIERE_QM_SPECIFICATION : "QM_SPECIFICATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.QM_SPECIFICATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__QM_SPECIFICATION](../../target/silver/tables/adempiere__qm_specification.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `QM_SPECIFICATION_ID` | `ADEMPIERE__QM_SPECIFICATION.QM_SPECIFICATION_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__QM_SPECIFICATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__QM_SPECIFICATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__QM_SPECIFICATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__QM_SPECIFICATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__QM_SPECIFICATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__QM_SPECIFICATION.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__QM_SPECIFICATION.VALUE` |  |  |
| `NAME` | `ADEMPIERE__QM_SPECIFICATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__QM_SPECIFICATION.DESCRIPTION` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__QM_SPECIFICATION.M_PRODUCT_ID` |  |  |
| `PP_PRODUCT_BOM_ID` | `ADEMPIERE__QM_SPECIFICATION.PP_PRODUCT_BOM_ID` |  |  |
| `AD_WORKFLOW_ID` | `ADEMPIERE__QM_SPECIFICATION.AD_WORKFLOW_ID` |  |  |
| `M_ATTRIBUTESET_ID` | `ADEMPIERE__QM_SPECIFICATION.M_ATTRIBUTESET_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__QM_SPECIFICATION.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__QM_SPECIFICATION.VALIDTO` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__QM_SPECIFICATION.AD_CLIENT_ID` |  |  |
| `QM_SPECIFICATION_UU` | `ADEMPIERE__QM_SPECIFICATION.QM_SPECIFICATION_UU` |  |  |

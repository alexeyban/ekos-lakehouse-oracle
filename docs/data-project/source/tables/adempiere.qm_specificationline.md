---
title: "ADEMPIERE.QM_SPECIFICATIONLINE"
order: 882
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.44f825
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.QM_SPECIFICATIONLINE

<!-- ekos:manual id="source-adempiere.qm_specificationline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `QM_SPECIFICATIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `SEQNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 9 | `M_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTE.M_ATTRIBUTE_ID](../../source/tables/adempiere.m_attribute.md) |  |  |  |
| 10 | `VALIDFROM` | `VARCHAR2(22 CHAR)` | null |  |  |  |  |  |  |
| 11 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 12 | `ANDOR` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 14 | `OPERATION` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 15 | `QM_SPECIFICATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.QM_SPECIFICATION.QM_SPECIFICATION_ID](../../source/tables/adempiere.qm_specification.md) |  |  |  |
| 16 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `QM_SPECIFICATIONLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTE](../../source/tables/adempiere.m_attribute.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_QMSPECIFICATIONLINE |
| → references | [ADEMPIERE.QM_SPECIFICATION](../../source/tables/adempiere.qm_specification.md) | QM_SPECIFICATION_ID → QM_SPECIFICATION_ID | QMSPECIFICATION_QMSPECIFICATIO |

```mermaid
erDiagram
  ADEMPIERE_QM_SPECIFICATIONLINE {
    NUMBER QM_SPECIFICATIONLINE_ID PK
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER SEQNO
    NUMBER M_ATTRIBUTE_ID FK
    VARCHAR2 VALIDFROM
    DATE VALIDTO
    CHAR ANDOR
    VARCHAR2 VALUE
    CHAR OPERATION
    NUMBER QM_SPECIFICATION_ID FK
    NUMBER AD_CLIENT_ID
    VARCHAR2 QM_SPECIFICATIONLINE_UU
  }
  ADEMPIERE_M_ATTRIBUTE {
    NUMBER M_ATTRIBUTE_ID PK
    NUMBER M_ATTRIBUTESEARCH_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
  }
  ADEMPIERE_QM_SPECIFICATION {
    NUMBER QM_SPECIFICATION_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
  }
  ADEMPIERE_QM_SPECIFICATIONLINE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_QM_SPECIFICATIONLINE }o--o| ADEMPIERE_QM_SPECIFICATION : "QM_SPECIFICATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.QM_SPECIFICATIONLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__QM_SPECIFICATIONLINE](../../target/silver/tables/adempiere__qm_specificationline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `QM_SPECIFICATIONLINE_ID` | `ADEMPIERE__QM_SPECIFICATIONLINE.QM_SPECIFICATIONLINE_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__QM_SPECIFICATIONLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__QM_SPECIFICATIONLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__QM_SPECIFICATIONLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__QM_SPECIFICATIONLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__QM_SPECIFICATIONLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__QM_SPECIFICATIONLINE.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__QM_SPECIFICATIONLINE.SEQNO` |  |  |
| `M_ATTRIBUTE_ID` | `ADEMPIERE__QM_SPECIFICATIONLINE.M_ATTRIBUTE_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__QM_SPECIFICATIONLINE.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__QM_SPECIFICATIONLINE.VALIDTO` |  |  |
| `ANDOR` | `ADEMPIERE__QM_SPECIFICATIONLINE.ANDOR` |  |  |
| `VALUE` | `ADEMPIERE__QM_SPECIFICATIONLINE.VALUE` |  |  |
| `OPERATION` | `ADEMPIERE__QM_SPECIFICATIONLINE.OPERATION` |  |  |
| `QM_SPECIFICATION_ID` | `ADEMPIERE__QM_SPECIFICATIONLINE.QM_SPECIFICATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__QM_SPECIFICATIONLINE.AD_CLIENT_ID` |  |  |
| `QM_SPECIFICATIONLINE_UU` | `ADEMPIERE__QM_SPECIFICATIONLINE.QM_SPECIFICATIONLINE_UU` |  |  |

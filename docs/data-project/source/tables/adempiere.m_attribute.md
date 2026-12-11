---
title: "ADEMPIERE.M_ATTRIBUTE"
order: 705
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.03e32e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_ATTRIBUTE

<!-- ekos:manual id="source-adempiere.m_attribute" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISMANDATORY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ISINSTANCEATTRIBUTE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `M_ATTRIBUTESEARCH_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_ATTRIBUTESEARCH.M_ATTRIBUTESEARCH_ID](../../source/tables/adempiere.m_attributesearch.md) |  |  |  |
| 14 | `ATTRIBUTEVALUETYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `M_ATTRIBUTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `DATEFORMAT` | `VARCHAR2(20 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 18 | `AD_REFERENCE_VALUE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 19 | `AD_VAL_RULE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_VAL_RULE.AD_VAL_RULE_ID](../../source/tables/adempiere.ad_val_rule.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_VALUE_ID → AD_REFERENCE_ID | ADREFERENCEVALUE_MATTRIBUTE |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_MATTRIBUTE |
| → references | [ADEMPIERE.AD_VAL_RULE](../../source/tables/adempiere.ad_val_rule.md) | AD_VAL_RULE_ID → AD_VAL_RULE_ID | ADVALRULE_MATTRIBUTE |
| → references | [ADEMPIERE.M_ATTRIBUTESEARCH](../../source/tables/adempiere.m_attributesearch.md) | M_ATTRIBUTESEARCH_ID → M_ATTRIBUTESEARCH_ID | MATTRIBUTESEARCH_MATTRIBUTE |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEINSTANCE](../../source/tables/adempiere.m_attributeinstance.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_MATTRIBUTEINST |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEUSE](../../source/tables/adempiere.m_attributeuse.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_MATTRIBUTEUSE |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEVALUE](../../source/tables/adempiere.m_attributevalue.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_MATTRIBUTEVALUE |
| ← referenced by | [ADEMPIERE.QM_SPECIFICATIONLINE](../../source/tables/adempiere.qm_specificationline.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_QMSPECIFICATIONLINE |

```mermaid
erDiagram
  ADEMPIERE_M_ATTRIBUTE {
    NUMBER M_ATTRIBUTE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISMANDATORY
    CHAR ISINSTANCEATTRIBUTE
    NUMBER M_ATTRIBUTESEARCH_ID FK
    CHAR ATTRIBUTEVALUETYPE
    VARCHAR2 M_ATTRIBUTE_UU
    VARCHAR2 DATEFORMAT
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_AD_VAL_RULE {
    NUMBER AD_VAL_RULE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_M_ATTRIBUTESEARCH {
    NUMBER M_ATTRIBUTESEARCH_ID PK
  }
  ADEMPIERE_M_ATTRIBUTEINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_ATTRIBUTE_ID PK,FK
    NUMBER M_ATTRIBUTEVALUE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTEUSE {
    NUMBER M_ATTRIBUTE_ID PK,FK
    NUMBER M_ATTRIBUTESET_ID PK,FK
  }
  ADEMPIERE_M_ATTRIBUTEVALUE {
    NUMBER M_ATTRIBUTEVALUE_ID PK
    NUMBER M_ATTRIBUTE_ID FK
  }
  ADEMPIERE_QM_SPECIFICATIONLINE {
    NUMBER QM_SPECIFICATIONLINE_ID PK
    NUMBER M_ATTRIBUTE_ID FK
    NUMBER QM_SPECIFICATION_ID FK
  }
  ADEMPIERE_M_ATTRIBUTE }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_M_ATTRIBUTE }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_M_ATTRIBUTE }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
  ADEMPIERE_M_ATTRIBUTE }o--o| ADEMPIERE_M_ATTRIBUTESEARCH : "M_ATTRIBUTESEARCH_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--o| ADEMPIERE_M_ATTRIBUTEVALUE : "M_ATTRIBUTEVALUE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_M_ATTRIBUTEUSE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_M_ATTRIBUTEVALUE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_QM_SPECIFICATIONLINE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_ATTRIBUTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_ATTRIBUTE](../../target/silver/tables/adempiere__m_attribute.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_ATTRIBUTE_ID` | `ADEMPIERE__M_ATTRIBUTE.M_ATTRIBUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_ATTRIBUTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_ATTRIBUTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_ATTRIBUTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_ATTRIBUTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_ATTRIBUTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_ATTRIBUTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_ATTRIBUTE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_ATTRIBUTE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_ATTRIBUTE.DESCRIPTION` |  |  |
| `ISMANDATORY` | `ADEMPIERE__M_ATTRIBUTE.ISMANDATORY` |  |  |
| `ISINSTANCEATTRIBUTE` | `ADEMPIERE__M_ATTRIBUTE.ISINSTANCEATTRIBUTE` |  |  |
| `M_ATTRIBUTESEARCH_ID` | `ADEMPIERE__M_ATTRIBUTE.M_ATTRIBUTESEARCH_ID` |  |  |
| `ATTRIBUTEVALUETYPE` | `ADEMPIERE__M_ATTRIBUTE.ATTRIBUTEVALUETYPE` |  |  |
| `M_ATTRIBUTE_UU` | `ADEMPIERE__M_ATTRIBUTE.M_ATTRIBUTE_UU` |  |  |
| `DATEFORMAT` | `ADEMPIERE__M_ATTRIBUTE.DATEFORMAT` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__M_ATTRIBUTE.AD_REFERENCE_ID` |  |  |
| `AD_REFERENCE_VALUE_ID` | `ADEMPIERE__M_ATTRIBUTE.AD_REFERENCE_VALUE_ID` |  |  |
| `AD_VAL_RULE_ID` | `ADEMPIERE__M_ATTRIBUTE.AD_VAL_RULE_ID` |  |  |

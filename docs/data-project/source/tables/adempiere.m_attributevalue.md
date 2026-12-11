---
title: "ADEMPIERE.M_ATTRIBUTEVALUE"
order: 713
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6b019a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_ATTRIBUTEVALUE

<!-- ekos:manual id="source-adempiere.m_attributevalue" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_ATTRIBUTEVALUE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTE.M_ATTRIBUTE_ID](../../source/tables/adempiere.m_attribute.md) |  |  |  |
| 10 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `M_ATTRIBUTEVALUE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTE](../../source/tables/adempiere.m_attribute.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_MATTRIBUTEVALUE |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEINSTANCE](../../source/tables/adempiere.m_attributeinstance.md) | M_ATTRIBUTEVALUE_ID → M_ATTRIBUTEVALUE_ID | MATTRIBUTEVALUE_MATTRINST |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../source/tables/adempiere.m_attributeinstanceline.md) | M_ATTRIBUTEVALUE_ID → M_ATTRIBUTEVALUE_ID | MATTRIBUTEVALUE_MATTRIBUTEINST |

```mermaid
erDiagram
  ADEMPIERE_M_ATTRIBUTEVALUE {
    NUMBER M_ATTRIBUTEVALUE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_ATTRIBUTE_ID FK
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 M_ATTRIBUTEVALUE_UU
  }
  ADEMPIERE_M_ATTRIBUTE {
    NUMBER M_ATTRIBUTE_ID PK
    NUMBER M_ATTRIBUTESEARCH_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTEINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_ATTRIBUTE_ID PK,FK
    NUMBER M_ATTRIBUTEVALUE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_ATTRIBUTEINSTANCELINE_ID PK
    VARCHAR2 M_ATTRIBUTEINSTANCE_UU FK
    NUMBER M_ATTRIBUTEVALUE_ID FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_ATTRIBUTEVALUE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--o| ADEMPIERE_M_ATTRIBUTEVALUE : "M_ATTRIBUTEVALUE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_M_ATTRIBUTEINSTANCE : "M_ATTRIBUTEINSTANCE_UU"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_M_ATTRIBUTEVALUE : "M_ATTRIBUTEVALUE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_ATTRIBUTEVALUE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_ATTRIBUTEVALUE](../../target/silver/tables/adempiere__m_attributevalue.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_ATTRIBUTEVALUE_ID` | `ADEMPIERE__M_ATTRIBUTEVALUE.M_ATTRIBUTEVALUE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_ATTRIBUTEVALUE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_ATTRIBUTEVALUE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_ATTRIBUTEVALUE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_ATTRIBUTEVALUE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_ATTRIBUTEVALUE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_ATTRIBUTEVALUE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_ATTRIBUTEVALUE.UPDATEDBY` |  |  |
| `M_ATTRIBUTE_ID` | `ADEMPIERE__M_ATTRIBUTEVALUE.M_ATTRIBUTE_ID` |  |  |
| `VALUE` | `ADEMPIERE__M_ATTRIBUTEVALUE.VALUE` |  |  |
| `NAME` | `ADEMPIERE__M_ATTRIBUTEVALUE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_ATTRIBUTEVALUE.DESCRIPTION` |  |  |
| `M_ATTRIBUTEVALUE_UU` | `ADEMPIERE__M_ATTRIBUTEVALUE.M_ATTRIBUTEVALUE_UU` |  |  |

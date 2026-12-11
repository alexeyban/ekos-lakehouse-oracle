---
title: "ADEMPIERE.M_ATTRIBUTEINSTANCE"
order: 706
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6407b8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_ATTRIBUTEINSTANCE

<!-- ekos:manual id="source-adempiere.m_attributeinstance" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 2 | `M_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTE.M_ATTRIBUTE_ID](../../source/tables/adempiere.m_attribute.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `M_ATTRIBUTEVALUE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_ATTRIBUTEVALUE.M_ATTRIBUTEVALUE_ID](../../source/tables/adempiere.m_attributevalue.md) |  |  |  |
| 11 | `VALUE` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `VALUENUMBER` | `NUMBER` | null |  |  |  |  |  |  |
| 13 | `M_ATTRIBUTEINSTANCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `VALUEDATE` | `DATE` | null | yes |  |  |  |  |  |
| 15 | `VALUEMULTIPLESELECTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTEVALUE](../../source/tables/adempiere.m_attributevalue.md) | M_ATTRIBUTEVALUE_ID → M_ATTRIBUTEVALUE_ID | MATTRIBUTEVALUE_MATTRINST |
| → references | [ADEMPIERE.M_ATTRIBUTE](../../source/tables/adempiere.m_attribute.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_MATTRIBUTEINST |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRSETINST__MATTRINST |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../source/tables/adempiere.m_attributeinstanceline.md) | M_ATTRIBUTEINSTANCE_UU → M_ATTRIBUTEINSTANCE_UU | MATTRIBUTEINSTANCEUU_MATTRIBUT |

```mermaid
erDiagram
  ADEMPIERE_M_ATTRIBUTEINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_ATTRIBUTE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_ATTRIBUTEVALUE_ID FK
    VARCHAR2 VALUE
    NUMBER VALUENUMBER
    VARCHAR2 M_ATTRIBUTEINSTANCE_UU
    DATE VALUEDATE
    VARCHAR2 VALUEMULTIPLESELECTION
  }
  ADEMPIERE_M_ATTRIBUTEVALUE {
    NUMBER M_ATTRIBUTEVALUE_ID PK
    NUMBER M_ATTRIBUTE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTE {
    NUMBER M_ATTRIBUTE_ID PK
    NUMBER M_ATTRIBUTESEARCH_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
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
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--o| ADEMPIERE_M_ATTRIBUTEVALUE : "M_ATTRIBUTEVALUE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_ATTRIBUTEVALUE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_M_ATTRIBUTEINSTANCE : "M_ATTRIBUTEINSTANCE_UU"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_M_ATTRIBUTEVALUE : "M_ATTRIBUTEVALUE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_ATTRIBUTEINSTANCE](../../target/silver/tables/adempiere__m_attributeinstance.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_ATTRIBUTE_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.M_ATTRIBUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.UPDATEDBY` |  |  |
| `M_ATTRIBUTEVALUE_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.M_ATTRIBUTEVALUE_ID` |  |  |
| `VALUE` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.VALUE` |  |  |
| `VALUENUMBER` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.VALUENUMBER` |  |  |
| `M_ATTRIBUTEINSTANCE_UU` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.M_ATTRIBUTEINSTANCE_UU` |  |  |
| `VALUEDATE` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.VALUEDATE` |  |  |
| `VALUEMULTIPLESELECTION` | `ADEMPIERE__M_ATTRIBUTEINSTANCE.VALUEMULTIPLESELECTION` |  |  |

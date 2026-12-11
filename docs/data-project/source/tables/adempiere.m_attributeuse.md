---
title: "ADEMPIERE.M_ATTRIBUTEUSE"
order: 712
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.69e6c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_ATTRIBUTEUSE

<!-- ekos:manual id="source-adempiere.m_attributeuse" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTE.M_ATTRIBUTE_ID](../../source/tables/adempiere.m_attribute.md) |  |  |  |
| 2 | `M_ATTRIBUTESET_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTESET.M_ATTRIBUTESET_ID](../../source/tables/adempiere.m_attributeset.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `M_ATTRIBUTEUSE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md) | M_ATTRIBUTESET_ID → M_ATTRIBUTESET_ID | MATTRIBUTESET_MATTRIBUTEUSE |
| → references | [ADEMPIERE.M_ATTRIBUTE](../../source/tables/adempiere.m_attribute.md) | M_ATTRIBUTE_ID → M_ATTRIBUTE_ID | MATTRIBUTE_MATTRIBUTEUSE |

```mermaid
erDiagram
  ADEMPIERE_M_ATTRIBUTEUSE {
    NUMBER M_ATTRIBUTE_ID PK,FK
    NUMBER M_ATTRIBUTESET_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER SEQNO
    VARCHAR2 M_ATTRIBUTEUSE_UU
  }
  ADEMPIERE_M_ATTRIBUTESET {
    NUMBER M_ATTRIBUTESET_ID PK
    NUMBER M_SERNOCTL_ID FK
    NUMBER M_LOTCTL_ID FK
  }
  ADEMPIERE_M_ATTRIBUTE {
    NUMBER M_ATTRIBUTE_ID PK
    NUMBER M_ATTRIBUTESEARCH_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTEUSE }o--|| ADEMPIERE_M_ATTRIBUTESET : "M_ATTRIBUTESET_ID"
  ADEMPIERE_M_ATTRIBUTEUSE }o--|| ADEMPIERE_M_ATTRIBUTE : "M_ATTRIBUTE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_ATTRIBUTEUSE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_ATTRIBUTEUSE](../../target/silver/tables/adempiere__m_attributeuse.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_ATTRIBUTE_ID` | `ADEMPIERE__M_ATTRIBUTEUSE.M_ATTRIBUTE_ID` |  |  |
| `M_ATTRIBUTESET_ID` | `ADEMPIERE__M_ATTRIBUTEUSE.M_ATTRIBUTESET_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_ATTRIBUTEUSE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_ATTRIBUTEUSE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_ATTRIBUTEUSE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_ATTRIBUTEUSE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_ATTRIBUTEUSE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_ATTRIBUTEUSE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_ATTRIBUTEUSE.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__M_ATTRIBUTEUSE.SEQNO` |  |  |
| `M_ATTRIBUTEUSE_UU` | `ADEMPIERE__M_ATTRIBUTEUSE.M_ATTRIBUTEUSE_UU` |  |  |

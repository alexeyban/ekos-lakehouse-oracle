---
title: "ADEMPIERE.M_ATTRIBUTESEARCH"
order: 708
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cf9e88
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_ATTRIBUTESEARCH

<!-- ekos:manual id="source-adempiere.m_attributesearch" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_ATTRIBUTESEARCH_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `M_ATTRIBUTESEARCH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_ATTRIBUTE](../../source/tables/adempiere.m_attribute.md) | M_ATTRIBUTESEARCH_ID → M_ATTRIBUTESEARCH_ID | MATTRIBUTESEARCH_MATTRIBUTE |

```mermaid
erDiagram
  ADEMPIERE_M_ATTRIBUTESEARCH {
    NUMBER M_ATTRIBUTESEARCH_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 M_ATTRIBUTESEARCH_UU
  }
  ADEMPIERE_M_ATTRIBUTE {
    NUMBER M_ATTRIBUTE_ID PK
    NUMBER M_ATTRIBUTESEARCH_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTE }o--o| ADEMPIERE_M_ATTRIBUTESEARCH : "M_ATTRIBUTESEARCH_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_ATTRIBUTESEARCH` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_ATTRIBUTESEARCH](../../target/silver/tables/adempiere__m_attributesearch.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_ATTRIBUTESEARCH_ID` | `ADEMPIERE__M_ATTRIBUTESEARCH.M_ATTRIBUTESEARCH_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_ATTRIBUTESEARCH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_ATTRIBUTESEARCH.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_ATTRIBUTESEARCH.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_ATTRIBUTESEARCH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_ATTRIBUTESEARCH.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_ATTRIBUTESEARCH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_ATTRIBUTESEARCH.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_ATTRIBUTESEARCH.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_ATTRIBUTESEARCH.DESCRIPTION` |  |  |
| `M_ATTRIBUTESEARCH_UU` | `ADEMPIERE__M_ATTRIBUTESEARCH.M_ATTRIBUTESEARCH_UU` |  |  |

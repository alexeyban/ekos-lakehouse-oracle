---
title: "ADEMPIERE.M_ATTRIBUTESETEXCLUDE"
order: 710
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1b4a40
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_ATTRIBUTESETEXCLUDE

<!-- ekos:manual id="source-adempiere.m_attributesetexclude" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_ATTRIBUTESETEXCLUDE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_ATTRIBUTESET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTESET.M_ATTRIBUTESET_ID](../../source/tables/adempiere.m_attributeset.md) |  |  |  |
| 10 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 11 | `ISSOTRX` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `M_ATTRIBUTESETEXCLUDE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_MATTRIBUTESETEXCLUDE |
| → references | [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md) | M_ATTRIBUTESET_ID → M_ATTRIBUTESET_ID | MATTRIBUTESET_MASEXCLUDE |

```mermaid
erDiagram
  ADEMPIERE_M_ATTRIBUTESETEXCLUDE {
    NUMBER M_ATTRIBUTESETEXCLUDE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER AD_TABLE_ID FK
    CHAR ISSOTRX
    VARCHAR2 M_ATTRIBUTESETEXCLUDE_UU
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESET {
    NUMBER M_ATTRIBUTESET_ID PK
    NUMBER M_SERNOCTL_ID FK
    NUMBER M_LOTCTL_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETEXCLUDE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_M_ATTRIBUTESETEXCLUDE }o--|| ADEMPIERE_M_ATTRIBUTESET : "M_ATTRIBUTESET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_ATTRIBUTESETEXCLUDE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_ATTRIBUTESETEXCLUDE](../../target/silver/tables/adempiere__m_attributesetexclude.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_ATTRIBUTESETEXCLUDE_ID` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.M_ATTRIBUTESETEXCLUDE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.UPDATEDBY` |  |  |
| `M_ATTRIBUTESET_ID` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.M_ATTRIBUTESET_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.AD_TABLE_ID` |  |  |
| `ISSOTRX` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.ISSOTRX` |  |  |
| `M_ATTRIBUTESETEXCLUDE_UU` | `ADEMPIERE__M_ATTRIBUTESETEXCLUDE.M_ATTRIBUTESETEXCLUDE_UU` |  |  |

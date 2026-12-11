---
title: "ADEMPIERE.C_PROJECTISSUEMA"
order: 581
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.02da0b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PROJECTISSUEMA

<!-- ekos:manual id="source-adempiere.c_projectissuema" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PROJECTISSUE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_PROJECTISSUE.C_PROJECTISSUE_ID](../../source/tables/adempiere.c_projectissue.md) |  |  |  |
| 2 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `MOVEMENTQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 11 | `C_PROJECTISSUEMA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PROJECTISSUE](../../source/tables/adempiere.c_projectissue.md) | C_PROJECTISSUE_ID → C_PROJECTISSUE_ID | CPROJECTISSUE_CPROJECTISSUEMA |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MASI_CPROJECTISSUEMA |

```mermaid
erDiagram
  ADEMPIERE_C_PROJECTISSUEMA {
    NUMBER C_PROJECTISSUE_ID PK,FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER MOVEMENTQTY
    VARCHAR2 C_PROJECTISSUEMA_UU
  }
  ADEMPIERE_C_PROJECTISSUE {
    NUMBER C_PROJECTISSUE_ID PK
    NUMBER C_PROJECT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER S_TIMEEXPENSELINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_C_PROJECTISSUEMA }o--|| ADEMPIERE_C_PROJECTISSUE : "C_PROJECTISSUE_ID"
  ADEMPIERE_C_PROJECTISSUEMA }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_PROJECTISSUE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_C_PROJECTISSUE }o--o| ADEMPIERE_C_PROJECTISSUE : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PROJECTISSUEMA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_PROJECTISSUEMA](../../target/silver/tables/adempiere__c_projectissuema.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PROJECTISSUE_ID` | `ADEMPIERE__C_PROJECTISSUEMA.C_PROJECTISSUE_ID` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__C_PROJECTISSUEMA.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PROJECTISSUEMA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PROJECTISSUEMA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PROJECTISSUEMA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PROJECTISSUEMA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PROJECTISSUEMA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PROJECTISSUEMA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PROJECTISSUEMA.UPDATEDBY` |  |  |
| `MOVEMENTQTY` | `ADEMPIERE__C_PROJECTISSUEMA.MOVEMENTQTY` |  |  |
| `C_PROJECTISSUEMA_UU` | `ADEMPIERE__C_PROJECTISSUEMA.C_PROJECTISSUEMA_UU` |  |  |

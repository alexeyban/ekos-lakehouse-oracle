---
title: "ADEMPIERE.AD_STYLELINE"
order: 260
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dd6091
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_STYLELINE

<!-- ekos:manual id="source-adempiere.ad_styleline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_STYLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_STYLE.AD_STYLE_ID](../../source/tables/adempiere.ad_style.md) |  |  |  |
| 4 | `AD_STYLELINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_STYLELINE_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `INLINESTYLE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `THEME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_STYLE](../../source/tables/adempiere.ad_style.md) | AD_STYLE_ID → AD_STYLE_ID | ADSTYLE_ADSTYLELINE |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADSTYLELINE |

```mermaid
erDiagram
  ADEMPIERE_AD_STYLELINE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_STYLE_ID FK
    NUMBER AD_STYLELINE_ID PK
    VARCHAR2 AD_STYLELINE_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DISPLAYLOGIC
    VARCHAR2 INLINESTYLE
    CHAR ISACTIVE
    NUMBER LINE
    VARCHAR2 THEME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_STYLE {
    NUMBER AD_STYLE_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_STYLELINE }o--|| ADEMPIERE_AD_STYLE : "AD_STYLE_ID"
  ADEMPIERE_AD_STYLELINE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_STYLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_STYLELINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_STYLELINE](../../target/silver/tables/adempiere__ad_styleline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_STYLELINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_STYLELINE.AD_ORG_ID` |  |  |
| `AD_STYLE_ID` | `ADEMPIERE__AD_STYLELINE.AD_STYLE_ID` |  |  |
| `AD_STYLELINE_ID` | `ADEMPIERE__AD_STYLELINE.AD_STYLELINE_ID` |  |  |
| `AD_STYLELINE_UU` | `ADEMPIERE__AD_STYLELINE.AD_STYLELINE_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_STYLELINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_STYLELINE.CREATEDBY` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_STYLELINE.DISPLAYLOGIC` |  |  |
| `INLINESTYLE` | `ADEMPIERE__AD_STYLELINE.INLINESTYLE` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_STYLELINE.ISACTIVE` |  |  |
| `LINE` | `ADEMPIERE__AD_STYLELINE.LINE` |  |  |
| `THEME` | `ADEMPIERE__AD_STYLELINE.THEME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_STYLELINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_STYLELINE.UPDATEDBY` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_STYLELINE.ENTITYTYPE` |  |  |

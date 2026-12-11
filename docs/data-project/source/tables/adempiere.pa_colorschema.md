---
title: "ADEMPIERE.PA_COLORSCHEMA"
order: 831
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f9c80f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_COLORSCHEMA

<!-- ekos:manual id="source-adempiere.pa_colorschema" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_COLORSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `MARK1PERCENT` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_PRINTCOLOR1_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 13 | `MARK2PERCENT` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `AD_PRINTCOLOR2_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 15 | `MARK3PERCENT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 16 | `AD_PRINTCOLOR3_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 17 | `MARK4PERCENT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 18 | `AD_PRINTCOLOR4_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 19 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 20 | `PA_COLORSCHEMA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR1_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR1_PACOLORSCHEMA |
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR2_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR2_PACOLORSCHEMA |
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR3_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR3_PACOLORSCHEMA |
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR4_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR4_PACOLORSCHEMA |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_PACOLORSCHEMA |
| ← referenced by | [ADEMPIERE.PA_GOAL](../../source/tables/adempiere.pa_goal.md) | PA_COLORSCHEMA_ID → PA_COLORSCHEMA_ID | PACOLORSCHEMA_PAGOAL |

```mermaid
erDiagram
  ADEMPIERE_PA_COLORSCHEMA {
    NUMBER PA_COLORSCHEMA_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER MARK1PERCENT
    NUMBER AD_PRINTCOLOR1_ID FK
    NUMBER MARK2PERCENT
    NUMBER AD_PRINTCOLOR2_ID FK
    NUMBER MARK3PERCENT
    NUMBER AD_PRINTCOLOR3_ID FK
    NUMBER MARK4PERCENT
    NUMBER AD_PRINTCOLOR4_ID FK
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 PA_COLORSCHEMA_UU
  }
  ADEMPIERE_AD_PRINTCOLOR {
    NUMBER AD_PRINTCOLOR_ID PK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_PA_GOAL {
    NUMBER PA_GOAL_ID PK
    NUMBER AD_USER_ID FK
    NUMBER PA_COLORSCHEMA_ID FK
    NUMBER PA_GOALPARENT_ID FK
    NUMBER PA_MEASURE_ID FK
    NUMBER AD_ROLE_ID FK
  }
  ADEMPIERE_PA_COLORSCHEMA }o--|| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR1_ID"
  ADEMPIERE_PA_COLORSCHEMA }o--|| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR2_ID"
  ADEMPIERE_PA_COLORSCHEMA }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR3_ID"
  ADEMPIERE_PA_COLORSCHEMA }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR4_ID"
  ADEMPIERE_PA_COLORSCHEMA }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_PA_GOAL }o--|| ADEMPIERE_PA_COLORSCHEMA : "PA_COLORSCHEMA_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_PA_GOAL : "PA_GOALPARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_COLORSCHEMA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_COLORSCHEMA](../../target/silver/tables/adempiere__pa_colorschema.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_COLORSCHEMA_ID` | `ADEMPIERE__PA_COLORSCHEMA.PA_COLORSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_COLORSCHEMA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_COLORSCHEMA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_COLORSCHEMA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_COLORSCHEMA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_COLORSCHEMA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_COLORSCHEMA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_COLORSCHEMA.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_COLORSCHEMA.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_COLORSCHEMA.DESCRIPTION` |  |  |
| `MARK1PERCENT` | `ADEMPIERE__PA_COLORSCHEMA.MARK1PERCENT` |  |  |
| `AD_PRINTCOLOR1_ID` | `ADEMPIERE__PA_COLORSCHEMA.AD_PRINTCOLOR1_ID` |  |  |
| `MARK2PERCENT` | `ADEMPIERE__PA_COLORSCHEMA.MARK2PERCENT` |  |  |
| `AD_PRINTCOLOR2_ID` | `ADEMPIERE__PA_COLORSCHEMA.AD_PRINTCOLOR2_ID` |  |  |
| `MARK3PERCENT` | `ADEMPIERE__PA_COLORSCHEMA.MARK3PERCENT` |  |  |
| `AD_PRINTCOLOR3_ID` | `ADEMPIERE__PA_COLORSCHEMA.AD_PRINTCOLOR3_ID` |  |  |
| `MARK4PERCENT` | `ADEMPIERE__PA_COLORSCHEMA.MARK4PERCENT` |  |  |
| `AD_PRINTCOLOR4_ID` | `ADEMPIERE__PA_COLORSCHEMA.AD_PRINTCOLOR4_ID` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__PA_COLORSCHEMA.ENTITYTYPE` |  |  |
| `PA_COLORSCHEMA_UU` | `ADEMPIERE__PA_COLORSCHEMA.PA_COLORSCHEMA_UU` |  |  |

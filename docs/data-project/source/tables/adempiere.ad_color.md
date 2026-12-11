---
title: "ADEMPIERE.AD_COLOR"
order: 122
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0575b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_COLOR

<!-- ekos:manual id="source-adempiere.ad_color" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_COLOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `COLORTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  | Normal - Gradient - Line - Picture |
| 12 | `RED` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `GREEN` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `BLUE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `ALPHA` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `AD_IMAGE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_IMAGE.AD_IMAGE_ID](../../source/tables/adempiere.ad_image.md) |  |  |  |
| 17 | `IMAGEALPHA` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 18 | `RED_1` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 19 | `GREEN_1` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 20 | `BLUE_1` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 21 | `ALPHA_1` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 22 | `LINEWIDTH` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 23 | `LINEDISTANCE` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 24 | `STARTPOINT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 25 | `REPEATDISTANCE` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 26 | `AD_COLOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | AD_IMAGE_ID → AD_IMAGE_ID | ADIMAGE_ADCOLOR |
| ← referenced by | [ADEMPIERE.AD_COLOR_TRL](../../source/tables/adempiere.ad_color_trl.md) | AD_COLOR_ID → AD_COLOR_ID | ADCOLOR_ADCOLORTRL |
| ← referenced by | [ADEMPIERE.AD_DESKTOP](../../source/tables/adempiere.ad_desktop.md) | AD_COLOR_ID → AD_COLOR_ID | ADCOLOR_ADDESKTOP |
| ← referenced by | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_COLOR_ID → AD_COLOR_ID | ADCOLOR_ADWINDOW |
| ← referenced by | [ADEMPIERE.AD_WORKBENCH](../../source/tables/adempiere.ad_workbench.md) | AD_COLOR_ID → AD_COLOR_ID | ADCOLOR_ADWORKBENCH |

```mermaid
erDiagram
  ADEMPIERE_AD_COLOR {
    NUMBER AD_COLOR_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    CHAR ISDEFAULT
    CHAR COLORTYPE "Normal - Gradient - Line - Picture"
    NUMBER RED
    NUMBER GREEN
    NUMBER BLUE
    NUMBER ALPHA
    NUMBER AD_IMAGE_ID FK
    NUMBER IMAGEALPHA
    NUMBER RED_1
    NUMBER GREEN_1
    NUMBER BLUE_1
    NUMBER ALPHA_1
    NUMBER LINEWIDTH
    NUMBER LINEDISTANCE
    NUMBER STARTPOINT
    NUMBER REPEATDISTANCE
    VARCHAR2 AD_COLOR_UU
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_COLOR_TRL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_COLOR_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_DESKTOP {
    NUMBER AD_DESKTOP_ID PK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_WORKBENCH {
    NUMBER AD_WORKBENCH_ID PK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_COLOR }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_COLOR : "AD_COLOR_ID"
  ADEMPIERE_AD_DESKTOP }o--o| ADEMPIERE_AD_COLOR : "AD_COLOR_ID"
  ADEMPIERE_AD_DESKTOP }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_WINDOW }o--o| ADEMPIERE_AD_COLOR : "AD_COLOR_ID"
  ADEMPIERE_AD_WINDOW }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_WORKBENCH }o--o| ADEMPIERE_AD_COLOR : "AD_COLOR_ID"
  ADEMPIERE_AD_WORKBENCH }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_COLOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_COLOR](../../target/silver/tables/adempiere__ad_color.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_COLOR_ID` | `ADEMPIERE__AD_COLOR.AD_COLOR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_COLOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_COLOR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_COLOR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_COLOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_COLOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_COLOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_COLOR.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_COLOR.NAME` |  |  |
| `ISDEFAULT` | `ADEMPIERE__AD_COLOR.ISDEFAULT` |  |  |
| `COLORTYPE` | `ADEMPIERE__AD_COLOR.COLORTYPE` |  |  |
| `RED` | `ADEMPIERE__AD_COLOR.RED` |  |  |
| `GREEN` | `ADEMPIERE__AD_COLOR.GREEN` |  |  |
| `BLUE` | `ADEMPIERE__AD_COLOR.BLUE` |  |  |
| `ALPHA` | `ADEMPIERE__AD_COLOR.ALPHA` |  |  |
| `AD_IMAGE_ID` | `ADEMPIERE__AD_COLOR.AD_IMAGE_ID` |  |  |
| `IMAGEALPHA` | `ADEMPIERE__AD_COLOR.IMAGEALPHA` |  |  |
| `RED_1` | `ADEMPIERE__AD_COLOR.RED_1` |  |  |
| `GREEN_1` | `ADEMPIERE__AD_COLOR.GREEN_1` |  |  |
| `BLUE_1` | `ADEMPIERE__AD_COLOR.BLUE_1` |  |  |
| `ALPHA_1` | `ADEMPIERE__AD_COLOR.ALPHA_1` |  |  |
| `LINEWIDTH` | `ADEMPIERE__AD_COLOR.LINEWIDTH` |  |  |
| `LINEDISTANCE` | `ADEMPIERE__AD_COLOR.LINEDISTANCE` |  |  |
| `STARTPOINT` | `ADEMPIERE__AD_COLOR.STARTPOINT` |  |  |
| `REPEATDISTANCE` | `ADEMPIERE__AD_COLOR.REPEATDISTANCE` |  |  |
| `AD_COLOR_UU` | `ADEMPIERE__AD_COLOR.AD_COLOR_UU` |  |  |

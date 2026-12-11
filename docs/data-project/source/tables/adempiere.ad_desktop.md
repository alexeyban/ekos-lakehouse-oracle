---
title: "ADEMPIERE.AD_DESKTOP"
order: 131
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.43a7e2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_DESKTOP

<!-- ekos:manual id="source-adempiere.ad_desktop" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_DESKTOP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_IMAGE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_IMAGE.AD_IMAGE_ID](../../source/tables/adempiere.ad_image.md) |  |  |  |
| 13 | `AD_COLOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_COLOR.AD_COLOR_ID](../../source/tables/adempiere.ad_color.md) |  |  |  |
| 14 | `AD_DESKTOP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLOR](../../source/tables/adempiere.ad_color.md) | AD_COLOR_ID → AD_COLOR_ID | ADCOLOR_ADDESKTOP |
| → references | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | AD_IMAGE_ID → AD_IMAGE_ID | ADIMAGE_ADDESKTOP |
| ← referenced by | [ADEMPIERE.AD_DESKTOPWORKBENCH](../../source/tables/adempiere.ad_desktopworkbench.md) | AD_DESKTOP_ID → AD_DESKTOP_ID | ADDESKTOP_ADDESKTOPWB |
| ← referenced by | [ADEMPIERE.AD_DESKTOP_TRL](../../source/tables/adempiere.ad_desktop_trl.md) | AD_DESKTOP_ID → AD_DESKTOP_ID | ADDESKTOP_ADDESKTOPTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_DESKTOP {
    NUMBER AD_DESKTOP_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
    VARCHAR2 AD_DESKTOP_UU
  }
  ADEMPIERE_AD_COLOR {
    NUMBER AD_COLOR_ID PK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_DESKTOPWORKBENCH {
    NUMBER AD_DESKTOPWORKBENCH_ID PK
    NUMBER AD_WORKBENCH_ID FK
    NUMBER AD_DESKTOP_ID FK
  }
  ADEMPIERE_AD_DESKTOP_TRL {
    NUMBER AD_DESKTOP_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_AD_DESKTOP }o--o| ADEMPIERE_AD_COLOR : "AD_COLOR_ID"
  ADEMPIERE_AD_DESKTOP }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_COLOR }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_DESKTOPWORKBENCH }o--|| ADEMPIERE_AD_DESKTOP : "AD_DESKTOP_ID"
  ADEMPIERE_AD_DESKTOP_TRL }o--|| ADEMPIERE_AD_DESKTOP : "AD_DESKTOP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_DESKTOP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_DESKTOP](../../target/silver/tables/adempiere__ad_desktop.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_DESKTOP_ID` | `ADEMPIERE__AD_DESKTOP.AD_DESKTOP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_DESKTOP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_DESKTOP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_DESKTOP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_DESKTOP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_DESKTOP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_DESKTOP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_DESKTOP.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_DESKTOP.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_DESKTOP.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_DESKTOP.HELP` |  |  |
| `AD_IMAGE_ID` | `ADEMPIERE__AD_DESKTOP.AD_IMAGE_ID` |  |  |
| `AD_COLOR_ID` | `ADEMPIERE__AD_DESKTOP.AD_COLOR_ID` |  |  |
| `AD_DESKTOP_UU` | `ADEMPIERE__AD_DESKTOP.AD_DESKTOP_UU` |  |  |

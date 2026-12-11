---
title: "ADEMPIERE.AD_DESKTOPWORKBENCH"
order: 132
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f842d6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_DESKTOPWORKBENCH

<!-- ekos:manual id="source-adempiere.ad_desktopworkbench" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_DESKTOPWORKBENCH_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WORKBENCH_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WORKBENCH.AD_WORKBENCH_ID](../../source/tables/adempiere.ad_workbench.md) |  |  |  |
| 10 | `AD_DESKTOP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_DESKTOP.AD_DESKTOP_ID](../../source/tables/adempiere.ad_desktop.md) |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_DESKTOPWORKBENCH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_DESKTOP](../../source/tables/adempiere.ad_desktop.md) | AD_DESKTOP_ID → AD_DESKTOP_ID | ADDESKTOP_ADDESKTOPWB |
| → references | [ADEMPIERE.AD_WORKBENCH](../../source/tables/adempiere.ad_workbench.md) | AD_WORKBENCH_ID → AD_WORKBENCH_ID | ADWORKBENCH_ADDESKTOPWB |

```mermaid
erDiagram
  ADEMPIERE_AD_DESKTOPWORKBENCH {
    NUMBER AD_DESKTOPWORKBENCH_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WORKBENCH_ID FK
    NUMBER AD_DESKTOP_ID FK
    NUMBER SEQNO
    VARCHAR2 AD_DESKTOPWORKBENCH_UU
  }
  ADEMPIERE_AD_DESKTOP {
    NUMBER AD_DESKTOP_ID PK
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
  ADEMPIERE_AD_DESKTOPWORKBENCH }o--|| ADEMPIERE_AD_DESKTOP : "AD_DESKTOP_ID"
  ADEMPIERE_AD_DESKTOPWORKBENCH }o--|| ADEMPIERE_AD_WORKBENCH : "AD_WORKBENCH_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_DESKTOPWORKBENCH` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_DESKTOPWORKBENCH](../../target/silver/tables/adempiere__ad_desktopworkbench.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_DESKTOPWORKBENCH_ID` | `ADEMPIERE__AD_DESKTOPWORKBENCH.AD_DESKTOPWORKBENCH_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_DESKTOPWORKBENCH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_DESKTOPWORKBENCH.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_DESKTOPWORKBENCH.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_DESKTOPWORKBENCH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_DESKTOPWORKBENCH.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_DESKTOPWORKBENCH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_DESKTOPWORKBENCH.UPDATEDBY` |  |  |
| `AD_WORKBENCH_ID` | `ADEMPIERE__AD_DESKTOPWORKBENCH.AD_WORKBENCH_ID` |  |  |
| `AD_DESKTOP_ID` | `ADEMPIERE__AD_DESKTOPWORKBENCH.AD_DESKTOP_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_DESKTOPWORKBENCH.SEQNO` |  |  |
| `AD_DESKTOPWORKBENCH_UU` | `ADEMPIERE__AD_DESKTOPWORKBENCH.AD_DESKTOPWORKBENCH_UU` |  |  |

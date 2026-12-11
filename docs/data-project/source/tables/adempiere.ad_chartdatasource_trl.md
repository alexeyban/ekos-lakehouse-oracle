---
title: "ADEMPIERE.AD_CHARTDATASOURCE_TRL"
order: 117
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7da125
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_CHARTDATASOURCE_TRL

<!-- ekos:manual id="source-adempiere.ad_chartdatasource_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_CHARTDATASOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_CHARTDATASOURCE.AD_CHARTDATASOURCE_ID](../../source/tables/adempiere.ad_chartdatasource.md) |  |  |  |
| 3 | `AD_CHARTDATASOURCE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 4 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CHARTDATASOURCE](../../source/tables/adempiere.ad_chartdatasource.md) | AD_CHARTDATASOURCE_ID → AD_CHARTDATASOURCE_ID | ADCHARTDATASOURCEADCHARTDATAS |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADCHARTDATASOURCETR |

```mermaid
erDiagram
  ADEMPIERE_AD_CHARTDATASOURCE_TRL {
    NUMBER AD_CLIENT_ID
    NUMBER AD_CHARTDATASOURCE_ID PK,FK
    VARCHAR2 AD_CHARTDATASOURCE_TRL_UU
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_CHARTDATASOURCE {
    NUMBER AD_CHARTDATASOURCE_ID PK
    NUMBER AD_CHART_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_CHARTDATASOURCE_TRL }o--|| ADEMPIERE_AD_CHARTDATASOURCE : "AD_CHARTDATASOURCE_ID"
  ADEMPIERE_AD_CHARTDATASOURCE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_CHARTDATASOURCE_TRL](../../target/silver/tables/adempiere__ad_chartdatasource_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.AD_CLIENT_ID` |  |  |
| `AD_CHARTDATASOURCE_ID` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.AD_CHARTDATASOURCE_ID` |  |  |
| `AD_CHARTDATASOURCE_TRL_UU` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.AD_CHARTDATASOURCE_TRL_UU` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_CHARTDATASOURCE_TRL.UPDATEDBY` |  |  |

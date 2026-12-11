---
title: "ADEMPIERE.ASP_FIELD"
order: 345
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a3962d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_FIELD

<!-- ekos:manual id="source-adempiere.asp_field" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_FIELD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_FIELD.AD_FIELD_ID](../../source/tables/adempiere.ad_field.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `ASP_STATUS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ASP_FIELD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 11 | `ASP_TAB_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.ASP_TAB.ASP_TAB_ID](../../source/tables/adempiere.asp_tab.md) |  |  |  |
| 12 | `ASP_FIELD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_FIELD](../../source/tables/adempiere.ad_field.md) | AD_FIELD_ID → AD_FIELD_ID | ADFIELD_ASPFIELD |
| → references | [ADEMPIERE.ASP_TAB](../../source/tables/adempiere.asp_tab.md) | ASP_TAB_ID → ASP_TAB_ID | ASPTAB_ASPFIELD |

```mermaid
erDiagram
  ADEMPIERE_ASP_FIELD {
    NUMBER AD_CLIENT_ID
    NUMBER AD_FIELD_ID FK
    NUMBER AD_ORG_ID
    CHAR ASP_STATUS
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER ASP_FIELD_ID PK
    NUMBER ASP_TAB_ID FK
    VARCHAR2 ASP_FIELD_UU
  }
  ADEMPIERE_AD_FIELD {
    NUMBER AD_FIELD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER INCLUDED_TAB_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_CHART_ID FK
  }
  ADEMPIERE_ASP_TAB {
    NUMBER AD_TAB_ID FK
    NUMBER ASP_TAB_ID PK
    NUMBER ASP_WINDOW_ID FK
  }
  ADEMPIERE_ASP_FIELD }o--|| ADEMPIERE_AD_FIELD : "AD_FIELD_ID"
  ADEMPIERE_ASP_FIELD }o--o| ADEMPIERE_ASP_TAB : "ASP_TAB_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_FIELD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_FIELD](../../target/silver/tables/adempiere__asp_field.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_FIELD.AD_CLIENT_ID` |  |  |
| `AD_FIELD_ID` | `ADEMPIERE__ASP_FIELD.AD_FIELD_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_FIELD.AD_ORG_ID` |  |  |
| `ASP_STATUS` | `ADEMPIERE__ASP_FIELD.ASP_STATUS` |  |  |
| `CREATED` | `ADEMPIERE__ASP_FIELD.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_FIELD.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_FIELD.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_FIELD.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_FIELD.UPDATEDBY` |  |  |
| `ASP_FIELD_ID` | `ADEMPIERE__ASP_FIELD.ASP_FIELD_ID` |  |  |
| `ASP_TAB_ID` | `ADEMPIERE__ASP_FIELD.ASP_TAB_ID` |  |  |
| `ASP_FIELD_UU` | `ADEMPIERE__ASP_FIELD.ASP_FIELD_UU` |  |  |

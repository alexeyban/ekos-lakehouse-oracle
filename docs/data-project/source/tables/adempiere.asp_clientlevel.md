---
title: "ADEMPIERE.ASP_CLIENTLEVEL"
order: 344
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1f97a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_CLIENTLEVEL

<!-- ekos:manual id="source-adempiere.asp_clientlevel" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `ASP_CLIENTLEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `ASP_LEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.ASP_LEVEL.ASP_LEVEL_ID](../../source/tables/adempiere.asp_level.md) |  |  |  |
| 5 | `ASP_MODULE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.ASP_MODULE.ASP_MODULE_ID](../../source/tables/adempiere.asp_module.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ASP_CLIENTLEVEL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.ASP_LEVEL](../../source/tables/adempiere.asp_level.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPCLIENTLEVEL |
| → references | [ADEMPIERE.ASP_MODULE](../../source/tables/adempiere.asp_module.md) | ASP_MODULE_ID → ASP_MODULE_ID | ASPMODULE_ASPCLIENTLEVEL |

```mermaid
erDiagram
  ADEMPIERE_ASP_CLIENTLEVEL {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER ASP_CLIENTLEVEL_ID PK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_MODULE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 HELP
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 ASP_CLIENTLEVEL_UU
  }
  ADEMPIERE_ASP_LEVEL {
    NUMBER ASP_LEVEL_ID PK
    NUMBER ASP_MODULE_ID FK
  }
  ADEMPIERE_ASP_MODULE {
    NUMBER ASP_MODULE_ID PK
  }
  ADEMPIERE_ASP_CLIENTLEVEL }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_CLIENTLEVEL }o--|| ADEMPIERE_ASP_MODULE : "ASP_MODULE_ID"
  ADEMPIERE_ASP_LEVEL }o--|| ADEMPIERE_ASP_MODULE : "ASP_MODULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_CLIENTLEVEL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_CLIENTLEVEL](../../target/silver/tables/adempiere__asp_clientlevel.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_CLIENTLEVEL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_CLIENTLEVEL.AD_ORG_ID` |  |  |
| `ASP_CLIENTLEVEL_ID` | `ADEMPIERE__ASP_CLIENTLEVEL.ASP_CLIENTLEVEL_ID` |  |  |
| `ASP_LEVEL_ID` | `ADEMPIERE__ASP_CLIENTLEVEL.ASP_LEVEL_ID` |  |  |
| `ASP_MODULE_ID` | `ADEMPIERE__ASP_CLIENTLEVEL.ASP_MODULE_ID` |  |  |
| `CREATED` | `ADEMPIERE__ASP_CLIENTLEVEL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_CLIENTLEVEL.CREATEDBY` |  |  |
| `HELP` | `ADEMPIERE__ASP_CLIENTLEVEL.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_CLIENTLEVEL.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_CLIENTLEVEL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_CLIENTLEVEL.UPDATEDBY` |  |  |
| `ASP_CLIENTLEVEL_UU` | `ADEMPIERE__ASP_CLIENTLEVEL.ASP_CLIENTLEVEL_UU` |  |  |

---
title: "ADEMPIERE.ASP_MODULE"
order: 348
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4645d5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_MODULE

<!-- ekos:manual id="source-adempiere.asp_module" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `ASP_MODULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ASP_MODULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.ASP_CLIENTLEVEL](../../source/tables/adempiere.asp_clientlevel.md) | ASP_MODULE_ID → ASP_MODULE_ID | ASPMODULE_ASPCLIENTLEVEL |
| ← referenced by | [ADEMPIERE.ASP_LEVEL](../../source/tables/adempiere.asp_level.md) | ASP_MODULE_ID → ASP_MODULE_ID | ASPMODULE_ASPLEVEL |

```mermaid
erDiagram
  ADEMPIERE_ASP_MODULE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER ASP_MODULE_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 ASP_MODULE_UU
  }
  ADEMPIERE_ASP_CLIENTLEVEL {
    NUMBER ASP_CLIENTLEVEL_ID PK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_MODULE_ID FK
  }
  ADEMPIERE_ASP_LEVEL {
    NUMBER ASP_LEVEL_ID PK
    NUMBER ASP_MODULE_ID FK
  }
  ADEMPIERE_ASP_CLIENTLEVEL }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_ASP_CLIENTLEVEL }o--|| ADEMPIERE_ASP_MODULE : "ASP_MODULE_ID"
  ADEMPIERE_ASP_LEVEL }o--|| ADEMPIERE_ASP_MODULE : "ASP_MODULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_MODULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_MODULE](../../target/silver/tables/adempiere__asp_module.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_MODULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_MODULE.AD_ORG_ID` |  |  |
| `ASP_MODULE_ID` | `ADEMPIERE__ASP_MODULE.ASP_MODULE_ID` |  |  |
| `CREATED` | `ADEMPIERE__ASP_MODULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_MODULE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__ASP_MODULE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__ASP_MODULE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_MODULE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__ASP_MODULE.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_MODULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_MODULE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__ASP_MODULE.VALUE` |  |  |
| `ASP_MODULE_UU` | `ADEMPIERE__ASP_MODULE.ASP_MODULE_UU` |  |  |

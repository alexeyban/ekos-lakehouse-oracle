---
title: "ADEMPIERE.CM_BROADCASTSERVER"
order: 417
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8e6a6a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_BROADCASTSERVER

<!-- ekos:manual id="source-adempiere.cm_broadcastserver" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_BROADCASTSERVER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `IP_ADDRESS` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  | postaladdress |  |
| 13 | `LASTSYNCHRONIZED` | `DATE` | null |  |  |  |  |  |  |
| 14 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 15 | `CM_BROADCASTSERVER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMBROADCASTSERVER |

```mermaid
erDiagram
  ADEMPIERE_CM_BROADCASTSERVER {
    NUMBER CM_BROADCASTSERVER_ID PK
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
    VARCHAR2 IP_ADDRESS
    DATE LASTSYNCHRONIZED
    NUMBER CM_WEBPROJECT_ID FK
    VARCHAR2 CM_BROADCASTSERVER_UU
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_CM_BROADCASTSERVER }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_BROADCASTSERVER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_BROADCASTSERVER](../../target/silver/tables/adempiere__cm_broadcastserver.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_BROADCASTSERVER_ID` | `ADEMPIERE__CM_BROADCASTSERVER.CM_BROADCASTSERVER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_BROADCASTSERVER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_BROADCASTSERVER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_BROADCASTSERVER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_BROADCASTSERVER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_BROADCASTSERVER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_BROADCASTSERVER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_BROADCASTSERVER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_BROADCASTSERVER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_BROADCASTSERVER.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_BROADCASTSERVER.HELP` |  |  |
| `IP_ADDRESS` | `ADEMPIERE__CM_BROADCASTSERVER.IP_ADDRESS` |  |  |
| `LASTSYNCHRONIZED` | `ADEMPIERE__CM_BROADCASTSERVER.LASTSYNCHRONIZED` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_BROADCASTSERVER.CM_WEBPROJECT_ID` |  |  |
| `CM_BROADCASTSERVER_UU` | `ADEMPIERE__CM_BROADCASTSERVER.CM_BROADCASTSERVER_UU` |  |  |

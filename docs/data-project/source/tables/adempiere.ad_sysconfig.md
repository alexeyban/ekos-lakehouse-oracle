---
title: "ADEMPIERE.AD_SYSCONFIG"
order: 261
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.41d41b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SYSCONFIG

<!-- ekos:manual id="source-adempiere.ad_sysconfig" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_SYSCONFIG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(50 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `VALUE` | `VARCHAR2(4000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 13 | `CONFIGURATIONLEVEL` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `AD_SYSCONFIG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADSYSCONFIG |

```mermaid
erDiagram
  ADEMPIERE_AD_SYSCONFIG {
    NUMBER AD_SYSCONFIG_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    DATE UPDATED
    NUMBER CREATEDBY
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 VALUE
    VARCHAR2 DESCRIPTION
    VARCHAR2 ENTITYTYPE FK
    CHAR CONFIGURATIONLEVEL
    VARCHAR2 AD_SYSCONFIG_UU
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_SYSCONFIG }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SYSCONFIG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_SYSCONFIG](../../target/silver/tables/adempiere__ad_sysconfig.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_SYSCONFIG_ID` | `ADEMPIERE__AD_SYSCONFIG.AD_SYSCONFIG_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SYSCONFIG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SYSCONFIG.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_SYSCONFIG.CREATED` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SYSCONFIG.UPDATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SYSCONFIG.CREATEDBY` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SYSCONFIG.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SYSCONFIG.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_SYSCONFIG.NAME` |  |  |
| `VALUE` | `ADEMPIERE__AD_SYSCONFIG.VALUE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_SYSCONFIG.DESCRIPTION` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_SYSCONFIG.ENTITYTYPE` |  |  |
| `CONFIGURATIONLEVEL` | `ADEMPIERE__AD_SYSCONFIG.CONFIGURATIONLEVEL` |  |  |
| `AD_SYSCONFIG_UU` | `ADEMPIERE__AD_SYSCONFIG.AD_SYSCONFIG_UU` |  |  |

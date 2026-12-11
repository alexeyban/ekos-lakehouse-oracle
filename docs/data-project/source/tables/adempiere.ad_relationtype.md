---
title: "ADEMPIERE.AD_RELATIONTYPE"
order: 233
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3fd906
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_RELATIONTYPE

<!-- ekos:manual id="source-adempiere.ad_relationtype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_REFERENCE_SOURCE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 4 | `AD_REFERENCE_TARGET_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 5 | `AD_RELATIONTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISDIRECTED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ROLE_SOURCE` | `VARCHAR2(50 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `ROLE_TARGET` | `VARCHAR2(50 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `TYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `AD_RELATIONTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | null | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_SOURCE_ID → AD_REFERENCE_ID | ADREFERENCESOURCE_ADRELATIONTY |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_TARGET_ID → AD_REFERENCE_ID | ADREFERENCETARGET_ADRELATIONTY |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADRELATIONTYPE |

```mermaid
erDiagram
  ADEMPIERE_AD_RELATIONTYPE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_REFERENCE_SOURCE_ID FK
    NUMBER AD_REFERENCE_TARGET_ID FK
    NUMBER AD_RELATIONTYPE_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISDIRECTED
    VARCHAR2 NAME
    VARCHAR2 ROLE_SOURCE
    VARCHAR2 ROLE_TARGET
    CHAR TYPE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_RELATIONTYPE_UU
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_RELATIONTYPE }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_SOURCE_ID"
  ADEMPIERE_AD_RELATIONTYPE }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_TARGET_ID"
  ADEMPIERE_AD_RELATIONTYPE }o--o| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_REFERENCE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_RELATIONTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_RELATIONTYPE](../../target/silver/tables/adempiere__ad_relationtype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_RELATIONTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_RELATIONTYPE.AD_ORG_ID` |  |  |
| `AD_REFERENCE_SOURCE_ID` | `ADEMPIERE__AD_RELATIONTYPE.AD_REFERENCE_SOURCE_ID` |  |  |
| `AD_REFERENCE_TARGET_ID` | `ADEMPIERE__AD_RELATIONTYPE.AD_REFERENCE_TARGET_ID` |  |  |
| `AD_RELATIONTYPE_ID` | `ADEMPIERE__AD_RELATIONTYPE.AD_RELATIONTYPE_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_RELATIONTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_RELATIONTYPE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_RELATIONTYPE.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_RELATIONTYPE.ISACTIVE` |  |  |
| `ISDIRECTED` | `ADEMPIERE__AD_RELATIONTYPE.ISDIRECTED` |  |  |
| `NAME` | `ADEMPIERE__AD_RELATIONTYPE.NAME` |  |  |
| `ROLE_SOURCE` | `ADEMPIERE__AD_RELATIONTYPE.ROLE_SOURCE` |  |  |
| `ROLE_TARGET` | `ADEMPIERE__AD_RELATIONTYPE.ROLE_TARGET` |  |  |
| `TYPE` | `ADEMPIERE__AD_RELATIONTYPE.TYPE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_RELATIONTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_RELATIONTYPE.UPDATEDBY` |  |  |
| `AD_RELATIONTYPE_UU` | `ADEMPIERE__AD_RELATIONTYPE.AD_RELATIONTYPE_UU` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_RELATIONTYPE.ENTITYTYPE` |  |  |

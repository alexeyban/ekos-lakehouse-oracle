---
title: "ADEMPIERE.AD_MODIFICATION"
order: 181
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3a7ed6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_MODIFICATION

<!-- ekos:manual id="source-adempiere.ad_modification" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_MODIFICATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 14 | `VERSION` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 15 | `AD_MODIFICATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ADENRITYTYPE_ADMODIFICATION |

```mermaid
erDiagram
  ADEMPIERE_AD_MODIFICATION {
    NUMBER AD_MODIFICATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER SEQNO
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 VERSION
    VARCHAR2 AD_MODIFICATION_UU
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_MODIFICATION }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_MODIFICATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_MODIFICATION](../../target/silver/tables/adempiere__ad_modification.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_MODIFICATION_ID` | `ADEMPIERE__AD_MODIFICATION.AD_MODIFICATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_MODIFICATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_MODIFICATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_MODIFICATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_MODIFICATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_MODIFICATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_MODIFICATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_MODIFICATION.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__AD_MODIFICATION.SEQNO` |  |  |
| `NAME` | `ADEMPIERE__AD_MODIFICATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_MODIFICATION.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_MODIFICATION.HELP` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_MODIFICATION.ENTITYTYPE` |  |  |
| `VERSION` | `ADEMPIERE__AD_MODIFICATION.VERSION` |  |  |
| `AD_MODIFICATION_UU` | `ADEMPIERE__AD_MODIFICATION.AD_MODIFICATION_UU` |  |  |

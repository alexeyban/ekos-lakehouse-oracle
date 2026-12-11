---
title: "ADEMPIERE.AD_HOUSEKEEPING"
order: 148
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.aaf41f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_HOUSEKEEPING

<!-- ekos:manual id="source-adempiere.ad_housekeeping" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_HOUSEKEEPING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 5 | `BACKUPFOLDER` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 9 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISEXPORTXMLBACKUP` | `CHAR(1)` | null |  |  |  |  |  |  |
| 12 | `ISSAVEINHISTORIC` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `LASTDELETED` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `LASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 15 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 18 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 19 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 20 | `WHERECLAUSE` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 21 | `AD_HOUSEKEEPING_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `TABLENAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADHOUSEKEEPING |

```mermaid
erDiagram
  ADEMPIERE_AD_HOUSEKEEPING {
    NUMBER AD_CLIENT_ID
    NUMBER AD_HOUSEKEEPING_ID PK
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    VARCHAR2 BACKUPFOLDER
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISEXPORTXMLBACKUP
    CHAR ISSAVEINHISTORIC
    NUMBER LASTDELETED
    DATE LASTRUN
    VARCHAR2 NAME
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 WHERECLAUSE
    VARCHAR2 AD_HOUSEKEEPING_UU
    VARCHAR2 TABLENAME
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_HOUSEKEEPING }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_HOUSEKEEPING` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_HOUSEKEEPING](../../target/silver/tables/adempiere__ad_housekeeping.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_HOUSEKEEPING.AD_CLIENT_ID` |  |  |
| `AD_HOUSEKEEPING_ID` | `ADEMPIERE__AD_HOUSEKEEPING.AD_HOUSEKEEPING_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_HOUSEKEEPING.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_HOUSEKEEPING.AD_TABLE_ID` |  |  |
| `BACKUPFOLDER` | `ADEMPIERE__AD_HOUSEKEEPING.BACKUPFOLDER` |  |  |
| `CREATED` | `ADEMPIERE__AD_HOUSEKEEPING.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_HOUSEKEEPING.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_HOUSEKEEPING.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_HOUSEKEEPING.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_HOUSEKEEPING.ISACTIVE` |  |  |
| `ISEXPORTXMLBACKUP` | `ADEMPIERE__AD_HOUSEKEEPING.ISEXPORTXMLBACKUP` |  |  |
| `ISSAVEINHISTORIC` | `ADEMPIERE__AD_HOUSEKEEPING.ISSAVEINHISTORIC` |  |  |
| `LASTDELETED` | `ADEMPIERE__AD_HOUSEKEEPING.LASTDELETED` |  |  |
| `LASTRUN` | `ADEMPIERE__AD_HOUSEKEEPING.LASTRUN` |  |  |
| `NAME` | `ADEMPIERE__AD_HOUSEKEEPING.NAME` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_HOUSEKEEPING.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__AD_HOUSEKEEPING.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_HOUSEKEEPING.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__AD_HOUSEKEEPING.VALUE` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__AD_HOUSEKEEPING.WHERECLAUSE` |  |  |
| `AD_HOUSEKEEPING_UU` | `ADEMPIERE__AD_HOUSEKEEPING.AD_HOUSEKEEPING_UU` |  |  |
| `TABLENAME` | `ADEMPIERE__AD_HOUSEKEEPING.TABLENAME` |  |  |

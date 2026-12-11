---
title: "ADEMPIERE.CM_ACCESSPROFILE"
order: 413
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.91ff3a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_ACCESSPROFILE

<!-- ekos:manual id="source-adempiere.cm_accessprofile" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_ACCESSPROFILE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `ISEXCLUDE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `CM_ACCESSPROFILE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.CM_ACCESSCONTAINER](../../source/tables/adempiere.cm_accesscontainer.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMACCCONTAINER |
| ← referenced by | [ADEMPIERE.CM_ACCESSLISTBPGROUP](../../source/tables/adempiere.cm_accesslistbpgroup.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMALBPGROUP |
| ← referenced by | [ADEMPIERE.CM_ACCESSLISTROLE](../../source/tables/adempiere.cm_accesslistrole.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMALISTROLE |
| ← referenced by | [ADEMPIERE.CM_ACCESSMEDIA](../../source/tables/adempiere.cm_accessmedia.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMACCESSMEDIA |
| ← referenced by | [ADEMPIERE.CM_ACCESSNEWSCHANNEL](../../source/tables/adempiere.cm_accessnewschannel.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESPROFILE_CMANEWSCHANNEL |
| ← referenced by | [ADEMPIERE.CM_ACCESSSTAGE](../../source/tables/adempiere.cm_accessstage.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMACCESSSTAGE |

```mermaid
erDiagram
  ADEMPIERE_CM_ACCESSPROFILE {
    NUMBER CM_ACCESSPROFILE_ID PK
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
    CHAR ISEXCLUDE
    VARCHAR2 CM_ACCESSPROFILE_UU
  }
  ADEMPIERE_CM_ACCESSCONTAINER {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_CONTAINER_ID PK,FK
  }
  ADEMPIERE_CM_ACCESSLISTBPGROUP {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER C_BP_GROUP_ID PK,FK
  }
  ADEMPIERE_CM_ACCESSLISTROLE {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
  }
  ADEMPIERE_CM_ACCESSMEDIA {
    NUMBER CM_MEDIA_ID PK,FK
    NUMBER CM_ACCESSPROFILE_ID PK,FK
  }
  ADEMPIERE_CM_ACCESSNEWSCHANNEL {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_NEWSCHANNEL_ID PK,FK
  }
  ADEMPIERE_CM_ACCESSSTAGE {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_CSTAGE_ID PK,FK
  }
  ADEMPIERE_CM_ACCESSCONTAINER }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
  ADEMPIERE_CM_ACCESSLISTBPGROUP }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
  ADEMPIERE_CM_ACCESSLISTROLE }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
  ADEMPIERE_CM_ACCESSMEDIA }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
  ADEMPIERE_CM_ACCESSNEWSCHANNEL }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
  ADEMPIERE_CM_ACCESSSTAGE }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_ACCESSPROFILE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_ACCESSPROFILE](../../target/silver/tables/adempiere__cm_accessprofile.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_ACCESSPROFILE_ID` | `ADEMPIERE__CM_ACCESSPROFILE.CM_ACCESSPROFILE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_ACCESSPROFILE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_ACCESSPROFILE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_ACCESSPROFILE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_ACCESSPROFILE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_ACCESSPROFILE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_ACCESSPROFILE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_ACCESSPROFILE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_ACCESSPROFILE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_ACCESSPROFILE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_ACCESSPROFILE.HELP` |  |  |
| `ISEXCLUDE` | `ADEMPIERE__CM_ACCESSPROFILE.ISEXCLUDE` |  |  |
| `CM_ACCESSPROFILE_UU` | `ADEMPIERE__CM_ACCESSPROFILE.CM_ACCESSPROFILE_UU` |  |  |

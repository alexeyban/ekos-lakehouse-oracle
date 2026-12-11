---
title: "ADEMPIERE.CM_ACCESSSTAGE"
order: 414
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2ede44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_ACCESSSTAGE

<!-- ekos:manual id="source-adempiere.cm_accessstage" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_ACCESSPROFILE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_ACCESSPROFILE.CM_ACCESSPROFILE_ID](../../source/tables/adempiere.cm_accessprofile.md) |  |  |  |
| 2 | `CM_CSTAGE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_CSTAGE.CM_CSTAGE_ID](../../source/tables/adempiere.cm_cstage.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CM_ACCESSSTAGE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_ACCESSPROFILE](../../source/tables/adempiere.cm_accessprofile.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMACCESSSTAGE |
| → references | [ADEMPIERE.CM_CSTAGE](../../source/tables/adempiere.cm_cstage.md) | CM_CSTAGE_ID → CM_CSTAGE_ID | CMCSTAGE_CMACCESSSTAGE |

```mermaid
erDiagram
  ADEMPIERE_CM_ACCESSSTAGE {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_CSTAGE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 CM_ACCESSSTAGE_UU
  }
  ADEMPIERE_CM_ACCESSPROFILE {
    NUMBER CM_ACCESSPROFILE_ID PK
  }
  ADEMPIERE_CM_CSTAGE {
    NUMBER CM_CSTAGE_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CSTAGELINK_ID FK
  }
  ADEMPIERE_CM_ACCESSSTAGE }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
  ADEMPIERE_CM_ACCESSSTAGE }o--|| ADEMPIERE_CM_CSTAGE : "CM_CSTAGE_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_CSTAGE : "CM_CSTAGELINK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_ACCESSSTAGE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_ACCESSSTAGE](../../target/silver/tables/adempiere__cm_accessstage.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_ACCESSPROFILE_ID` | `ADEMPIERE__CM_ACCESSSTAGE.CM_ACCESSPROFILE_ID` |  |  |
| `CM_CSTAGE_ID` | `ADEMPIERE__CM_ACCESSSTAGE.CM_CSTAGE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_ACCESSSTAGE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_ACCESSSTAGE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_ACCESSSTAGE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_ACCESSSTAGE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_ACCESSSTAGE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_ACCESSSTAGE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_ACCESSSTAGE.UPDATEDBY` |  |  |
| `CM_ACCESSSTAGE_UU` | `ADEMPIERE__CM_ACCESSSTAGE.CM_ACCESSSTAGE_UU` |  |  |

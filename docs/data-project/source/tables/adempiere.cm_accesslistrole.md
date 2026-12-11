---
title: "ADEMPIERE.CM_ACCESSLISTROLE"
order: 410
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bba937
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_ACCESSLISTROLE

<!-- ekos:manual id="source-adempiere.cm_accesslistrole" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_ACCESSPROFILE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_ACCESSPROFILE.CM_ACCESSPROFILE_ID](../../source/tables/adempiere.cm_accessprofile.md) |  |  |  |
| 2 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CM_ACCESSLISTROLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_CMALISTROLE |
| → references | [ADEMPIERE.CM_ACCESSPROFILE](../../source/tables/adempiere.cm_accessprofile.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMALISTROLE |

```mermaid
erDiagram
  ADEMPIERE_CM_ACCESSLISTROLE {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 CM_ACCESSLISTROLE_UU
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
  }
  ADEMPIERE_CM_ACCESSPROFILE {
    NUMBER CM_ACCESSPROFILE_ID PK
  }
  ADEMPIERE_CM_ACCESSLISTROLE }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_CM_ACCESSLISTROLE }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_ACCESSLISTROLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_ACCESSLISTROLE](../../target/silver/tables/adempiere__cm_accesslistrole.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_ACCESSPROFILE_ID` | `ADEMPIERE__CM_ACCESSLISTROLE.CM_ACCESSPROFILE_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__CM_ACCESSLISTROLE.AD_ROLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_ACCESSLISTROLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_ACCESSLISTROLE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_ACCESSLISTROLE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_ACCESSLISTROLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_ACCESSLISTROLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_ACCESSLISTROLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_ACCESSLISTROLE.UPDATEDBY` |  |  |
| `CM_ACCESSLISTROLE_UU` | `ADEMPIERE__CM_ACCESSLISTROLE.CM_ACCESSLISTROLE_UU` |  |  |

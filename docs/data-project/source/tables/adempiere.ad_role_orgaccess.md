---
title: "ADEMPIERE.AD_ROLE_ORGACCESS"
order: 244
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e97b27
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ROLE_ORGACCESS

Base For OrgList

<!-- ekos:manual id="source-adempiere.ad_role_orgaccess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISREADONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `AD_ROLE_ORGACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADROLEORGACCESS |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADROLEORGACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_ROLE_ORGACCESS {
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER AD_CLIENT_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISREADONLY
    VARCHAR2 AD_ROLE_ORGACCESS_UU
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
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
  ADEMPIERE_AD_ROLE_ORGACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ROLE_ORGACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ROLE_ORGACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ROLE_ORGACCESS](../../target/silver/tables/adempiere__ad_role_orgaccess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ROLE_ID` | `ADEMPIERE__AD_ROLE_ORGACCESS.AD_ROLE_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ROLE_ORGACCESS.AD_ORG_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ROLE_ORGACCESS.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ROLE_ORGACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ROLE_ORGACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ROLE_ORGACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ROLE_ORGACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ROLE_ORGACCESS.UPDATEDBY` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_ROLE_ORGACCESS.ISREADONLY` |  |  |
| `AD_ROLE_ORGACCESS_UU` | `ADEMPIERE__AD_ROLE_ORGACCESS.AD_ROLE_ORGACCESS_UU` |  |  |

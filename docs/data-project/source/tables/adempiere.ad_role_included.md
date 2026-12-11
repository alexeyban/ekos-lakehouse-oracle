---
title: "ADEMPIERE.AD_ROLE_INCLUDED"
order: 243
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.31752d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ROLE_INCLUDED

<!-- ekos:manual id="source-adempiere.ad_role_included" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `INCLUDED_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `AD_ROLE_INCLUDED_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | AD_ROLE_INCLUDED_PARENT |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | INCLUDED_ROLE_ID → AD_ROLE_ID | AD_ROLE_INCLUDED_ROLE |

```mermaid
erDiagram
  ADEMPIERE_AD_ROLE_INCLUDED {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_ROLE_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER INCLUDED_ROLE_ID PK,FK
    CHAR ISACTIVE
    NUMBER SEQNO
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_ROLE_INCLUDED_UU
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
  ADEMPIERE_AD_ROLE_INCLUDED }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_ROLE_INCLUDED }o--|| ADEMPIERE_AD_ROLE : "INCLUDED_ROLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ROLE_INCLUDED` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ROLE_INCLUDED](../../target/silver/tables/adempiere__ad_role_included.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ROLE_INCLUDED.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ROLE_INCLUDED.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_ROLE_INCLUDED.AD_ROLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_ROLE_INCLUDED.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ROLE_INCLUDED.CREATEDBY` |  |  |
| `INCLUDED_ROLE_ID` | `ADEMPIERE__AD_ROLE_INCLUDED.INCLUDED_ROLE_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ROLE_INCLUDED.ISACTIVE` |  |  |
| `SEQNO` | `ADEMPIERE__AD_ROLE_INCLUDED.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ROLE_INCLUDED.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ROLE_INCLUDED.UPDATEDBY` |  |  |
| `AD_ROLE_INCLUDED_UU` | `ADEMPIERE__AD_ROLE_INCLUDED.AD_ROLE_INCLUDED_UU` |  |  |

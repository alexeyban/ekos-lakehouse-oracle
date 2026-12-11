---
title: "ADEMPIERE.ASP_REF_LIST"
order: 351
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a31536
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_REF_LIST

<!-- ekos:manual id="source-adempiere.asp_ref_list" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 4 | `AD_REF_LIST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REF_LIST.AD_REF_LIST_ID](../../source/tables/adempiere.ad_ref_list.md) |  |  |  |
| 5 | `ASP_LEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.ASP_LEVEL.ASP_LEVEL_ID](../../source/tables/adempiere.asp_level.md) |  |  |  |
| 6 | `ASP_REF_LIST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 7 | `ASP_REF_LIST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ASP_STATUS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 9 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_ASPREFLIST |
| → references | [ADEMPIERE.AD_REF_LIST](../../source/tables/adempiere.ad_ref_list.md) | AD_REF_LIST_ID → AD_REF_LIST_ID | ADREFLIST_ASPREFLIST |
| → references | [ADEMPIERE.ASP_LEVEL](../../source/tables/adempiere.asp_level.md) | ASP_LEVEL_ID → ASP_LEVEL_ID | ASPLEVEL_ASPREFLIST |

```mermaid
erDiagram
  ADEMPIERE_ASP_REF_LIST {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REF_LIST_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_REF_LIST_ID PK
    VARCHAR2 ASP_REF_LIST_UU
    CHAR ASP_STATUS
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_AD_REF_LIST {
    NUMBER AD_REF_LIST_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_REFERENCE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_ASP_LEVEL {
    NUMBER ASP_LEVEL_ID PK
    NUMBER ASP_MODULE_ID FK
  }
  ADEMPIERE_ASP_REF_LIST }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_ASP_REF_LIST }o--|| ADEMPIERE_AD_REF_LIST : "AD_REF_LIST_ID"
  ADEMPIERE_ASP_REF_LIST }o--|| ADEMPIERE_ASP_LEVEL : "ASP_LEVEL_ID"
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_REF_LIST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_REF_LIST](../../target/silver/tables/adempiere__asp_ref_list.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_REF_LIST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_REF_LIST.AD_ORG_ID` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__ASP_REF_LIST.AD_REFERENCE_ID` |  |  |
| `AD_REF_LIST_ID` | `ADEMPIERE__ASP_REF_LIST.AD_REF_LIST_ID` |  |  |
| `ASP_LEVEL_ID` | `ADEMPIERE__ASP_REF_LIST.ASP_LEVEL_ID` |  |  |
| `ASP_REF_LIST_ID` | `ADEMPIERE__ASP_REF_LIST.ASP_REF_LIST_ID` |  |  |
| `ASP_REF_LIST_UU` | `ADEMPIERE__ASP_REF_LIST.ASP_REF_LIST_UU` |  |  |
| `ASP_STATUS` | `ADEMPIERE__ASP_REF_LIST.ASP_STATUS` |  |  |
| `CREATED` | `ADEMPIERE__ASP_REF_LIST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_REF_LIST.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_REF_LIST.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_REF_LIST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_REF_LIST.UPDATEDBY` |  |  |

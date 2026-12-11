---
title: "ADEMPIERE.AD_REF_LIST"
order: 229
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.76e339
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REF_LIST

<!-- ekos:manual id="source-adempiere.ad_ref_list" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REF_LIST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 13 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 14 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 15 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 16 | `AD_REF_LIST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | AD_REFERENCE_REFLIST |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | AD_REFLIST_CLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | AD_REFLIST_ORG |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADREFLIST |
| ← referenced by | [ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS](../../source/tables/adempiere.ad_document_action_access.md) | AD_REF_LIST_ID → AD_REF_LIST_ID | ADREFLIST_ADDOCUMENTACTIONACCE |
| ← referenced by | [ADEMPIERE.AD_REF_LIST_TRL](../../source/tables/adempiere.ad_ref_list_trl.md) | AD_REF_LIST_ID → AD_REF_LIST_ID | AD_REFLISTTRL |
| ← referenced by | [ADEMPIERE.ASP_REF_LIST](../../source/tables/adempiere.asp_ref_list.md) | AD_REF_LIST_ID → AD_REF_LIST_ID | ADREFLIST_ASPREFLIST |

```mermaid
erDiagram
  ADEMPIERE_AD_REF_LIST {
    NUMBER AD_REF_LIST_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_REFERENCE_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 AD_REF_LIST_UU
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_DOCUMENT_ACTION_ACCESS {
    NUMBER C_DOCTYPE_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_REF_LIST_ID PK,FK
  }
  ADEMPIERE_AD_REF_LIST_TRL {
    NUMBER AD_REF_LIST_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_ASP_REF_LIST {
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REF_LIST_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_REF_LIST_ID PK
  }
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_REFERENCE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_REFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_DOCUMENT_ACTION_ACCESS }o--|| ADEMPIERE_AD_REF_LIST : "AD_REF_LIST_ID"
  ADEMPIERE_AD_REF_LIST_TRL }o--|| ADEMPIERE_AD_REF_LIST : "AD_REF_LIST_ID"
  ADEMPIERE_ASP_REF_LIST }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_ASP_REF_LIST }o--|| ADEMPIERE_AD_REF_LIST : "AD_REF_LIST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REF_LIST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REF_LIST](../../target/silver/tables/adempiere__ad_ref_list.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REF_LIST_ID` | `ADEMPIERE__AD_REF_LIST.AD_REF_LIST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REF_LIST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REF_LIST.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REF_LIST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REF_LIST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REF_LIST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REF_LIST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REF_LIST.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__AD_REF_LIST.VALUE` |  |  |
| `NAME` | `ADEMPIERE__AD_REF_LIST.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REF_LIST.DESCRIPTION` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__AD_REF_LIST.AD_REFERENCE_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__AD_REF_LIST.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__AD_REF_LIST.VALIDTO` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_REF_LIST.ENTITYTYPE` |  |  |
| `AD_REF_LIST_UU` | `ADEMPIERE__AD_REF_LIST.AD_REF_LIST_UU` |  |  |

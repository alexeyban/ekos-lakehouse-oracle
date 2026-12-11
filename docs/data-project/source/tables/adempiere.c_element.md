---
title: "ADEMPIERE.C_ELEMENT"
order: 529
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e08dd5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ELEMENT

Defines the element of an account key

<!-- ekos:manual id="source-adempiere.c_element" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `VFORMAT` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ELEMENTTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ISBALANCING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISNATURALACCOUNT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `AD_TREE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 16 | `C_ELEMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CELEMENT |
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_CELEMENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | C_ELEMENTORG |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/tables/adempiere.c_acctschema_element.md) | C_ELEMENT_ID → C_ELEMENT_ID | CELEMENT_CASCHEMAELEMENT |
| ← referenced by | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | C_ELEMENT_ID → C_ELEMENT_ID | CELEMENT_CELEMENTVALUE |

```mermaid
erDiagram
  ADEMPIERE_C_ELEMENT {
    NUMBER C_ELEMENT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 VFORMAT
    CHAR ELEMENTTYPE
    CHAR ISBALANCING
    CHAR ISNATURALACCOUNT
    NUMBER AD_TREE_ID FK
    VARCHAR2 C_ELEMENT_UU
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_TREE {
    NUMBER AD_TREE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER PARENT_COLUMN_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT {
    NUMBER C_ACCTSCHEMA_ELEMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER AD_CLIENT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_ELEMENT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ELEMENT }o--o| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_C_ELEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUE_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_ELEMENT : "C_ELEMENT_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_C_ELEMENT : "C_ELEMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ELEMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ELEMENT](../../target/silver/tables/adempiere__c_element.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ELEMENT_ID` | `ADEMPIERE__C_ELEMENT.C_ELEMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_ELEMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ELEMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ELEMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_ELEMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ELEMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_ELEMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ELEMENT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_ELEMENT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_ELEMENT.DESCRIPTION` |  |  |
| `VFORMAT` | `ADEMPIERE__C_ELEMENT.VFORMAT` |  |  |
| `ELEMENTTYPE` | `ADEMPIERE__C_ELEMENT.ELEMENTTYPE` |  |  |
| `ISBALANCING` | `ADEMPIERE__C_ELEMENT.ISBALANCING` |  |  |
| `ISNATURALACCOUNT` | `ADEMPIERE__C_ELEMENT.ISNATURALACCOUNT` |  |  |
| `AD_TREE_ID` | `ADEMPIERE__C_ELEMENT.AD_TREE_ID` |  |  |
| `C_ELEMENT_UU` | `ADEMPIERE__C_ELEMENT.C_ELEMENT_UU` |  |  |

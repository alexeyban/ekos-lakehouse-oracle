---
title: "ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR"
order: 269
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f9c564
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR

<!-- ekos:manual id="source-adempiere.ad_table_scriptvalidator" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_RULE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_RULE.AD_RULE_ID](../../source/tables/adempiere.ad_rule.md) |  |  |  |
| 4 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 5 | `AD_TABLE_SCRIPTVALIDATOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `EVENTMODELVALIDATOR` | `VARCHAR2(4 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_TABLE_SCRIPTVALIDATOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_RULE](../../source/tables/adempiere.ad_rule.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_ADTABLESCRIPTVALIDATOR |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADTABLESCRIPTVALIDATOR |

```mermaid
erDiagram
  ADEMPIERE_AD_TABLE_SCRIPTVALIDATOR {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_RULE_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_TABLE_SCRIPTVALIDATOR_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 EVENTMODELVALIDATOR
    CHAR ISACTIVE
    NUMBER SEQNO
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_TABLE_SCRIPTVALIDATOR_UU
  }
  ADEMPIERE_AD_RULE {
    NUMBER AD_RULE_ID PK
    VARCHAR2 ENTITYTYPE FK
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
  ADEMPIERE_AD_TABLE_SCRIPTVALIDATOR }o--|| ADEMPIERE_AD_RULE : "AD_RULE_ID"
  ADEMPIERE_AD_TABLE_SCRIPTVALIDATOR }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR](../../target/silver/tables/adempiere__ad_table_scriptvalidator.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.AD_ORG_ID` |  |  |
| `AD_RULE_ID` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.AD_RULE_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.AD_TABLE_ID` |  |  |
| `AD_TABLE_SCRIPTVALIDATOR_ID` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.AD_TABLE_SCRIPTVALIDATOR_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.CREATEDBY` |  |  |
| `EVENTMODELVALIDATOR` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.EVENTMODELVALIDATOR` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.ISACTIVE` |  |  |
| `SEQNO` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.UPDATEDBY` |  |  |
| `AD_TABLE_SCRIPTVALIDATOR_UU` | `ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR.AD_TABLE_SCRIPTVALIDATOR_UU` |  |  |

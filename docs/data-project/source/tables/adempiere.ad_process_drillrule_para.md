---
title: "ADEMPIERE.AD_PROCESS_DRILLRULE_PARA"
order: 220
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.eedf52
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PROCESS_DRILLRULE_PARA

<!-- ekos:manual id="source-adempiere.ad_process_drillrule_para" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PROCESS_DRILLRULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_PROCESS_DRILLRULE_ID](../../source/tables/adempiere.ad_process_drillrule.md) |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `PARAMETERDEFAULT` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `AD_PROCESS_DRILLRULE_PARA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `PARAMETERTODEFAULT` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `AD_PROCESS_PARA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PROCESS_PARA.AD_PROCESS_PARA_ID](../../source/tables/adempiere.ad_process_para.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md) | AD_PROCESS_PARA_ID → AD_PROCESS_PARA_ID | ADPROCESSPARA_ADDRILLRULEPARA |
| → references | [ADEMPIERE.AD_PROCESS_DRILLRULE](../../source/tables/adempiere.ad_process_drillrule.md) | AD_PROCESS_DRILLRULE_ID → AD_PROCESS_DRILLRULE_ID | ADPROCESS_ADDRILLRULEPARA |

```mermaid
erDiagram
  ADEMPIERE_AD_PROCESS_DRILLRULE_PARA {
    NUMBER AD_PROCESS_DRILLRULE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PARAMETERDEFAULT
    VARCHAR2 DESCRIPTION
    VARCHAR2 AD_PROCESS_DRILLRULE_PARA_UU
    VARCHAR2 PARAMETERTODEFAULT
    NUMBER AD_PROCESS_PARA_ID PK,FK
  }
  ADEMPIERE_AD_PROCESS_PARA {
    NUMBER AD_PROCESS_PARA_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_FIELDGROUP_ID FK
  }
  ADEMPIERE_AD_PROCESS_DRILLRULE {
    NUMBER AD_PROCESS_DRILLRULE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_PROCESS_PARA_ID FK
  }
  ADEMPIERE_AD_PROCESS_DRILLRULE_PARA }o--|| ADEMPIERE_AD_PROCESS_PARA : "AD_PROCESS_PARA_ID"
  ADEMPIERE_AD_PROCESS_DRILLRULE_PARA }o--|| ADEMPIERE_AD_PROCESS_DRILLRULE : "AD_PROCESS_DRILLRULE_ID"
  ADEMPIERE_AD_PROCESS_DRILLRULE }o--|| ADEMPIERE_AD_PROCESS_PARA : "AD_PROCESS_PARA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PROCESS_DRILLRULE_PARA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PROCESS_DRILLRULE_PARA](../../target/silver/tables/adempiere__ad_process_drillrule_para.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PROCESS_DRILLRULE_ID` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.AD_PROCESS_DRILLRULE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.UPDATEDBY` |  |  |
| `PARAMETERDEFAULT` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.PARAMETERDEFAULT` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.DESCRIPTION` |  |  |
| `AD_PROCESS_DRILLRULE_PARA_UU` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.AD_PROCESS_DRILLRULE_PARA_UU` |  |  |
| `PARAMETERTODEFAULT` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.PARAMETERTODEFAULT` |  |  |
| `AD_PROCESS_PARA_ID` | `ADEMPIERE__AD_PROCESS_DRILLRULE_PARA.AD_PROCESS_PARA_ID` |  |  |

---
title: "ADEMPIERE.ASP_PROCESS_PARA"
order: 350
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.353cce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_PROCESS_PARA

<!-- ekos:manual id="source-adempiere.asp_process_para" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_PROCESS_PARA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PROCESS_PARA.AD_PROCESS_PARA_ID](../../source/tables/adempiere.ad_process_para.md) |  |  |  |
| 4 | `ASP_STATUS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ASP_PROCESS_PARA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 11 | `ASP_PROCESS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.ASP_PROCESS.ASP_PROCESS_ID](../../source/tables/adempiere.asp_process.md) |  |  |  |
| 12 | `ASP_PROCESS_PARA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md) | AD_PROCESS_PARA_ID → AD_PROCESS_PARA_ID | ADPROCESSPARA_ASPPROCESSPARA |
| → references | [ADEMPIERE.ASP_PROCESS](../../source/tables/adempiere.asp_process.md) | ASP_PROCESS_ID → ASP_PROCESS_ID | ASPPROCESS_ASPPROCESSPARA |

```mermaid
erDiagram
  ADEMPIERE_ASP_PROCESS_PARA {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_PROCESS_PARA_ID FK
    CHAR ASP_STATUS
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER ASP_PROCESS_PARA_ID PK
    NUMBER ASP_PROCESS_ID FK
    VARCHAR2 ASP_PROCESS_PARA_UU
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
  ADEMPIERE_ASP_PROCESS {
    NUMBER AD_PROCESS_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_PROCESS_ID PK
  }
  ADEMPIERE_ASP_PROCESS_PARA }o--|| ADEMPIERE_AD_PROCESS_PARA : "AD_PROCESS_PARA_ID"
  ADEMPIERE_ASP_PROCESS_PARA }o--o| ADEMPIERE_ASP_PROCESS : "ASP_PROCESS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_PROCESS_PARA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_PROCESS_PARA](../../target/silver/tables/adempiere__asp_process_para.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_PROCESS_PARA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_PROCESS_PARA.AD_ORG_ID` |  |  |
| `AD_PROCESS_PARA_ID` | `ADEMPIERE__ASP_PROCESS_PARA.AD_PROCESS_PARA_ID` |  |  |
| `ASP_STATUS` | `ADEMPIERE__ASP_PROCESS_PARA.ASP_STATUS` |  |  |
| `CREATED` | `ADEMPIERE__ASP_PROCESS_PARA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_PROCESS_PARA.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_PROCESS_PARA.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_PROCESS_PARA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_PROCESS_PARA.UPDATEDBY` |  |  |
| `ASP_PROCESS_PARA_ID` | `ADEMPIERE__ASP_PROCESS_PARA.ASP_PROCESS_PARA_ID` |  |  |
| `ASP_PROCESS_ID` | `ADEMPIERE__ASP_PROCESS_PARA.ASP_PROCESS_ID` |  |  |
| `ASP_PROCESS_PARA_UU` | `ADEMPIERE__ASP_PROCESS_PARA.ASP_PROCESS_PARA_UU` |  |  |

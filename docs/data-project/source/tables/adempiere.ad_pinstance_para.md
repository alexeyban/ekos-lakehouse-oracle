---
title: "ADEMPIERE.AD_PINSTANCE_PARA"
order: 198
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0a426d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PINSTANCE_PARA

<!-- ekos:manual id="source-adempiere.ad_pinstance_para" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PINSTANCE.AD_PINSTANCE_ID](../../source/tables/adempiere.ad_pinstance.md) |  |  |  |
| 2 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `PARAMETERNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 4 | `P_NUMBER` | `NUMBER` | null | yes |  |  |  |  |  |
| 5 | `P_NUMBER_TO` | `NUMBER` | null | yes |  |  |  |  |  |
| 6 | `P_DATE` | `DATE` | null |  |  |  |  |  |  |
| 7 | `P_DATE_TO` | `DATE` | null |  |  |  |  |  |  |
| 8 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 9 | `AD_ORG_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 10 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `AD_PINSTANCE_PARA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `INFO` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `INFO_TO` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `P_STRING` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `P_STRING_TO` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `ISNOTCLAUSE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PINSTANCE](../../source/tables/adempiere.ad_pinstance.md) | AD_PINSTANCE_ID → AD_PINSTANCE_ID | ADPINSTANCE_ADPINSTANCEPARA |

```mermaid
erDiagram
  ADEMPIERE_AD_PINSTANCE_PARA {
    NUMBER AD_PINSTANCE_ID PK,FK
    NUMBER SEQNO PK
    VARCHAR2 PARAMETERNAME
    NUMBER P_NUMBER
    NUMBER P_NUMBER_TO
    DATE P_DATE
    DATE P_DATE_TO
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 AD_PINSTANCE_PARA_UU
    VARCHAR2 INFO
    VARCHAR2 INFO_TO
    VARCHAR2 P_STRING
    VARCHAR2 P_STRING_TO
    CHAR ISNOTCLAUSE
  }
  ADEMPIERE_AD_PINSTANCE {
    NUMBER AD_PINSTANCE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_LANGUAGE_ID FK
    NUMBER AD_SESSION_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_PINSTANCE_PARA }o--|| ADEMPIERE_AD_PINSTANCE : "AD_PINSTANCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PINSTANCE_PARA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PINSTANCE_PARA](../../target/silver/tables/adempiere__ad_pinstance_para.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PINSTANCE_ID` | `ADEMPIERE__AD_PINSTANCE_PARA.AD_PINSTANCE_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_PINSTANCE_PARA.SEQNO` |  |  |
| `PARAMETERNAME` | `ADEMPIERE__AD_PINSTANCE_PARA.PARAMETERNAME` |  |  |
| `P_NUMBER` | `ADEMPIERE__AD_PINSTANCE_PARA.P_NUMBER` |  |  |
| `P_NUMBER_TO` | `ADEMPIERE__AD_PINSTANCE_PARA.P_NUMBER_TO` |  |  |
| `P_DATE` | `ADEMPIERE__AD_PINSTANCE_PARA.P_DATE` |  |  |
| `P_DATE_TO` | `ADEMPIERE__AD_PINSTANCE_PARA.P_DATE_TO` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PINSTANCE_PARA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PINSTANCE_PARA.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_PINSTANCE_PARA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PINSTANCE_PARA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PINSTANCE_PARA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PINSTANCE_PARA.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PINSTANCE_PARA.ISACTIVE` |  |  |
| `AD_PINSTANCE_PARA_UU` | `ADEMPIERE__AD_PINSTANCE_PARA.AD_PINSTANCE_PARA_UU` |  |  |
| `INFO` | `ADEMPIERE__AD_PINSTANCE_PARA.INFO` |  |  |
| `INFO_TO` | `ADEMPIERE__AD_PINSTANCE_PARA.INFO_TO` |  |  |
| `P_STRING` | `ADEMPIERE__AD_PINSTANCE_PARA.P_STRING` |  |  |
| `P_STRING_TO` | `ADEMPIERE__AD_PINSTANCE_PARA.P_STRING_TO` |  |  |
| `ISNOTCLAUSE` | `ADEMPIERE__AD_PINSTANCE_PARA.ISNOTCLAUSE` |  |  |

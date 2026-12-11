---
title: "ADEMPIERE.AD_WF_PROCESSDATA"
order: 328
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3478fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_PROCESSDATA

<!-- ekos:manual id="source-adempiere.ad_wf_processdata" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WF_PROCESSDATA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WF_PROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_PROCESS.AD_WF_PROCESS_ID](../../source/tables/adempiere.ad_wf_process.md) |  |  |  |
| 10 | `ATTRIBUTENAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ATTRIBUTEVALUE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_WF_PROCESSDATA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_WF_PROCESS](../../source/tables/adempiere.ad_wf_process.md) | AD_WF_PROCESS_ID → AD_WF_PROCESS_ID | ADWFPROCCESS_ADWFPROCESSDATA |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_PROCESSDATA {
    NUMBER AD_WF_PROCESSDATA_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WF_PROCESS_ID FK
    VARCHAR2 ATTRIBUTENAME
    VARCHAR2 ATTRIBUTEVALUE
    VARCHAR2 AD_WF_PROCESSDATA_UU
  }
  ADEMPIERE_AD_WF_PROCESS {
    NUMBER AD_WF_PROCESS_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_WF_PROCESSDATA }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_PROCESSDATA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WF_PROCESSDATA](../../target/silver/tables/adempiere__ad_wf_processdata.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WF_PROCESSDATA_ID` | `ADEMPIERE__AD_WF_PROCESSDATA.AD_WF_PROCESSDATA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_PROCESSDATA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_PROCESSDATA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_PROCESSDATA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_PROCESSDATA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_PROCESSDATA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_PROCESSDATA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_PROCESSDATA.UPDATEDBY` |  |  |
| `AD_WF_PROCESS_ID` | `ADEMPIERE__AD_WF_PROCESSDATA.AD_WF_PROCESS_ID` |  |  |
| `ATTRIBUTENAME` | `ADEMPIERE__AD_WF_PROCESSDATA.ATTRIBUTENAME` |  |  |
| `ATTRIBUTEVALUE` | `ADEMPIERE__AD_WF_PROCESSDATA.ATTRIBUTEVALUE` |  |  |
| `AD_WF_PROCESSDATA_UU` | `ADEMPIERE__AD_WF_PROCESSDATA.AD_WF_PROCESSDATA_UU` |  |  |

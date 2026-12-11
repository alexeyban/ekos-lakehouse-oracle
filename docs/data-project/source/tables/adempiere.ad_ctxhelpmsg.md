---
title: "ADEMPIERE.AD_CTXHELPMSG"
order: 128
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.40fa7c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_CTXHELPMSG

<!-- ekos:manual id="source-adempiere.ad_ctxhelpmsg" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_CTXHELP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CTXHELP.AD_CTXHELP_ID](../../source/tables/adempiere.ad_ctxhelp.md) |  |  |  |
| 3 | `AD_CTXHELPMSG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_CTXHELPMSG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `LINE` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 10 | `MSGTEXT` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CTXHELP](../../source/tables/adempiere.ad_ctxhelp.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADCTXHELPMSG |
| ← referenced by | [ADEMPIERE.AD_CTXHELPMSG_TRL](../../source/tables/adempiere.ad_ctxhelpmsg_trl.md) | AD_CTXHELPMSG_ID → AD_CTXHELPMSG_ID | ADCTXHELPMSG_ADCTXHELPMSGTRL |
| ← referenced by | [ADEMPIERE.AD_CTXHELPSUGGESTION](../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | AD_CTXHELPMSG_ID → AD_CTXHELPMSG_ID | ADCTXHELPMSG_ADCTXHELPSUGGESTI |

```mermaid
erDiagram
  ADEMPIERE_AD_CTXHELPMSG {
    NUMBER AD_CLIENT_ID
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID PK
    VARCHAR2 AD_CTXHELPMSG_UU
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER LINE
    VARCHAR2 MSGTEXT
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_CTXHELP {
    NUMBER AD_CTXHELP_ID PK
  }
  ADEMPIERE_AD_CTXHELPMSG_TRL {
    NUMBER AD_CTXHELPMSG_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_AD_CTXHELPSUGGESTION {
    NUMBER AD_CTXHELPSUGGESTION_ID PK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_USERCLIENT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_CTXHELPMSG }o--|| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_CTXHELPMSG_TRL }o--|| ADEMPIERE_AD_CTXHELPMSG : "AD_CTXHELPMSG_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CTXHELPMSG : "AD_CTXHELPMSG_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_CTXHELPMSG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_CTXHELPMSG](../../target/silver/tables/adempiere__ad_ctxhelpmsg.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_CTXHELPMSG.AD_CLIENT_ID` |  |  |
| `AD_CTXHELP_ID` | `ADEMPIERE__AD_CTXHELPMSG.AD_CTXHELP_ID` |  |  |
| `AD_CTXHELPMSG_ID` | `ADEMPIERE__AD_CTXHELPMSG.AD_CTXHELPMSG_ID` |  |  |
| `AD_CTXHELPMSG_UU` | `ADEMPIERE__AD_CTXHELPMSG.AD_CTXHELPMSG_UU` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_CTXHELPMSG.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_CTXHELPMSG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_CTXHELPMSG.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_CTXHELPMSG.ISACTIVE` |  |  |
| `LINE` | `ADEMPIERE__AD_CTXHELPMSG.LINE` |  |  |
| `MSGTEXT` | `ADEMPIERE__AD_CTXHELPMSG.MSGTEXT` |  |  |
| `UPDATED` | `ADEMPIERE__AD_CTXHELPMSG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_CTXHELPMSG.UPDATEDBY` |  |  |

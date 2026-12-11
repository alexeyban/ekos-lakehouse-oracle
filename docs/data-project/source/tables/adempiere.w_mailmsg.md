---
title: "ADEMPIERE.W_MAILMSG"
order: 945
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2b2ca3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_MAILMSG

<!-- ekos:manual id="source-adempiere.w_mailmsg" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_MAILMSG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `W_STORE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.W_STORE.W_STORE_ID](../../source/tables/adempiere.w_store.md) |  |  |  |
| 12 | `MAILMSGTYPE` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 13 | `SUBJECT` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `MESSAGE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `MESSAGE2` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `MESSAGE3` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `W_MAILMSG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.W_STORE](../../source/tables/adempiere.w_store.md) | W_STORE_ID → W_STORE_ID | WSTORE_WMAILMSG |
| ← referenced by | [ADEMPIERE.AD_USERMAIL](../../source/tables/adempiere.ad_usermail.md) | W_MAILMSG_ID → W_MAILMSG_ID | WMAILMSG_ADUSERMAIL |
| ← referenced by | [ADEMPIERE.W_MAILMSG_TRL](../../source/tables/adempiere.w_mailmsg_trl.md) | W_MAILMSG_ID → W_MAILMSG_ID | WMAILMSG_WMAILMSGTRL |

```mermaid
erDiagram
  ADEMPIERE_W_MAILMSG {
    NUMBER W_MAILMSG_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER W_STORE_ID FK
    CHAR MAILMSGTYPE
    VARCHAR2 SUBJECT
    VARCHAR2 MESSAGE
    VARCHAR2 MESSAGE2
    VARCHAR2 MESSAGE3
    VARCHAR2 W_MAILMSG_UU
  }
  ADEMPIERE_W_STORE {
    NUMBER W_STORE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_AD_USERMAIL {
    NUMBER AD_USERMAIL_ID PK
    NUMBER AD_USER_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER W_MAILMSG_ID FK
  }
  ADEMPIERE_W_MAILMSG_TRL {
    NUMBER W_MAILMSG_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_W_MAILMSG }o--|| ADEMPIERE_W_STORE : "W_STORE_ID"
  ADEMPIERE_AD_USERMAIL }o--o| ADEMPIERE_W_MAILMSG : "W_MAILMSG_ID"
  ADEMPIERE_W_MAILMSG_TRL }o--|| ADEMPIERE_W_MAILMSG : "W_MAILMSG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_MAILMSG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_MAILMSG](../../target/silver/tables/adempiere__w_mailmsg.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_MAILMSG_ID` | `ADEMPIERE__W_MAILMSG.W_MAILMSG_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_MAILMSG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_MAILMSG.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_MAILMSG.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_MAILMSG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_MAILMSG.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_MAILMSG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_MAILMSG.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__W_MAILMSG.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__W_MAILMSG.DESCRIPTION` |  |  |
| `W_STORE_ID` | `ADEMPIERE__W_MAILMSG.W_STORE_ID` |  |  |
| `MAILMSGTYPE` | `ADEMPIERE__W_MAILMSG.MAILMSGTYPE` |  |  |
| `SUBJECT` | `ADEMPIERE__W_MAILMSG.SUBJECT` |  |  |
| `MESSAGE` | `ADEMPIERE__W_MAILMSG.MESSAGE` |  |  |
| `MESSAGE2` | `ADEMPIERE__W_MAILMSG.MESSAGE2` |  |  |
| `MESSAGE3` | `ADEMPIERE__W_MAILMSG.MESSAGE3` |  |  |
| `W_MAILMSG_UU` | `ADEMPIERE__W_MAILMSG.W_MAILMSG_UU` |  |  |

---
title: "ADEMPIERE.W_MAILMSG_TRL"
order: 946
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5b08b4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_MAILMSG_TRL

<!-- ekos:manual id="source-adempiere.w_mailmsg_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_MAILMSG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.W_MAILMSG.W_MAILMSG_ID](../../source/tables/adempiere.w_mailmsg.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `SUBJECT` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `MESSAGE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `MESSAGE2` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `MESSAGE3` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `W_MAILMSG_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_WMAILMSGTRL |
| → references | [ADEMPIERE.W_MAILMSG](../../source/tables/adempiere.w_mailmsg.md) | W_MAILMSG_ID → W_MAILMSG_ID | WMAILMSG_WMAILMSGTRL |

```mermaid
erDiagram
  ADEMPIERE_W_MAILMSG_TRL {
    NUMBER W_MAILMSG_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISTRANSLATED
    VARCHAR2 SUBJECT
    VARCHAR2 MESSAGE
    VARCHAR2 MESSAGE2
    VARCHAR2 MESSAGE3
    VARCHAR2 W_MAILMSG_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_W_MAILMSG {
    NUMBER W_MAILMSG_ID PK
    NUMBER W_STORE_ID FK
  }
  ADEMPIERE_W_MAILMSG_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_W_MAILMSG_TRL }o--|| ADEMPIERE_W_MAILMSG : "W_MAILMSG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_MAILMSG_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_MAILMSG_TRL](../../target/silver/tables/adempiere__w_mailmsg_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_MAILMSG_ID` | `ADEMPIERE__W_MAILMSG_TRL.W_MAILMSG_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__W_MAILMSG_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_MAILMSG_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_MAILMSG_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_MAILMSG_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_MAILMSG_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_MAILMSG_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_MAILMSG_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_MAILMSG_TRL.UPDATEDBY` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__W_MAILMSG_TRL.ISTRANSLATED` |  |  |
| `SUBJECT` | `ADEMPIERE__W_MAILMSG_TRL.SUBJECT` |  |  |
| `MESSAGE` | `ADEMPIERE__W_MAILMSG_TRL.MESSAGE` |  |  |
| `MESSAGE2` | `ADEMPIERE__W_MAILMSG_TRL.MESSAGE2` |  |  |
| `MESSAGE3` | `ADEMPIERE__W_MAILMSG_TRL.MESSAGE3` |  |  |
| `W_MAILMSG_TRL_UU` | `ADEMPIERE__W_MAILMSG_TRL.W_MAILMSG_TRL_UU` |  |  |

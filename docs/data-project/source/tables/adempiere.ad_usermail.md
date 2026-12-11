---
title: "ADEMPIERE.AD_USERMAIL"
order: 307
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b4f55c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERMAIL

<!-- ekos:manual id="source-adempiere.ad_usermail" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERMAIL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `R_MAILTEXT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 11 | `W_MAILMSG_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.W_MAILMSG.W_MAILMSG_ID](../../source/tables/adempiere.w_mailmsg.md) |  |  |  |
| 12 | `MESSAGEID` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 13 | `DELIVERYCONFIRMATION` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 14 | `ISDELIVERED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `SUBJECT` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 16 | `MAILTEXT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `AD_USERMAIL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `EMAILFROM` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | email |  |
| 19 | `RECIPIENTBCC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `RECIPIENTCC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `RECIPIENTTO` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERMAIL |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | R_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_ADUSERMAIL |
| → references | [ADEMPIERE.W_MAILMSG](../../source/tables/adempiere.w_mailmsg.md) | W_MAILMSG_ID → W_MAILMSG_ID | WMAILMSG_ADUSERMAIL |

```mermaid
erDiagram
  ADEMPIERE_AD_USERMAIL {
    NUMBER AD_USERMAIL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER W_MAILMSG_ID FK
    VARCHAR2 MESSAGEID
    VARCHAR2 DELIVERYCONFIRMATION
    CHAR ISDELIVERED
    VARCHAR2 SUBJECT
    VARCHAR2 MAILTEXT
    VARCHAR2 AD_USERMAIL_UU
    VARCHAR2 EMAILFROM
    VARCHAR2 RECIPIENTBCC
    VARCHAR2 RECIPIENTCC
    VARCHAR2 RECIPIENTTO
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_R_MAILTEXT {
    NUMBER R_MAILTEXT_ID PK
  }
  ADEMPIERE_W_MAILMSG {
    NUMBER W_MAILMSG_ID PK
    NUMBER W_STORE_ID FK
  }
  ADEMPIERE_AD_USERMAIL }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERMAIL }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_AD_USERMAIL }o--o| ADEMPIERE_W_MAILMSG : "W_MAILMSG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_R_MAILTEXT : "R_DEFAULTMAILTEXT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERMAIL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERMAIL](../../target/silver/tables/adempiere__ad_usermail.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERMAIL_ID` | `ADEMPIERE__AD_USERMAIL.AD_USERMAIL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERMAIL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERMAIL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERMAIL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERMAIL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERMAIL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERMAIL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERMAIL.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERMAIL.AD_USER_ID` |  |  |
| `R_MAILTEXT_ID` | `ADEMPIERE__AD_USERMAIL.R_MAILTEXT_ID` |  |  |
| `W_MAILMSG_ID` | `ADEMPIERE__AD_USERMAIL.W_MAILMSG_ID` |  |  |
| `MESSAGEID` | `ADEMPIERE__AD_USERMAIL.MESSAGEID` |  |  |
| `DELIVERYCONFIRMATION` | `ADEMPIERE__AD_USERMAIL.DELIVERYCONFIRMATION` |  |  |
| `ISDELIVERED` | `ADEMPIERE__AD_USERMAIL.ISDELIVERED` |  |  |
| `SUBJECT` | `ADEMPIERE__AD_USERMAIL.SUBJECT` |  |  |
| `MAILTEXT` | `ADEMPIERE__AD_USERMAIL.MAILTEXT` |  |  |
| `AD_USERMAIL_UU` | `ADEMPIERE__AD_USERMAIL.AD_USERMAIL_UU` |  |  |
| `EMAILFROM` | `ADEMPIERE__AD_USERMAIL.EMAILFROM` |  |  |
| `RECIPIENTBCC` | `ADEMPIERE__AD_USERMAIL.RECIPIENTBCC` |  |  |
| `RECIPIENTCC` | `ADEMPIERE__AD_USERMAIL.RECIPIENTCC` |  |  |
| `RECIPIENTTO` | `ADEMPIERE__AD_USERMAIL.RECIPIENTTO` |  |  |

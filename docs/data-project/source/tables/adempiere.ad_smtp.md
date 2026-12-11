---
title: "ADEMPIERE.AD_SMTP"
order: 255
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7088c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SMTP

<!-- ekos:manual id="source-adempiere.ad_smtp" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_SMTP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_SMTP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `EMAILTEST` | `CHAR(1)` | null | yes |  |  |  | email |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISSECURESMTP` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISSMTPAUTHORIZATION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `REQUESTUSER` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `REQUESTUSERPW` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `SMTPHOST` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `SMTPPORT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `USEDBYEMAILORDOMAIN` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | email |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SMTP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_SMTP](../../target/silver/tables/adempiere__ad_smtp.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SMTP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SMTP.AD_ORG_ID` |  |  |
| `AD_SMTP_ID` | `ADEMPIERE__AD_SMTP.AD_SMTP_ID` |  |  |
| `AD_SMTP_UU` | `ADEMPIERE__AD_SMTP.AD_SMTP_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_SMTP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SMTP.CREATEDBY` |  |  |
| `EMAILTEST` | `ADEMPIERE__AD_SMTP.EMAILTEST` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SMTP.ISACTIVE` |  |  |
| `ISSECURESMTP` | `ADEMPIERE__AD_SMTP.ISSECURESMTP` |  |  |
| `ISSMTPAUTHORIZATION` | `ADEMPIERE__AD_SMTP.ISSMTPAUTHORIZATION` |  |  |
| `NAME` | `ADEMPIERE__AD_SMTP.NAME` |  |  |
| `REQUESTUSER` | `ADEMPIERE__AD_SMTP.REQUESTUSER` |  |  |
| `REQUESTUSERPW` | `ADEMPIERE__AD_SMTP.REQUESTUSERPW` |  |  |
| `SMTPHOST` | `ADEMPIERE__AD_SMTP.SMTPHOST` |  |  |
| `SMTPPORT` | `ADEMPIERE__AD_SMTP.SMTPPORT` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SMTP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SMTP.UPDATEDBY` |  |  |
| `USEDBYEMAILORDOMAIN` | `ADEMPIERE__AD_SMTP.USEDBYEMAILORDOMAIN` |  |  |

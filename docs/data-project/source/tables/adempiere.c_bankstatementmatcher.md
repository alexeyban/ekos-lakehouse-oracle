---
title: "ADEMPIERE.C_BANKSTATEMENTMATCHER"
order: 467
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e0c9cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BANKSTATEMENTMATCHER

<!-- ekos:manual id="source-adempiere.c_bankstatementmatcher" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BANKSTATEMENTMATCHER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `CLASSNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  | nationalid |  |
| 12 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `C_BANKSTATEMENTMATCHER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BANKSTATEMENTMATCHER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_BANKSTATEMENTMATCHER](../../target/silver/tables/adempiere__c_bankstatementmatcher.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BANKSTATEMENTMATCHER_ID` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.C_BANKSTATEMENTMATCHER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.DESCRIPTION` |  |  |
| `CLASSNAME` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.CLASSNAME` |  |  |
| `SEQNO` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.SEQNO` |  |  |
| `C_BANKSTATEMENTMATCHER_UU` | `ADEMPIERE__C_BANKSTATEMENTMATCHER.C_BANKSTATEMENTMATCHER_UU` |  |  |

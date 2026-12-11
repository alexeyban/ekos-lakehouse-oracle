---
title: "ADEMPIERE.U_BLACKLISTCHEQUE"
order: 926
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.aeaa7d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.U_BLACKLISTCHEQUE

<!-- ekos:manual id="source-adempiere.u_blacklistcheque" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `U_BLACKLISTCHEQUE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `BANKNAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CHEQUENO` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `U_BLACKLISTCHEQUE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.U_BLACKLISTCHEQUE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__U_BLACKLISTCHEQUE](../../target/silver/tables/adempiere__u_blacklistcheque.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `U_BLACKLISTCHEQUE_ID` | `ADEMPIERE__U_BLACKLISTCHEQUE.U_BLACKLISTCHEQUE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__U_BLACKLISTCHEQUE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__U_BLACKLISTCHEQUE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__U_BLACKLISTCHEQUE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__U_BLACKLISTCHEQUE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__U_BLACKLISTCHEQUE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__U_BLACKLISTCHEQUE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__U_BLACKLISTCHEQUE.UPDATEDBY` |  |  |
| `BANKNAME` | `ADEMPIERE__U_BLACKLISTCHEQUE.BANKNAME` |  |  |
| `CHEQUENO` | `ADEMPIERE__U_BLACKLISTCHEQUE.CHEQUENO` |  |  |
| `U_BLACKLISTCHEQUE_UU` | `ADEMPIERE__U_BLACKLISTCHEQUE.U_BLACKLISTCHEQUE_UU` |  |  |

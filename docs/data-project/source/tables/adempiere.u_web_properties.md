---
title: "ADEMPIERE.U_WEB_PROPERTIES"
order: 930
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.10c51a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.U_WEB_PROPERTIES

<!-- ekos:manual id="source-adempiere.u_web_properties" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `U_WEB_PROPERTIES_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `INTEGER` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `INTEGER` | NOT NULL |  |  |  |  |  |  |
| 9 | `U_KEY` | `VARCHAR2(240 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `U_VALUE` | `VARCHAR2(240 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `U_WEB_PROPERTIES_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.U_WEB_PROPERTIES` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__U_WEB_PROPERTIES](../../target/silver/tables/adempiere__u_web_properties.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `U_WEB_PROPERTIES_ID` | `ADEMPIERE__U_WEB_PROPERTIES.U_WEB_PROPERTIES_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__U_WEB_PROPERTIES.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__U_WEB_PROPERTIES.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__U_WEB_PROPERTIES.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__U_WEB_PROPERTIES.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__U_WEB_PROPERTIES.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__U_WEB_PROPERTIES.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__U_WEB_PROPERTIES.UPDATEDBY` |  |  |
| `U_KEY` | `ADEMPIERE__U_WEB_PROPERTIES.U_KEY` |  |  |
| `U_VALUE` | `ADEMPIERE__U_WEB_PROPERTIES.U_VALUE` |  |  |
| `U_WEB_PROPERTIES_UU` | `ADEMPIERE__U_WEB_PROPERTIES.U_WEB_PROPERTIES_UU` |  |  |

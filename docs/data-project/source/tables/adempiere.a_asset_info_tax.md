---
title: "ADEMPIERE.A_ASSET_INFO_TAX"
order: 371
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.19d98e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_INFO_TAX

<!-- ekos:manual id="source-adempiere.a_asset_info_tax" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_INFO_TAX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_INVESTMENT_CR` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 5 | `A_STATE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `TEXTMSG` | `VARCHAR2(510 CHAR)` | null |  |  |  |  |  |  |
| 11 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `A_TAX_ENTITY` | `VARCHAR2(22 CHAR)` | null |  |  |  |  |  |  |
| 13 | `A_NEW_USED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `A_FINANCE_METH` | `VARCHAR2(2 CHAR)` | null |  |  |  |  |  |  |
| 15 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `A_ASSET_INFO_TAX_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_INFO_TAX` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_INFO_TAX](../../target/silver/tables/adempiere__a_asset_info_tax.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_INFO_TAX_ID` | `ADEMPIERE__A_ASSET_INFO_TAX.A_ASSET_INFO_TAX_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_INFO_TAX.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_INFO_TAX.AD_ORG_ID` |  |  |
| `A_INVESTMENT_CR` | `ADEMPIERE__A_ASSET_INFO_TAX.A_INVESTMENT_CR` |  |  |
| `A_STATE` | `ADEMPIERE__A_ASSET_INFO_TAX.A_STATE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_INFO_TAX.CREATED` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_INFO_TAX.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_INFO_TAX.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_INFO_TAX.UPDATEDBY` |  |  |
| `TEXTMSG` | `ADEMPIERE__A_ASSET_INFO_TAX.TEXTMSG` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_INFO_TAX.CREATEDBY` |  |  |
| `A_TAX_ENTITY` | `ADEMPIERE__A_ASSET_INFO_TAX.A_TAX_ENTITY` |  |  |
| `A_NEW_USED` | `ADEMPIERE__A_ASSET_INFO_TAX.A_NEW_USED` |  |  |
| `A_FINANCE_METH` | `ADEMPIERE__A_ASSET_INFO_TAX.A_FINANCE_METH` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_INFO_TAX.A_ASSET_ID` |  |  |
| `A_ASSET_INFO_TAX_UU` | `ADEMPIERE__A_ASSET_INFO_TAX.A_ASSET_INFO_TAX_UU` |  |  |

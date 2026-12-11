---
title: "ADEMPIERE.A_ASSET_REVAL_INDEX"
order: 376
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0d5f8f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_REVAL_INDEX

<!-- ekos:manual id="source-adempiere.a_asset_reval_index" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_REVAL_INDEX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `A_EFFECTIVE_DATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_REVAL_MULTIPLIER` | `VARCHAR2(3 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `A_REVAL_RATE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 11 | `A_REVAL_CODE` | `VARCHAR2(3 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `A_ASSET_REVAL_INDEX_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_REVAL_INDEX` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_REVAL_INDEX](../../target/silver/tables/adempiere__a_asset_reval_index.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_REVAL_INDEX_ID` | `ADEMPIERE__A_ASSET_REVAL_INDEX.A_ASSET_REVAL_INDEX_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_REVAL_INDEX.AD_CLIENT_ID` |  |  |
| `A_EFFECTIVE_DATE` | `ADEMPIERE__A_ASSET_REVAL_INDEX.A_EFFECTIVE_DATE` |  |  |
| `A_REVAL_MULTIPLIER` | `ADEMPIERE__A_ASSET_REVAL_INDEX.A_REVAL_MULTIPLIER` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_REVAL_INDEX.CREATED` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_REVAL_INDEX.ISACTIVE` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_REVAL_INDEX.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_REVAL_INDEX.UPDATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_REVAL_INDEX.CREATEDBY` |  |  |
| `A_REVAL_RATE` | `ADEMPIERE__A_ASSET_REVAL_INDEX.A_REVAL_RATE` |  |  |
| `A_REVAL_CODE` | `ADEMPIERE__A_ASSET_REVAL_INDEX.A_REVAL_CODE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_REVAL_INDEX.AD_ORG_ID` |  |  |
| `A_ASSET_REVAL_INDEX_UU` | `ADEMPIERE__A_ASSET_REVAL_INDEX.A_ASSET_REVAL_INDEX_UU` |  |  |

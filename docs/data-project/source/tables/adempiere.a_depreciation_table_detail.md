---
title: "ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL"
order: 389
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.78f4ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL

<!-- ekos:manual id="source-adempiere.a_depreciation_table_detail" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_DEPRECIATION_TABLE_DETAIL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_PERIOD` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `PROCESSED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `A_TABLE_RATE_TYPE` | `VARCHAR2(2 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `A_DEPRECIATION_RATE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 13 | `A_DEPRECIATION_TABLE_CODE` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `A_DEPRECIATION_TABLE_DETAIL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL](../../target/silver/tables/adempiere__a_depreciation_table_detail.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_DEPRECIATION_TABLE_DETAIL_ID` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_TABLE_DETAIL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.AD_ORG_ID` |  |  |
| `A_PERIOD` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.A_PERIOD` |  |  |
| `CREATED` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.CREATED` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.UPDATEDBY` |  |  |
| `PROCESSED` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.PROCESSED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.CREATEDBY` |  |  |
| `A_TABLE_RATE_TYPE` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.A_TABLE_RATE_TYPE` |  |  |
| `A_DEPRECIATION_RATE` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_RATE` |  |  |
| `A_DEPRECIATION_TABLE_CODE` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_TABLE_CODE` |  |  |
| `A_DEPRECIATION_TABLE_DETAIL_UU` | `ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_TABLE_DETAIL_UU` |  |  |

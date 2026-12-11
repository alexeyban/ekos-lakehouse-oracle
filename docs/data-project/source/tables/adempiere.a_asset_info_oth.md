---
title: "ADEMPIERE.A_ASSET_INFO_OTH"
order: 370
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c60f4a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_INFO_OTH

<!-- ekos:manual id="source-adempiere.a_asset_info_oth" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_ASSET_INFO_OTH_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `A_USER1` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 6 | `A_USER10` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 7 | `A_USER11` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 8 | `A_USER12` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 9 | `A_USER13` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 10 | `A_USER14` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 11 | `A_USER15` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 12 | `A_USER2` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 13 | `A_USER3` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 14 | `A_USER4` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 15 | `A_USER5` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 16 | `A_USER6` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 17 | `A_USER7` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 18 | `A_USER8` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 19 | `A_USER9` | `VARCHAR2(3 CHAR)` | null |  |  |  |  |  |  |
| 20 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 21 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 22 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 23 | `TEXT` | `VARCHAR2(510 CHAR)` | null |  |  |  |  |  |  |
| 24 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 25 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 26 | `A_ASSET_INFO_OTH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_INFO_OTH` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_INFO_OTH](../../target/silver/tables/adempiere__a_asset_info_oth.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_INFO_OTH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_INFO_OTH.AD_ORG_ID` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_INFO_OTH.A_ASSET_ID` |  |  |
| `A_ASSET_INFO_OTH_ID` | `ADEMPIERE__A_ASSET_INFO_OTH.A_ASSET_INFO_OTH_ID` |  |  |
| `A_USER1` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER1` |  |  |
| `A_USER10` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER10` |  |  |
| `A_USER11` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER11` |  |  |
| `A_USER12` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER12` |  |  |
| `A_USER13` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER13` |  |  |
| `A_USER14` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER14` |  |  |
| `A_USER15` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER15` |  |  |
| `A_USER2` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER2` |  |  |
| `A_USER3` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER3` |  |  |
| `A_USER4` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER4` |  |  |
| `A_USER5` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER5` |  |  |
| `A_USER6` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER6` |  |  |
| `A_USER7` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER7` |  |  |
| `A_USER8` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER8` |  |  |
| `A_USER9` | `ADEMPIERE__A_ASSET_INFO_OTH.A_USER9` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_INFO_OTH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_INFO_OTH.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_INFO_OTH.ISACTIVE` |  |  |
| `TEXT` | `ADEMPIERE__A_ASSET_INFO_OTH.TEXT` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_INFO_OTH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_INFO_OTH.UPDATEDBY` |  |  |
| `A_ASSET_INFO_OTH_UU` | `ADEMPIERE__A_ASSET_INFO_OTH.A_ASSET_INFO_OTH_UU` |  |  |

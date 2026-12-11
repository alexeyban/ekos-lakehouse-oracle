---
title: "ADEMPIERE.A_ASSET_INFO_INS"
order: 368
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2e1437
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_INFO_INS

<!-- ekos:manual id="source-adempiere.a_asset_info_ins" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_INFO_INS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_INS_VALUE` | `NUMBER` | null |  |  |  |  |  |  |
| 5 | `A_POLICY_NO` | `VARCHAR2(100 CHAR)` | null |  |  |  |  |  |  |
| 6 | `A_REPLACE_COST` | `NUMBER` | null |  |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `TEXT` | `VARCHAR2(510 CHAR)` | null |  |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `A_RENEWAL_DATE` | `DATE` | null |  |  |  |  |  |  |
| 14 | `A_INSURANCE_CO` | `VARCHAR2(22 CHAR)` | null |  |  |  |  |  |  |
| 15 | `A_INS_PREMIUM` | `NUMBER` | null |  |  |  |  |  |  |
| 16 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `A_ASSET_INFO_INS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_INFO_INS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_INFO_INS](../../target/silver/tables/adempiere__a_asset_info_ins.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_INFO_INS_ID` | `ADEMPIERE__A_ASSET_INFO_INS.A_ASSET_INFO_INS_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_INFO_INS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_INFO_INS.AD_ORG_ID` |  |  |
| `A_INS_VALUE` | `ADEMPIERE__A_ASSET_INFO_INS.A_INS_VALUE` |  |  |
| `A_POLICY_NO` | `ADEMPIERE__A_ASSET_INFO_INS.A_POLICY_NO` |  |  |
| `A_REPLACE_COST` | `ADEMPIERE__A_ASSET_INFO_INS.A_REPLACE_COST` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_INFO_INS.CREATEDBY` |  |  |
| `TEXT` | `ADEMPIERE__A_ASSET_INFO_INS.TEXT` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_INFO_INS.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_INFO_INS.UPDATED` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_INFO_INS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_INFO_INS.CREATED` |  |  |
| `A_RENEWAL_DATE` | `ADEMPIERE__A_ASSET_INFO_INS.A_RENEWAL_DATE` |  |  |
| `A_INSURANCE_CO` | `ADEMPIERE__A_ASSET_INFO_INS.A_INSURANCE_CO` |  |  |
| `A_INS_PREMIUM` | `ADEMPIERE__A_ASSET_INFO_INS.A_INS_PREMIUM` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_INFO_INS.A_ASSET_ID` |  |  |
| `A_ASSET_INFO_INS_UU` | `ADEMPIERE__A_ASSET_INFO_INS.A_ASSET_INFO_INS_UU` |  |  |

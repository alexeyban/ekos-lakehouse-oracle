---
title: "ADEMPIERE.AD_MIGRATIONSCRIPT"
order: 178
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8ade9d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_MIGRATIONSCRIPT

<!-- ekos:manual id="source-adempiere.ad_migrationscript" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_MIGRATIONSCRIPT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 7 | `DEVELOPERNAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PROJECTNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `REFERENCE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `RELEASENO` | `VARCHAR2(10 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `SCRIPTROLL` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `STATUS` | `CHAR(2)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `URL` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `ISAPPLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `FILENAME` | `VARCHAR2(500 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 20 | `SCRIPT` | `BLOB` | null |  |  |  |  |  |  |
| 21 | `AD_MIGRATIONSCRIPT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_MIGRATIONSCRIPT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1211 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_MIGRATIONSCRIPT](../../target/silver/tables/adempiere__ad_migrationscript.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_MIGRATIONSCRIPT.AD_CLIENT_ID` |  |  |
| `AD_MIGRATIONSCRIPT_ID` | `ADEMPIERE__AD_MIGRATIONSCRIPT.AD_MIGRATIONSCRIPT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_MIGRATIONSCRIPT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_MIGRATIONSCRIPT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_MIGRATIONSCRIPT.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_MIGRATIONSCRIPT.DESCRIPTION` |  |  |
| `DEVELOPERNAME` | `ADEMPIERE__AD_MIGRATIONSCRIPT.DEVELOPERNAME` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_MIGRATIONSCRIPT.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_MIGRATIONSCRIPT.NAME` |  |  |
| `PROJECTNAME` | `ADEMPIERE__AD_MIGRATIONSCRIPT.PROJECTNAME` |  |  |
| `REFERENCE` | `ADEMPIERE__AD_MIGRATIONSCRIPT.REFERENCE` |  |  |
| `RELEASENO` | `ADEMPIERE__AD_MIGRATIONSCRIPT.RELEASENO` |  |  |
| `SCRIPTROLL` | `ADEMPIERE__AD_MIGRATIONSCRIPT.SCRIPTROLL` |  |  |
| `STATUS` | `ADEMPIERE__AD_MIGRATIONSCRIPT.STATUS` |  |  |
| `URL` | `ADEMPIERE__AD_MIGRATIONSCRIPT.URL` |  |  |
| `UPDATED` | `ADEMPIERE__AD_MIGRATIONSCRIPT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_MIGRATIONSCRIPT.UPDATEDBY` |  |  |
| `ISAPPLY` | `ADEMPIERE__AD_MIGRATIONSCRIPT.ISAPPLY` |  |  |
| `FILENAME` | `ADEMPIERE__AD_MIGRATIONSCRIPT.FILENAME` |  |  |
| `SCRIPT` | `ADEMPIERE__AD_MIGRATIONSCRIPT.SCRIPT` |  |  |
| `AD_MIGRATIONSCRIPT_UU` | `ADEMPIERE__AD_MIGRATIONSCRIPT.AD_MIGRATIONSCRIPT_UU` |  |  |

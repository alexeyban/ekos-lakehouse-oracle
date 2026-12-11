---
title: "ADEMPIERE.AD_PACKAGE_IMP_INST"
order: 192
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.008f14
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PACKAGE_IMP_INST

<!-- ekos:manual id="source-adempiere.ad_package_imp_inst" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PACKAGE_IMP_INST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(240 CHAR)` | null |  |  |  |  |  |  |
| 10 | `PK_STATUS` | `VARCHAR2(44 CHAR)` | null |  |  |  |  |  |  |
| 11 | `RELEASENO` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 12 | `PK_VERSION` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 13 | `VERSION` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `EMAIL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  | email |  |
| 16 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 18 | `CREATOR` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 19 | `CREATORCONTACT` | `VARCHAR2(510 CHAR)` | null |  |  |  |  |  |  |
| 20 | `CREATEDDATE` | `VARCHAR2(50 CHAR)` | null |  |  |  |  |  |  |
| 21 | `UPDATEDDATE` | `VARCHAR2(50 CHAR)` | null |  |  |  |  |  |  |
| 22 | `UNINSTALL` | `CHAR(1)` | null |  |  |  |  |  |  |
| 23 | `AD_PACKAGE_IMP_INST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_INST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class raw_sql_sets_updated: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PACKAGE_IMP_INST](../../target/silver/tables/adempiere__ad_package_imp_inst.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PACKAGE_IMP_INST_ID` | `ADEMPIERE__AD_PACKAGE_IMP_INST.AD_PACKAGE_IMP_INST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PACKAGE_IMP_INST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PACKAGE_IMP_INST.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PACKAGE_IMP_INST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PACKAGE_IMP_INST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_INST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PACKAGE_IMP_INST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_INST.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PACKAGE_IMP_INST.NAME` |  |  |
| `PK_STATUS` | `ADEMPIERE__AD_PACKAGE_IMP_INST.PK_STATUS` |  |  |
| `RELEASENO` | `ADEMPIERE__AD_PACKAGE_IMP_INST.RELEASENO` |  |  |
| `PK_VERSION` | `ADEMPIERE__AD_PACKAGE_IMP_INST.PK_VERSION` |  |  |
| `VERSION` | `ADEMPIERE__AD_PACKAGE_IMP_INST.VERSION` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PACKAGE_IMP_INST.DESCRIPTION` |  |  |
| `EMAIL` | `ADEMPIERE__AD_PACKAGE_IMP_INST.EMAIL` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_PACKAGE_IMP_INST.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_PACKAGE_IMP_INST.PROCESSING` |  |  |
| `CREATOR` | `ADEMPIERE__AD_PACKAGE_IMP_INST.CREATOR` |  |  |
| `CREATORCONTACT` | `ADEMPIERE__AD_PACKAGE_IMP_INST.CREATORCONTACT` |  |  |
| `CREATEDDATE` | `ADEMPIERE__AD_PACKAGE_IMP_INST.CREATEDDATE` |  |  |
| `UPDATEDDATE` | `ADEMPIERE__AD_PACKAGE_IMP_INST.UPDATEDDATE` |  |  |
| `UNINSTALL` | `ADEMPIERE__AD_PACKAGE_IMP_INST.UNINSTALL` |  |  |
| `AD_PACKAGE_IMP_INST_UU` | `ADEMPIERE__AD_PACKAGE_IMP_INST.AD_PACKAGE_IMP_INST_UU` |  |  |

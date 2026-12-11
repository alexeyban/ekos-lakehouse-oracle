---
title: "ADEMPIERE.AD_SYSTEM"
order: 262
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fe9545
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SYSTEM

<!-- ekos:manual id="source-adempiere.ad_system" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_SYSTEM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `USERNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `INFO` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `VERSION` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 13 | `RELEASENO` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `SUPPORTUNITS` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 15 | `PASSWORD` | `VARCHAR2(20 CHAR)` | null |  |  |  |  | credential |  |
| 16 | `REPLICATIONTYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `IDRANGESTART` | `NUMBER` | null |  |  |  |  |  |  |
| 18 | `IDRANGEEND` | `NUMBER` | null |  |  |  |  |  |  |
| 19 | `LDAPHOST` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 20 | `CUSTOMPREFIX` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 21 | `ISJUSTMIGRATED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 22 | `DBINSTANCE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 23 | `DBADDRESS` | `VARCHAR2(255 CHAR)` | null |  |  |  |  | postaladdress |  |
| 24 | `NOPROCESSORS` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 25 | `SUMMARY` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 26 | `ENCRYPTIONKEY` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 27 | `LDAPDOMAIN` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 28 | `ISAUTOERRORREPORT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 29 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 30 | `SUPPORTEXPDATE` | `DATE` | null |  |  |  |  |  |  |
| 31 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 32 | `SUPPORTEMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 33 | `ISALLOWSTATISTICS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 34 | `STATISTICSINFO` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 35 | `PROFILEINFO` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 36 | `OLDNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 37 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 38 | `SYSTEMSTATUS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 39 | `ISFAILONMISSINGMODELVALIDATOR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 40 | `LASTBUILDINFO` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 41 | `ISFAILONBUILDDIFFER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 42 | `AD_SYSTEM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 43 | `LASTMIGRATIONSCRIPTAPPLIED` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_REGISTRATION](../../source/tables/adempiere.ad_registration.md) | AD_SYSTEM_ID, AD_CLIENT_ID → AD_SYSTEM_ID, AD_CLIENT_ID | ADSYSTEM_ADREGISTRATION |

```mermaid
erDiagram
  ADEMPIERE_AD_SYSTEM {
    NUMBER AD_SYSTEM_ID PK
    NUMBER AD_CLIENT_ID PK
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 USERNAME
    VARCHAR2 INFO
    VARCHAR2 VERSION
    VARCHAR2 RELEASENO
    NUMBER SUPPORTUNITS
    VARCHAR2 PASSWORD
    CHAR REPLICATIONTYPE
    NUMBER IDRANGESTART
    NUMBER IDRANGEEND
    VARCHAR2 LDAPHOST
    VARCHAR2 CUSTOMPREFIX
    CHAR ISJUSTMIGRATED
    VARCHAR2 DBINSTANCE
    VARCHAR2 DBADDRESS
    NUMBER NOPROCESSORS
    VARCHAR2 SUMMARY
    VARCHAR2 ENCRYPTIONKEY
    VARCHAR2 LDAPDOMAIN
    CHAR ISAUTOERRORREPORT
    NUMBER RECORD_ID
    DATE SUPPORTEXPDATE
    CHAR PROCESSING
    VARCHAR2 SUPPORTEMAIL
    CHAR ISALLOWSTATISTICS
    VARCHAR2 STATISTICSINFO
    VARCHAR2 PROFILEINFO
    VARCHAR2 OLDNAME
    VARCHAR2 DESCRIPTION
    CHAR SYSTEMSTATUS
    CHAR ISFAILONMISSINGMODELVALIDATOR
    VARCHAR2 LASTBUILDINFO
    CHAR ISFAILONBUILDDIFFER
    VARCHAR2 AD_SYSTEM_UU
    VARCHAR2 LASTMIGRATIONSCRIPTAPPLIED
  }
  ADEMPIERE_AD_REGISTRATION {
    NUMBER AD_REGISTRATION_ID PK
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER AD_SYSTEM_ID PK,FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_AD_REGISTRATION }o--|| ADEMPIERE_AD_SYSTEM : "AD_SYSTEM_ID, AD_CLIENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SYSTEM` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_SYSTEM](../../target/silver/tables/adempiere__ad_system.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_SYSTEM_ID` | `ADEMPIERE__AD_SYSTEM.AD_SYSTEM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SYSTEM.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SYSTEM.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SYSTEM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_SYSTEM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SYSTEM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SYSTEM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SYSTEM.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_SYSTEM.NAME` |  |  |
| `USERNAME` | `ADEMPIERE__AD_SYSTEM.USERNAME` |  |  |
| `INFO` | `ADEMPIERE__AD_SYSTEM.INFO` |  |  |
| `VERSION` | `ADEMPIERE__AD_SYSTEM.VERSION` |  |  |
| `RELEASENO` | `ADEMPIERE__AD_SYSTEM.RELEASENO` |  |  |
| `SUPPORTUNITS` | `ADEMPIERE__AD_SYSTEM.SUPPORTUNITS` |  |  |
| `PASSWORD` | `ADEMPIERE__AD_SYSTEM.PASSWORD` |  |  |
| `REPLICATIONTYPE` | `ADEMPIERE__AD_SYSTEM.REPLICATIONTYPE` |  |  |
| `IDRANGESTART` | `ADEMPIERE__AD_SYSTEM.IDRANGESTART` |  |  |
| `IDRANGEEND` | `ADEMPIERE__AD_SYSTEM.IDRANGEEND` |  |  |
| `LDAPHOST` | `ADEMPIERE__AD_SYSTEM.LDAPHOST` |  |  |
| `CUSTOMPREFIX` | `ADEMPIERE__AD_SYSTEM.CUSTOMPREFIX` |  |  |
| `ISJUSTMIGRATED` | `ADEMPIERE__AD_SYSTEM.ISJUSTMIGRATED` |  |  |
| `DBINSTANCE` | `ADEMPIERE__AD_SYSTEM.DBINSTANCE` |  |  |
| `DBADDRESS` | `ADEMPIERE__AD_SYSTEM.DBADDRESS` |  |  |
| `NOPROCESSORS` | `ADEMPIERE__AD_SYSTEM.NOPROCESSORS` |  |  |
| `SUMMARY` | `ADEMPIERE__AD_SYSTEM.SUMMARY` |  |  |
| `ENCRYPTIONKEY` | `ADEMPIERE__AD_SYSTEM.ENCRYPTIONKEY` |  |  |
| `LDAPDOMAIN` | `ADEMPIERE__AD_SYSTEM.LDAPDOMAIN` |  |  |
| `ISAUTOERRORREPORT` | `ADEMPIERE__AD_SYSTEM.ISAUTOERRORREPORT` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_SYSTEM.RECORD_ID` |  |  |
| `SUPPORTEXPDATE` | `ADEMPIERE__AD_SYSTEM.SUPPORTEXPDATE` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_SYSTEM.PROCESSING` |  |  |
| `SUPPORTEMAIL` | `ADEMPIERE__AD_SYSTEM.SUPPORTEMAIL` |  |  |
| `ISALLOWSTATISTICS` | `ADEMPIERE__AD_SYSTEM.ISALLOWSTATISTICS` |  |  |
| `STATISTICSINFO` | `ADEMPIERE__AD_SYSTEM.STATISTICSINFO` |  |  |
| `PROFILEINFO` | `ADEMPIERE__AD_SYSTEM.PROFILEINFO` |  |  |
| `OLDNAME` | `ADEMPIERE__AD_SYSTEM.OLDNAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_SYSTEM.DESCRIPTION` |  |  |
| `SYSTEMSTATUS` | `ADEMPIERE__AD_SYSTEM.SYSTEMSTATUS` |  |  |
| `ISFAILONMISSINGMODELVALIDATOR` | `ADEMPIERE__AD_SYSTEM.ISFAILONMISSINGMODELVALIDATOR` |  |  |
| `LASTBUILDINFO` | `ADEMPIERE__AD_SYSTEM.LASTBUILDINFO` |  |  |
| `ISFAILONBUILDDIFFER` | `ADEMPIERE__AD_SYSTEM.ISFAILONBUILDDIFFER` |  |  |
| `AD_SYSTEM_UU` | `ADEMPIERE__AD_SYSTEM.AD_SYSTEM_UU` |  |  |
| `LASTMIGRATIONSCRIPTAPPLIED` | `ADEMPIERE__AD_SYSTEM.LASTMIGRATIONSCRIPTAPPLIED` |  |  |

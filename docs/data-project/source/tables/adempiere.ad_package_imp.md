---
title: "ADEMPIERE.AD_PACKAGE_IMP"
order: 189
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.44bb98
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PACKAGE_IMP

<!-- ekos:manual id="source-adempiere.ad_package_imp" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PACKAGE_IMP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(500 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PK_STATUS` | `VARCHAR2(22 CHAR)` | null |  |  |  |  |  |  |
| 11 | `RELEASENO` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 12 | `PK_VERSION` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 13 | `VERSION` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `EMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 16 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `CREATOR` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 19 | `CREATORCONTACT` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 20 | `CREATEDDATE` | `VARCHAR2(25 CHAR)` | null |  |  |  |  |  |  |
| 21 | `UPDATEDDATE` | `VARCHAR2(25 CHAR)` | null |  |  |  |  |  |  |
| 22 | `UNINSTALL` | `CHAR(1)` | null |  |  |  |  |  |  |
| 23 | `AD_PACKAGE_IMP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 24 | `AD_PACKAGE_IMP_PROC_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PACKAGE_IMP_PROC.AD_PACKAGE_IMP_PROC_ID](../../source/tables/adempiere.ad_package_imp_proc.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PACKAGE_IMP_PROC](../../source/tables/adempiere.ad_package_imp_proc.md) | AD_PACKAGE_IMP_PROC_ID → AD_PACKAGE_IMP_PROC_ID | ADPACKAGEIMPPROC_ADPACKAGEIMP |
| ← referenced by | [ADEMPIERE.AD_PACKAGE_IMP_DETAIL](../../source/tables/adempiere.ad_package_imp_detail.md) | AD_PACKAGE_IMP_ID → AD_PACKAGE_IMP_ID | ADPACKAGEIMP_ADPACKAGEIMPDETAI |

```mermaid
erDiagram
  ADEMPIERE_AD_PACKAGE_IMP {
    NUMBER AD_PACKAGE_IMP_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 PK_STATUS
    VARCHAR2 RELEASENO
    VARCHAR2 PK_VERSION
    VARCHAR2 VERSION
    VARCHAR2 DESCRIPTION
    VARCHAR2 EMAIL
    CHAR PROCESSED
    CHAR PROCESSING
    VARCHAR2 CREATOR
    VARCHAR2 CREATORCONTACT
    VARCHAR2 CREATEDDATE
    VARCHAR2 UPDATEDDATE
    CHAR UNINSTALL
    VARCHAR2 AD_PACKAGE_IMP_UU
    NUMBER AD_PACKAGE_IMP_PROC_ID FK
  }
  ADEMPIERE_AD_PACKAGE_IMP_PROC {
    NUMBER AD_PACKAGE_IMP_PROC_ID PK
  }
  ADEMPIERE_AD_PACKAGE_IMP_DETAIL {
    NUMBER AD_PACKAGE_IMP_DETAIL_ID PK
    NUMBER AD_PACKAGE_IMP_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_PACKAGE_IMP }o--o| ADEMPIERE_AD_PACKAGE_IMP_PROC : "AD_PACKAGE_IMP_PROC_ID"
  ADEMPIERE_AD_PACKAGE_IMP_DETAIL }o--|| ADEMPIERE_AD_PACKAGE_IMP : "AD_PACKAGE_IMP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PACKAGE_IMP](../../target/silver/tables/adempiere__ad_package_imp.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PACKAGE_IMP_ID` | `ADEMPIERE__AD_PACKAGE_IMP.AD_PACKAGE_IMP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PACKAGE_IMP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PACKAGE_IMP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PACKAGE_IMP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PACKAGE_IMP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PACKAGE_IMP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PACKAGE_IMP.NAME` |  |  |
| `PK_STATUS` | `ADEMPIERE__AD_PACKAGE_IMP.PK_STATUS` |  |  |
| `RELEASENO` | `ADEMPIERE__AD_PACKAGE_IMP.RELEASENO` |  |  |
| `PK_VERSION` | `ADEMPIERE__AD_PACKAGE_IMP.PK_VERSION` |  |  |
| `VERSION` | `ADEMPIERE__AD_PACKAGE_IMP.VERSION` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PACKAGE_IMP.DESCRIPTION` |  |  |
| `EMAIL` | `ADEMPIERE__AD_PACKAGE_IMP.EMAIL` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_PACKAGE_IMP.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_PACKAGE_IMP.PROCESSING` |  |  |
| `CREATOR` | `ADEMPIERE__AD_PACKAGE_IMP.CREATOR` |  |  |
| `CREATORCONTACT` | `ADEMPIERE__AD_PACKAGE_IMP.CREATORCONTACT` |  |  |
| `CREATEDDATE` | `ADEMPIERE__AD_PACKAGE_IMP.CREATEDDATE` |  |  |
| `UPDATEDDATE` | `ADEMPIERE__AD_PACKAGE_IMP.UPDATEDDATE` |  |  |
| `UNINSTALL` | `ADEMPIERE__AD_PACKAGE_IMP.UNINSTALL` |  |  |
| `AD_PACKAGE_IMP_UU` | `ADEMPIERE__AD_PACKAGE_IMP.AD_PACKAGE_IMP_UU` |  |  |
| `AD_PACKAGE_IMP_PROC_ID` | `ADEMPIERE__AD_PACKAGE_IMP.AD_PACKAGE_IMP_PROC_ID` |  |  |

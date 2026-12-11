---
title: "ADEMPIERE.AD_PACKAGE_IMP_DETAIL"
order: 191
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2b9d9c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PACKAGE_IMP_DETAIL

<!-- ekos:manual id="source-adempiere.ad_package_imp_detail" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PACKAGE_IMP_DETAIL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `AD_PACKAGE_IMP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PACKAGE_IMP.AD_PACKAGE_IMP_ID](../../source/tables/adempiere.ad_package_imp.md) |  |  |  |
| 11 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_BACKUP_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 13 | `ACTION` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 14 | `SUCCESS` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 15 | `TYPE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 16 | `TABLENAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 17 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 18 | `UNINSTALL` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `AD_PACKAGE_IMP_DETAIL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `EXECCODE` | `CLOB` | null | yes |  |  |  |  |  |
| 21 | `RESULT` | `CLOB` | null | yes |  |  |  |  |  |
| 22 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PACKAGE_IMP](../../source/tables/adempiere.ad_package_imp.md) | AD_PACKAGE_IMP_ID → AD_PACKAGE_IMP_ID | ADPACKAGEIMP_ADPACKAGEIMPDETAI |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADPACKAGEIMPDETAIL |

```mermaid
erDiagram
  ADEMPIERE_AD_PACKAGE_IMP_DETAIL {
    NUMBER AD_PACKAGE_IMP_DETAIL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER AD_PACKAGE_IMP_ID FK
    NUMBER RECORD_ID
    NUMBER AD_BACKUP_ID
    VARCHAR2 ACTION
    VARCHAR2 SUCCESS
    VARCHAR2 TYPE
    VARCHAR2 TABLENAME
    NUMBER AD_TABLE_ID FK
    CHAR UNINSTALL
    VARCHAR2 AD_PACKAGE_IMP_DETAIL_UU
    CLOB EXECCODE
    CLOB RESULT
    VARCHAR2 RECORD_UU
  }
  ADEMPIERE_AD_PACKAGE_IMP {
    NUMBER AD_PACKAGE_IMP_ID PK
    NUMBER AD_PACKAGE_IMP_PROC_ID FK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_PACKAGE_IMP_DETAIL }o--|| ADEMPIERE_AD_PACKAGE_IMP : "AD_PACKAGE_IMP_ID"
  ADEMPIERE_AD_PACKAGE_IMP_DETAIL }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_DETAIL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PACKAGE_IMP_DETAIL](../../target/silver/tables/adempiere__ad_package_imp_detail.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PACKAGE_IMP_DETAIL_ID` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.AD_PACKAGE_IMP_DETAIL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.NAME` |  |  |
| `AD_PACKAGE_IMP_ID` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.AD_PACKAGE_IMP_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.RECORD_ID` |  |  |
| `AD_BACKUP_ID` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.AD_BACKUP_ID` |  |  |
| `ACTION` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.ACTION` |  |  |
| `SUCCESS` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.SUCCESS` |  |  |
| `TYPE` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.TYPE` |  |  |
| `TABLENAME` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.TABLENAME` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.AD_TABLE_ID` |  |  |
| `UNINSTALL` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.UNINSTALL` |  |  |
| `AD_PACKAGE_IMP_DETAIL_UU` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.AD_PACKAGE_IMP_DETAIL_UU` |  |  |
| `EXECCODE` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.EXECCODE` |  |  |
| `RESULT` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.RESULT` |  |  |
| `RECORD_UU` | `ADEMPIERE__AD_PACKAGE_IMP_DETAIL.RECORD_UU` |  |  |

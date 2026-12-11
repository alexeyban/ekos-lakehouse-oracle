---
title: "ADEMPIERE.AD_PACKAGE_IMP_BACKUP"
order: 190
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7e89d8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PACKAGE_IMP_BACKUP

<!-- ekos:manual id="source-adempiere.ad_package_imp_backup" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PACKAGE_IMP_BACKUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_PACKAGE_IMP_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_PACKAGE_IMP_DETAIL_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 12 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 13 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 14 | `AD_PACKAGE_IMP_BCK_DIR` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `AD_PACKAGE_IMP_ORG_DIR` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 16 | `COLVALUE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `UNINSTALL` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `AD_PACKAGE_IMP_BACKUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADPACKAGEIMPBACKUP |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_ADPACKAGEIMPBACKUP |

```mermaid
erDiagram
  ADEMPIERE_AD_PACKAGE_IMP_BACKUP {
    NUMBER AD_PACKAGE_IMP_BACKUP_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_PACKAGE_IMP_ID
    NUMBER AD_PACKAGE_IMP_DETAIL_ID
    NUMBER AD_TABLE_ID
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_REFERENCE_ID FK
    VARCHAR2 AD_PACKAGE_IMP_BCK_DIR
    VARCHAR2 AD_PACKAGE_IMP_ORG_DIR
    VARCHAR2 COLVALUE
    CHAR UNINSTALL
    VARCHAR2 AD_PACKAGE_IMP_BACKUP_UU
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_AD_PACKAGE_IMP_BACKUP }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_PACKAGE_IMP_BACKUP }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_BACKUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PACKAGE_IMP_BACKUP](../../target/silver/tables/adempiere__ad_package_imp_backup.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PACKAGE_IMP_BACKUP_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_BACKUP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.UPDATEDBY` |  |  |
| `AD_PACKAGE_IMP_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_ID` |  |  |
| `AD_PACKAGE_IMP_DETAIL_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_DETAIL_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_TABLE_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_COLUMN_ID` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_REFERENCE_ID` |  |  |
| `AD_PACKAGE_IMP_BCK_DIR` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_BCK_DIR` |  |  |
| `AD_PACKAGE_IMP_ORG_DIR` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_ORG_DIR` |  |  |
| `COLVALUE` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.COLVALUE` |  |  |
| `UNINSTALL` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.UNINSTALL` |  |  |
| `AD_PACKAGE_IMP_BACKUP_UU` | `ADEMPIERE__AD_PACKAGE_IMP_BACKUP.AD_PACKAGE_IMP_BACKUP_UU` |  |  |

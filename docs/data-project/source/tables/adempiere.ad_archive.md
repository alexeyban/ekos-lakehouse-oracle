---
title: "ADEMPIERE.AD_ARCHIVE"
order: 104
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.292d26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ARCHIVE

<!-- ekos:manual id="source-adempiere.ad_archive" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ARCHIVE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 13 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 15 | `BINARYDATA` | `BLOB` | null |  |  |  |  |  |  |
| 16 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 17 | `ISREPORT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `AD_ARCHIVE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `AD_STORAGEPROVIDER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_STORAGEPROVIDER.AD_STORAGEPROVIDER_ID](../../source/tables/adempiere.ad_storageprovider.md) |  |  |  |
| 20 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADARCHIVE |
| → references | [ADEMPIERE.AD_STORAGEPROVIDER](../../source/tables/adempiere.ad_storageprovider.md) | AD_STORAGEPROVIDER_ID → AD_STORAGEPROVIDER_ID | ADSTORAGEPROVIDER_ADARCHIVE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADARCHIVE |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_ADARCHIVE |

```mermaid
erDiagram
  ADEMPIERE_AD_ARCHIVE {
    NUMBER AD_ARCHIVE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    NUMBER AD_PROCESS_ID FK
    BLOB BINARYDATA
    NUMBER C_BPARTNER_ID FK
    CHAR ISREPORT
    VARCHAR2 AD_ARCHIVE_UU
    NUMBER AD_STORAGEPROVIDER_ID FK
    VARCHAR2 RECORD_UU
  }
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_STORAGEPROVIDER {
    NUMBER AD_STORAGEPROVIDER_ID PK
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
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_AD_ARCHIVE }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_ARCHIVE }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "AD_STORAGEPROVIDER_ID"
  ADEMPIERE_AD_ARCHIVE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_ARCHIVE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ARCHIVE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ARCHIVE](../../target/silver/tables/adempiere__ad_archive.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ARCHIVE_ID` | `ADEMPIERE__AD_ARCHIVE.AD_ARCHIVE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ARCHIVE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ARCHIVE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ARCHIVE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ARCHIVE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ARCHIVE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ARCHIVE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ARCHIVE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ARCHIVE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ARCHIVE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_ARCHIVE.HELP` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_ARCHIVE.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_ARCHIVE.RECORD_ID` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_ARCHIVE.AD_PROCESS_ID` |  |  |
| `BINARYDATA` | `ADEMPIERE__AD_ARCHIVE.BINARYDATA` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__AD_ARCHIVE.C_BPARTNER_ID` |  |  |
| `ISREPORT` | `ADEMPIERE__AD_ARCHIVE.ISREPORT` |  |  |
| `AD_ARCHIVE_UU` | `ADEMPIERE__AD_ARCHIVE.AD_ARCHIVE_UU` |  |  |
| `AD_STORAGEPROVIDER_ID` | `ADEMPIERE__AD_ARCHIVE.AD_STORAGEPROVIDER_ID` |  |  |
| `RECORD_UU` | `ADEMPIERE__AD_ARCHIVE.RECORD_UU` |  |  |

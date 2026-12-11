---
title: "ADEMPIERE.AD_ATTACHMENT"
order: 105
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.314da9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ATTACHMENT

<!-- ekos:manual id="source-adempiere.ad_attachment" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ATTACHMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 10 | `RECORD_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 11 | `TITLE` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `BINARYDATA` | `BLOB` | null |  |  |  |  |  |  |
| 13 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `AD_ATTACHMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `AD_STORAGEPROVIDER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_STORAGEPROVIDER.AD_STORAGEPROVIDER_ID](../../source/tables/adempiere.ad_storageprovider.md) |  |  |  |
| 16 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_STORAGEPROVIDER](../../source/tables/adempiere.ad_storageprovider.md) | AD_STORAGEPROVIDER_ID → AD_STORAGEPROVIDER_ID | ADSTORAGEPROVIDER_ADATTACHMENT |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADATTACHMENT |
| ← referenced by | [ADEMPIERE.AD_ATTACHMENTNOTE](../../source/tables/adempiere.ad_attachmentnote.md) | AD_ATTACHMENT_ID → AD_ATTACHMENT_ID | ADATTACHMENT_NOTE |

```mermaid
erDiagram
  ADEMPIERE_AD_ATTACHMENT {
    NUMBER AD_ATTACHMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    VARCHAR2 TITLE
    BLOB BINARYDATA
    VARCHAR2 TEXTMSG
    VARCHAR2 AD_ATTACHMENT_UU
    NUMBER AD_STORAGEPROVIDER_ID FK
    VARCHAR2 RECORD_UU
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
  ADEMPIERE_AD_ATTACHMENTNOTE {
    NUMBER AD_ATTACHMENTNOTE_ID PK
    NUMBER AD_ATTACHMENT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_ATTACHMENT }o--o| ADEMPIERE_AD_STORAGEPROVIDER : "AD_STORAGEPROVIDER_ID"
  ADEMPIERE_AD_ATTACHMENT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_ATTACHMENTNOTE }o--|| ADEMPIERE_AD_ATTACHMENT : "AD_ATTACHMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ATTACHMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ATTACHMENT](../../target/silver/tables/adempiere__ad_attachment.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ATTACHMENT_ID` | `ADEMPIERE__AD_ATTACHMENT.AD_ATTACHMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ATTACHMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ATTACHMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ATTACHMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ATTACHMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ATTACHMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ATTACHMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ATTACHMENT.UPDATEDBY` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_ATTACHMENT.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_ATTACHMENT.RECORD_ID` |  |  |
| `TITLE` | `ADEMPIERE__AD_ATTACHMENT.TITLE` |  |  |
| `BINARYDATA` | `ADEMPIERE__AD_ATTACHMENT.BINARYDATA` |  |  |
| `TEXTMSG` | `ADEMPIERE__AD_ATTACHMENT.TEXTMSG` |  |  |
| `AD_ATTACHMENT_UU` | `ADEMPIERE__AD_ATTACHMENT.AD_ATTACHMENT_UU` |  |  |
| `AD_STORAGEPROVIDER_ID` | `ADEMPIERE__AD_ATTACHMENT.AD_STORAGEPROVIDER_ID` |  |  |
| `RECORD_UU` | `ADEMPIERE__AD_ATTACHMENT.RECORD_UU` |  |  |

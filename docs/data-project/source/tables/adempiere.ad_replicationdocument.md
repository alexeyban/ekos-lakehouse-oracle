---
title: "ADEMPIERE.AD_REPLICATIONDOCUMENT"
order: 235
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0ddbdb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REPLICATIONDOCUMENT

<!-- ekos:manual id="source-adempiere.ad_replicationdocument" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REPLICATIONDOCUMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_REPLICATIONSTRATEGY_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 12 | `REPLICATIONTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 14 | `AD_REPLICATIONDOCUMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADREPLICATIONDOCUMENT |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_ADREPLICATIONDOCUMENT |

```mermaid
erDiagram
  ADEMPIERE_AD_REPLICATIONDOCUMENT {
    NUMBER AD_REPLICATIONDOCUMENT_ID PK
    NUMBER AD_REPLICATIONSTRATEGY_ID
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER C_DOCTYPE_ID FK
    CHAR REPLICATIONTYPE
    NUMBER AD_TABLE_ID FK
    VARCHAR2 AD_REPLICATIONDOCUMENT_UU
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
  ADEMPIERE_C_DOCTYPE {
    NUMBER C_DOCTYPE_ID PK
    NUMBER C_DOCTYPEPROFORMA_ID FK
    NUMBER C_DOCTYPESHIPMENT_ID FK
    NUMBER C_DOCTYPEINVOICE_ID FK
    NUMBER DOCNOSEQUENCE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_DOCTYPEDIFFERENCE_ID FK
    NUMBER DEFINITESEQUENCE_ID FK
  }
  ADEMPIERE_AD_REPLICATIONDOCUMENT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_REPLICATIONDOCUMENT }o--|| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REPLICATIONDOCUMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REPLICATIONDOCUMENT](../../target/silver/tables/adempiere__ad_replicationdocument.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REPLICATIONDOCUMENT_ID` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.AD_REPLICATIONDOCUMENT_ID` |  |  |
| `AD_REPLICATIONSTRATEGY_ID` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.AD_REPLICATIONSTRATEGY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.UPDATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.DESCRIPTION` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.C_DOCTYPE_ID` |  |  |
| `REPLICATIONTYPE` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.REPLICATIONTYPE` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.AD_TABLE_ID` |  |  |
| `AD_REPLICATIONDOCUMENT_UU` | `ADEMPIERE__AD_REPLICATIONDOCUMENT.AD_REPLICATIONDOCUMENT_UU` |  |  |

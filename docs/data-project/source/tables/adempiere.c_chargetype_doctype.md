---
title: "ADEMPIERE.C_CHARGETYPE_DOCTYPE"
order: 494
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e8bc4a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CHARGETYPE_DOCTYPE

<!-- ekos:manual id="source-adempiere.c_chargetype_doctype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `C_CHARGETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_CHARGETYPE.C_CHARGETYPE_ID](../../source/tables/adempiere.c_chargetype.md) |  |  |  |
| 4 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `ISALLOWNEGATIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISALLOWPOSITIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_CHARGETYPE_DOCTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CHARGETYPE](../../source/tables/adempiere.c_chargetype.md) | C_CHARGETYPE_ID → C_CHARGETYPE_ID | CCHARGETYPE_CCHARGETYPEDOCTYPE |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_CCHARGETYPEDOCTYPE |

```mermaid
erDiagram
  ADEMPIERE_C_CHARGETYPE_DOCTYPE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_CHARGETYPE_ID PK,FK
    NUMBER C_DOCTYPE_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISALLOWNEGATIVE
    CHAR ISALLOWPOSITIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 C_CHARGETYPE_DOCTYPE_UU
  }
  ADEMPIERE_C_CHARGETYPE {
    NUMBER C_CHARGETYPE_ID PK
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
  ADEMPIERE_C_CHARGETYPE_DOCTYPE }o--|| ADEMPIERE_C_CHARGETYPE : "C_CHARGETYPE_ID"
  ADEMPIERE_C_CHARGETYPE_DOCTYPE }o--|| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CHARGETYPE_DOCTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CHARGETYPE_DOCTYPE](../../target/silver/tables/adempiere__c_chargetype_doctype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.AD_ORG_ID` |  |  |
| `C_CHARGETYPE_ID` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.C_CHARGETYPE_ID` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.C_DOCTYPE_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.ISACTIVE` |  |  |
| `ISALLOWNEGATIVE` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.ISALLOWNEGATIVE` |  |  |
| `ISALLOWPOSITIVE` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.ISALLOWPOSITIVE` |  |  |
| `UPDATED` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.UPDATEDBY` |  |  |
| `C_CHARGETYPE_DOCTYPE_UU` | `ADEMPIERE__C_CHARGETYPE_DOCTYPE.C_CHARGETYPE_DOCTYPE_UU` |  |  |

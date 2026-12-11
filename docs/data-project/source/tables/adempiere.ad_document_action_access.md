---
title: "ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS"
order: 134
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.31e0cf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS

<!-- ekos:manual id="source-adempiere.ad_document_action_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 9 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 10 | `AD_REF_LIST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_REF_LIST.AD_REF_LIST_ID](../../source/tables/adempiere.ad_ref_list.md) |  |  |  |
| 11 | `AD_DOCUMENT_ACTION_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REF_LIST](../../source/tables/adempiere.ad_ref_list.md) | AD_REF_LIST_ID → AD_REF_LIST_ID | ADREFLIST_ADDOCUMENTACTIONACCE |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADDOCUMENTACTIONACCESS |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_ADDOCUMENTACTIONACCES |

```mermaid
erDiagram
  ADEMPIERE_AD_DOCUMENT_ACTION_ACCESS {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_DOCTYPE_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_REF_LIST_ID PK,FK
    VARCHAR2 AD_DOCUMENT_ACTION_ACCESS_UU
  }
  ADEMPIERE_AD_REF_LIST {
    NUMBER AD_REF_LIST_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_REFERENCE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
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
  ADEMPIERE_AD_DOCUMENT_ACTION_ACCESS }o--|| ADEMPIERE_AD_REF_LIST : "AD_REF_LIST_ID"
  ADEMPIERE_AD_DOCUMENT_ACTION_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_DOCUMENT_ACTION_ACCESS }o--|| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 2156 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS](../../target/silver/tables/adempiere__ad_document_action_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.UPDATEDBY` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.C_DOCTYPE_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.AD_ROLE_ID` |  |  |
| `AD_REF_LIST_ID` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.AD_REF_LIST_ID` |  |  |
| `AD_DOCUMENT_ACTION_ACCESS_UU` | `ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS.AD_DOCUMENT_ACTION_ACCESS_UU` |  |  |

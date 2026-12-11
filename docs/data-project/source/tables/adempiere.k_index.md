---
title: "ADEMPIERE.K_INDEX"
order: 695
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3ef57c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_INDEX

<!-- ekos:manual id="source-adempiere.k_index" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_INDEX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `KEYWORD` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `EXCERPT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 12 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `SOURCEUPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 15 | `R_REQUESTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_ID](../../source/tables/adempiere.r_requesttype.md) |  |  |  |
| 16 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 17 | `K_INDEX_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_KINDEX |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_KINDEX |
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_KINDEX |
| → references | [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md) | R_REQUESTTYPE_ID → R_REQUESTTYPE_ID | RREQUESTTYPE_KINDEX |

```mermaid
erDiagram
  ADEMPIERE_K_INDEX {
    NUMBER K_INDEX_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 KEYWORD
    VARCHAR2 EXCERPT
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    DATE SOURCEUPDATED
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_DOCTYPE_ID FK
    VARCHAR2 K_INDEX_UU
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
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_R_REQUESTTYPE {
    NUMBER R_REQUESTTYPE_ID PK
    NUMBER R_STATUSCATEGORY_ID FK
  }
  ADEMPIERE_K_INDEX }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_K_INDEX }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_K_INDEX }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_K_INDEX }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_INDEX` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_INDEX](../../target/silver/tables/adempiere__k_index.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_INDEX_ID` | `ADEMPIERE__K_INDEX.K_INDEX_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_INDEX.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_INDEX.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_INDEX.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_INDEX.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_INDEX.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_INDEX.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_INDEX.UPDATEDBY` |  |  |
| `KEYWORD` | `ADEMPIERE__K_INDEX.KEYWORD` |  |  |
| `EXCERPT` | `ADEMPIERE__K_INDEX.EXCERPT` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__K_INDEX.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__K_INDEX.RECORD_ID` |  |  |
| `SOURCEUPDATED` | `ADEMPIERE__K_INDEX.SOURCEUPDATED` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__K_INDEX.CM_WEBPROJECT_ID` |  |  |
| `R_REQUESTTYPE_ID` | `ADEMPIERE__K_INDEX.R_REQUESTTYPE_ID` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__K_INDEX.C_DOCTYPE_ID` |  |  |
| `K_INDEX_UU` | `ADEMPIERE__K_INDEX.K_INDEX_UU` |  |  |

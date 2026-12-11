---
title: "ADEMPIERE.K_INDEXSTOP"
order: 696
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.289ddc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_INDEXSTOP

<!-- ekos:manual id="source-adempiere.k_indexstop" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_INDEXSTOP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `KEYWORD` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISMANUAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 12 | `R_REQUESTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_ID](../../source/tables/adempiere.r_requesttype.md) |  |  |  |
| 13 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
| 14 | `K_INDEXSTOP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_KINDEXSTOP |
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_KINDEXSTOP |
| → references | [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md) | R_REQUESTTYPE_ID → R_REQUESTTYPE_ID | RREQUESTTYPE_KINDEXSTOP |

```mermaid
erDiagram
  ADEMPIERE_K_INDEXSTOP {
    NUMBER K_INDEXSTOP_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 KEYWORD
    CHAR ISMANUAL
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_DOCTYPE_ID FK
    VARCHAR2 K_INDEXSTOP_UU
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
  ADEMPIERE_K_INDEXSTOP }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_K_INDEXSTOP }o--o| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_K_INDEXSTOP }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_INDEXSTOP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_INDEXSTOP](../../target/silver/tables/adempiere__k_indexstop.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_INDEXSTOP_ID` | `ADEMPIERE__K_INDEXSTOP.K_INDEXSTOP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_INDEXSTOP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_INDEXSTOP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_INDEXSTOP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_INDEXSTOP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_INDEXSTOP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_INDEXSTOP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_INDEXSTOP.UPDATEDBY` |  |  |
| `KEYWORD` | `ADEMPIERE__K_INDEXSTOP.KEYWORD` |  |  |
| `ISMANUAL` | `ADEMPIERE__K_INDEXSTOP.ISMANUAL` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__K_INDEXSTOP.CM_WEBPROJECT_ID` |  |  |
| `R_REQUESTTYPE_ID` | `ADEMPIERE__K_INDEXSTOP.R_REQUESTTYPE_ID` |  |  |
| `C_DOCTYPE_ID` | `ADEMPIERE__K_INDEXSTOP.C_DOCTYPE_ID` |  |  |
| `K_INDEXSTOP_UU` | `ADEMPIERE__K_INDEXSTOP.K_INDEXSTOP_UU` |  |  |

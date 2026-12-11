---
title: "ADEMPIERE.AD_FORM_ACCESS"
order: 146
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.115afe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_FORM_ACCESS

<!-- ekos:manual id="source-adempiere.ad_form_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_FORM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_FORM.AD_FORM_ID](../../source/tables/adempiere.ad_form.md) |  |  |  |
| 2 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISREADWRITE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `AD_FORM_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_FORM](../../source/tables/adempiere.ad_form.md) | AD_FORM_ID → AD_FORM_ID | ADFORM_ADFORMACCESS |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADFORMACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_FORM_ACCESS {
    NUMBER AD_FORM_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISREADWRITE
    VARCHAR2 AD_FORM_ACCESS_UU
  }
  ADEMPIERE_AD_FORM {
    NUMBER AD_FORM_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_FORM_ACCESS }o--|| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_FORM_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_FORM_ACCESS` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 134 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_FORM_ACCESS](../../target/silver/tables/adempiere__ad_form_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_FORM_ID` | `ADEMPIERE__AD_FORM_ACCESS.AD_FORM_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_FORM_ACCESS.AD_ROLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_FORM_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_FORM_ACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_FORM_ACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_FORM_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_FORM_ACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_FORM_ACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_FORM_ACCESS.UPDATEDBY` |  |  |
| `ISREADWRITE` | `ADEMPIERE__AD_FORM_ACCESS.ISREADWRITE` |  |  |
| `AD_FORM_ACCESS_UU` | `ADEMPIERE__AD_FORM_ACCESS.AD_FORM_ACCESS_UU` |  |  |

---
title: "ADEMPIERE.M_PROMOTIONGROUP"
order: 792
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a4529c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PROMOTIONGROUP

<!-- ekos:manual id="source-adempiere.m_promotiongroup" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `M_PROMOTIONGROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `M_PROMOTIONGROUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_PROMOTIONGROUPLINE](../../source/tables/adempiere.m_promotiongroupline.md) | M_PROMOTIONGROUP_ID → M_PROMOTIONGROUP_ID | MPROMOTIONGROUP_MPROMOTIONGROU |
| ← referenced by | [ADEMPIERE.M_PROMOTIONLINE](../../source/tables/adempiere.m_promotionline.md) | M_PROMOTIONGROUP_ID → M_PROMOTIONGROUP_ID | MPROMOTIONGROUP_MPROMOTIONLINE |

```mermaid
erDiagram
  ADEMPIERE_M_PROMOTIONGROUP {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    NUMBER M_PROMOTIONGROUP_ID PK
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 M_PROMOTIONGROUP_UU
  }
  ADEMPIERE_M_PROMOTIONGROUPLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PROMOTIONGROUPLINE_ID PK
    NUMBER M_PROMOTIONGROUP_ID FK
  }
  ADEMPIERE_M_PROMOTIONLINE {
    NUMBER M_PROMOTIONGROUP_ID FK
    NUMBER M_PROMOTIONLINE_ID PK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_PROMOTIONGROUPLINE }o--|| ADEMPIERE_M_PROMOTIONGROUP : "M_PROMOTIONGROUP_ID"
  ADEMPIERE_M_PROMOTIONLINE }o--o| ADEMPIERE_M_PROMOTIONGROUP : "M_PROMOTIONGROUP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PROMOTIONGROUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PROMOTIONGROUP](../../target/silver/tables/adempiere__m_promotiongroup.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_PROMOTIONGROUP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PROMOTIONGROUP.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_PROMOTIONGROUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PROMOTIONGROUP.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PROMOTIONGROUP.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PROMOTIONGROUP.ISACTIVE` |  |  |
| `M_PROMOTIONGROUP_ID` | `ADEMPIERE__M_PROMOTIONGROUP.M_PROMOTIONGROUP_ID` |  |  |
| `NAME` | `ADEMPIERE__M_PROMOTIONGROUP.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__M_PROMOTIONGROUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PROMOTIONGROUP.UPDATEDBY` |  |  |
| `M_PROMOTIONGROUP_UU` | `ADEMPIERE__M_PROMOTIONGROUP.M_PROMOTIONGROUP_UU` |  |  |

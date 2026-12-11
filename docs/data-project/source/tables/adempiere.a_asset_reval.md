---
title: "ADEMPIERE.A_ASSET_REVAL"
order: 374
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fedc35
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_REVAL

<!-- ekos:manual id="source-adempiere.a_asset_reval" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_REVAL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DATEACCT` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 8 | `DATEDOC` | `DATE` | null | yes |  |  |  |  |  |
| 9 | `DOCSTATUS` | `VARCHAR2(2 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `POSTED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `POSTINGTYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `A_ASSET_COST` | `NUMBER` | null | yes |  |  |  |  |  |
| 19 | `A_ACCUMULATED_DEPR` | `NUMBER` | null | yes |  |  |  |  |  |
| 20 | `A_ASSET_COST_CHANGE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 21 | `A_CHANGE_ACUMULATED_DEPR` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 22 | `DOCACTION` | `CHAR(2)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `PROCESSEDON` | `NUMBER` | null | yes |  |  |  |  |  |
| 24 | `A_ASSET_REVAL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_AASSETREVAL |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_REVAL {
    NUMBER A_ASSET_REVAL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER A_ASSET_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    DATE DATEACCT
    DATE DATEDOC
    VARCHAR2 DOCSTATUS
    VARCHAR2 DOCUMENTNO
    CHAR ISACTIVE
    CHAR POSTED
    CHAR POSTINGTYPE
    CHAR PROCESSED
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER A_ASSET_COST
    NUMBER A_ACCUMULATED_DEPR
    NUMBER A_ASSET_COST_CHANGE
    NUMBER A_CHANGE_ACUMULATED_DEPR
    CHAR DOCACTION
    NUMBER PROCESSEDON
    VARCHAR2 A_ASSET_REVAL_UU
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_A_ASSET_REVAL }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_REVAL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_REVAL](../../target/silver/tables/adempiere__a_asset_reval.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_REVAL_ID` | `ADEMPIERE__A_ASSET_REVAL.A_ASSET_REVAL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_REVAL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_REVAL.AD_ORG_ID` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_REVAL.A_ASSET_ID` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_REVAL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_REVAL.CREATEDBY` |  |  |
| `DATEACCT` | `ADEMPIERE__A_ASSET_REVAL.DATEACCT` |  |  |
| `DATEDOC` | `ADEMPIERE__A_ASSET_REVAL.DATEDOC` |  |  |
| `DOCSTATUS` | `ADEMPIERE__A_ASSET_REVAL.DOCSTATUS` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__A_ASSET_REVAL.DOCUMENTNO` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_REVAL.ISACTIVE` |  |  |
| `POSTED` | `ADEMPIERE__A_ASSET_REVAL.POSTED` |  |  |
| `POSTINGTYPE` | `ADEMPIERE__A_ASSET_REVAL.POSTINGTYPE` |  |  |
| `PROCESSED` | `ADEMPIERE__A_ASSET_REVAL.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__A_ASSET_REVAL.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_REVAL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_REVAL.UPDATEDBY` |  |  |
| `A_ASSET_COST` | `ADEMPIERE__A_ASSET_REVAL.A_ASSET_COST` |  |  |
| `A_ACCUMULATED_DEPR` | `ADEMPIERE__A_ASSET_REVAL.A_ACCUMULATED_DEPR` |  |  |
| `A_ASSET_COST_CHANGE` | `ADEMPIERE__A_ASSET_REVAL.A_ASSET_COST_CHANGE` |  |  |
| `A_CHANGE_ACUMULATED_DEPR` | `ADEMPIERE__A_ASSET_REVAL.A_CHANGE_ACUMULATED_DEPR` |  |  |
| `DOCACTION` | `ADEMPIERE__A_ASSET_REVAL.DOCACTION` |  |  |
| `PROCESSEDON` | `ADEMPIERE__A_ASSET_REVAL.PROCESSEDON` |  |  |
| `A_ASSET_REVAL_UU` | `ADEMPIERE__A_ASSET_REVAL.A_ASSET_REVAL_UU` |  |  |

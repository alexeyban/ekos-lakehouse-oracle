---
title: "ADEMPIERE.R_ISSUESYSTEM"
order: 894
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e6cb55
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_ISSUESYSTEM

<!-- ekos:manual id="source-adempiere.r_issuesystem" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_ISSUESYSTEM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DBADDRESS` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  | postaladdress |  |
| 10 | `STATISTICSINFO` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `PROFILEINFO` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `SYSTEMSTATUS` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `A_ASSET_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 14 | `R_ISSUESYSTEM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_RISSUESYSTEM |
| ← referenced by | [ADEMPIERE.AD_ISSUE](../../source/tables/adempiere.ad_issue.md) | R_ISSUESYSTEM_ID → R_ISSUESYSTEM_ID | RISSUESYSTEM_AD_ISSUE |
| ← referenced by | [ADEMPIERE.R_ISSUESOURCE](../../source/tables/adempiere.r_issuesource.md) | R_ISSUESYSTEM_ID → R_ISSUESYSTEM_ID | RISSUESYSTEM_RISSUESOURCE |

```mermaid
erDiagram
  ADEMPIERE_R_ISSUESYSTEM {
    NUMBER R_ISSUESYSTEM_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DBADDRESS
    VARCHAR2 STATISTICSINFO
    VARCHAR2 PROFILEINFO
    CHAR SYSTEMSTATUS
    NUMBER A_ASSET_ID FK
    VARCHAR2 R_ISSUESYSTEM_UU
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
  ADEMPIERE_AD_ISSUE {
    NUMBER AD_ISSUE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER R_REQUEST_ID FK
    NUMBER R_ISSUEKNOWN_ID FK
    NUMBER R_ISSUEPROJECT_ID FK
    NUMBER R_ISSUEUSER_ID FK
    NUMBER R_ISSUESYSTEM_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
  }
  ADEMPIERE_R_ISSUESOURCE {
    NUMBER R_ISSUESOURCE_ID PK
    NUMBER R_ISSUESYSTEM_ID FK
    NUMBER R_ISSUEPROJECT_ID FK
    NUMBER R_ISSUEUSER_ID FK
  }
  ADEMPIERE_R_ISSUESYSTEM }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_AD_ISSUE }o--o| ADEMPIERE_R_ISSUESYSTEM : "R_ISSUESYSTEM_ID"
  ADEMPIERE_R_ISSUESOURCE }o--|| ADEMPIERE_R_ISSUESYSTEM : "R_ISSUESYSTEM_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_ISSUESYSTEM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_ISSUESYSTEM](../../target/silver/tables/adempiere__r_issuesystem.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_ISSUESYSTEM_ID` | `ADEMPIERE__R_ISSUESYSTEM.R_ISSUESYSTEM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_ISSUESYSTEM.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_ISSUESYSTEM.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_ISSUESYSTEM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_ISSUESYSTEM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_ISSUESYSTEM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_ISSUESYSTEM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_ISSUESYSTEM.UPDATEDBY` |  |  |
| `DBADDRESS` | `ADEMPIERE__R_ISSUESYSTEM.DBADDRESS` |  |  |
| `STATISTICSINFO` | `ADEMPIERE__R_ISSUESYSTEM.STATISTICSINFO` |  |  |
| `PROFILEINFO` | `ADEMPIERE__R_ISSUESYSTEM.PROFILEINFO` |  |  |
| `SYSTEMSTATUS` | `ADEMPIERE__R_ISSUESYSTEM.SYSTEMSTATUS` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__R_ISSUESYSTEM.A_ASSET_ID` |  |  |
| `R_ISSUESYSTEM_UU` | `ADEMPIERE__R_ISSUESYSTEM.R_ISSUESYSTEM_UU` |  |  |

---
title: "ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION"
order: 334
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.57d64a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION

<!-- ekos:manual id="source-adempiere.ad_wlistbox_customization" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 4 | `AD_WLISTBOX_CUSTOMIZATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_WLISTBOX_CUSTOMIZATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `CUSTOM` | `VARCHAR2(4000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `WLISTBOXNAME` | `VARCHAR2(80 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWLISTBOXCUSTOMIZATION |

```mermaid
erDiagram
  ADEMPIERE_AD_WLISTBOX_CUSTOMIZATION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_USER_ID FK
    NUMBER AD_WLISTBOX_CUSTOMIZATION_ID PK
    VARCHAR2 AD_WLISTBOX_CUSTOMIZATION_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 CUSTOM
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 WLISTBOXNAME
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_WLISTBOX_CUSTOMIZATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION](../../target/silver/tables/adempiere__ad_wlistbox_customization.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.AD_ORG_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.AD_USER_ID` |  |  |
| `AD_WLISTBOX_CUSTOMIZATION_ID` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.AD_WLISTBOX_CUSTOMIZATION_ID` |  |  |
| `AD_WLISTBOX_CUSTOMIZATION_UU` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.AD_WLISTBOX_CUSTOMIZATION_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.CREATEDBY` |  |  |
| `CUSTOM` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.CUSTOM` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.UPDATEDBY` |  |  |
| `WLISTBOXNAME` | `ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION.WLISTBOXNAME` |  |  |

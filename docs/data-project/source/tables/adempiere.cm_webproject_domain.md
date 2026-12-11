---
title: "ADEMPIERE.CM_WEBPROJECT_DOMAIN"
order: 443
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.36201f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_WEBPROJECT_DOMAIN

<!-- ekos:manual id="source-adempiere.cm_webproject_domain" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_WEBPROJECT_DOMAIN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 13 | `CM_CONTAINER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../source/tables/adempiere.cm_container.md) |  |  |  |
| 14 | `FQDN` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `CM_WEBPROJECT_DOMAIN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMWEBPROJECTDOMAIN |
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMWPDOMAIN |

```mermaid
erDiagram
  ADEMPIERE_CM_WEBPROJECT_DOMAIN {
    NUMBER CM_WEBPROJECT_DOMAIN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_CONTAINER_ID FK
    VARCHAR2 FQDN
    VARCHAR2 CM_WEBPROJECT_DOMAIN_UU
  }
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CONTAINERLINK_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_CM_WEBPROJECT_DOMAIN }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_WEBPROJECT_DOMAIN }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
  ADEMPIERE_CM_CONTAINER }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_WEBPROJECT_DOMAIN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_WEBPROJECT_DOMAIN](../../target/silver/tables/adempiere__cm_webproject_domain.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_WEBPROJECT_DOMAIN_ID` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.CM_WEBPROJECT_DOMAIN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.HELP` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.CM_WEBPROJECT_ID` |  |  |
| `CM_CONTAINER_ID` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.CM_CONTAINER_ID` |  |  |
| `FQDN` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.FQDN` |  |  |
| `CM_WEBPROJECT_DOMAIN_UU` | `ADEMPIERE__CM_WEBPROJECT_DOMAIN.CM_WEBPROJECT_DOMAIN_UU` |  |  |

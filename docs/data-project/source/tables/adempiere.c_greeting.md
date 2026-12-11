---
title: "ADEMPIERE.C_GREETING"
order: 532
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a6fe03
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_GREETING

<!-- ekos:manual id="source-adempiere.c_greeting" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_GREETING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `GREETING` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISFIRSTNAMEONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  | personname |  |
| 12 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_GREETING_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | C_GREETING_ID → C_GREETING_ID | CGREETING_ADUSER |
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_GREETING_ID → C_GREETING_ID | CGREETING_CBPARTNER |
| ← referenced by | [ADEMPIERE.C_GREETING_TRL](../../source/tables/adempiere.c_greeting_trl.md) | C_GREETING_ID → C_GREETING_ID | CGREETING_CGREETINGTRL |

```mermaid
erDiagram
  ADEMPIERE_C_GREETING {
    NUMBER C_GREETING_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 GREETING
    CHAR ISFIRSTNAMEONLY
    CHAR ISDEFAULT
    VARCHAR2 C_GREETING_UU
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
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_C_GREETING_TRL {
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER C_GREETING_ID PK,FK
  }
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_GREETING : "C_GREETING_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_GREETING : "C_GREETING_ID"
  ADEMPIERE_C_GREETING_TRL }o--|| ADEMPIERE_C_GREETING : "C_GREETING_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_GREETING` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_GREETING](../../target/silver/tables/adempiere__c_greeting.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_GREETING_ID` | `ADEMPIERE__C_GREETING.C_GREETING_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_GREETING.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_GREETING.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_GREETING.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_GREETING.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_GREETING.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_GREETING.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_GREETING.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_GREETING.NAME` |  |  |
| `GREETING` | `ADEMPIERE__C_GREETING.GREETING` |  |  |
| `ISFIRSTNAMEONLY` | `ADEMPIERE__C_GREETING.ISFIRSTNAMEONLY` |  |  |
| `ISDEFAULT` | `ADEMPIERE__C_GREETING.ISDEFAULT` |  |  |
| `C_GREETING_UU` | `ADEMPIERE__C_GREETING.C_GREETING_UU` |  |  |

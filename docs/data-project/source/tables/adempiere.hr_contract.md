---
title: "ADEMPIERE.HR_CONTRACT"
order: 671
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3d6388
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_CONTRACT

<!-- ekos:manual id="source-adempiere.hr_contract" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 4 | `C_CAMPAIGN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CAMPAIGN.C_CAMPAIGN_ID](../../source/tables/adempiere.c_campaign.md) |  |  |  |
| 5 | `C_PROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PROJECT.C_PROJECT_ID](../../source/tables/adempiere.c_project.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 9 | `HR_CONTRACT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NETDAYS` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 15 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 16 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 18 | `HR_CONTRACT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HRCONTRACT |
| → references | [ADEMPIERE.C_CAMPAIGN](../../source/tables/adempiere.c_campaign.md) | C_CAMPAIGN_ID → C_CAMPAIGN_ID | CCAMPAIGN_HRCONTRACT |
| → references | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_PROJECT_ID → C_PROJECT_ID | CPROJECT_HRCONTRACT |
| ← referenced by | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_CONTRACT_ID → HR_CONTRACT_ID | HRCONTRACT_HRPAYROLL |

```mermaid
erDiagram
  ADEMPIERE_HR_CONTRACT {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_CONTRACT_ID PK
    CHAR ISACTIVE
    NUMBER NETDAYS
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    DATE VALIDTO
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 HR_CONTRACT_UU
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
  ADEMPIERE_C_CAMPAIGN {
    NUMBER C_CAMPAIGN_ID PK
    NUMBER C_CHANNEL_ID FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_HR_PAYROLL {
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER HR_CONTRACT_ID FK
    NUMBER HR_PAYROLL_ID PK
  }
  ADEMPIERE_HR_CONTRACT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_CONTRACT }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_HR_CONTRACT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_HR_PAYROLL }o--|| ADEMPIERE_HR_CONTRACT : "HR_CONTRACT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_CONTRACT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_CONTRACT](../../target/silver/tables/adempiere__hr_contract.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_CONTRACT.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_CONTRACT.AD_ORG_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__HR_CONTRACT.C_BPARTNER_ID` |  |  |
| `C_CAMPAIGN_ID` | `ADEMPIERE__HR_CONTRACT.C_CAMPAIGN_ID` |  |  |
| `C_PROJECT_ID` | `ADEMPIERE__HR_CONTRACT.C_PROJECT_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_CONTRACT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_CONTRACT.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_CONTRACT.DESCRIPTION` |  |  |
| `HR_CONTRACT_ID` | `ADEMPIERE__HR_CONTRACT.HR_CONTRACT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_CONTRACT.ISACTIVE` |  |  |
| `NETDAYS` | `ADEMPIERE__HR_CONTRACT.NETDAYS` |  |  |
| `UPDATED` | `ADEMPIERE__HR_CONTRACT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_CONTRACT.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__HR_CONTRACT.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__HR_CONTRACT.VALIDTO` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_CONTRACT.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__HR_CONTRACT.VALUE` |  |  |
| `HR_CONTRACT_UU` | `ADEMPIERE__HR_CONTRACT.HR_CONTRACT_UU` |  |  |

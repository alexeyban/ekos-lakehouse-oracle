---
title: "ADEMPIERE.C_DUNNING"
order: 523
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c7d1f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_DUNNING

<!-- ekos:manual id="source-adempiere.c_dunning" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_DUNNING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `SENDDUNNINGLETTER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `CREATELEVELSSEQUENTIALLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_DUNNING_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_DUNNING_ID → C_DUNNING_ID | CDUNNING_CBPARTNER |
| ← referenced by | [ADEMPIERE.C_BP_GROUP](../../source/tables/adempiere.c_bp_group.md) | C_DUNNING_ID → C_DUNNING_ID | CDUNNING_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_DUNNINGLEVEL](../../source/tables/adempiere.c_dunninglevel.md) | C_DUNNING_ID → C_DUNNING_ID | CDUNNING_CDUNNINGLEVEL |
| ← referenced by | [ADEMPIERE.C_DUNNINGRUN](../../source/tables/adempiere.c_dunningrun.md) | C_DUNNING_ID → C_DUNNING_ID | CDUNNING_CDUNNINGRUN |

```mermaid
erDiagram
  ADEMPIERE_C_DUNNING {
    NUMBER C_DUNNING_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR SENDDUNNINGLETTER
    CHAR ISDEFAULT
    CHAR CREATELEVELSSEQUENTIALLY
    VARCHAR2 C_DUNNING_UU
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
  ADEMPIERE_C_BP_GROUP {
    NUMBER C_BP_GROUP_ID PK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
  }
  ADEMPIERE_C_DUNNINGLEVEL {
    NUMBER C_DUNNINGLEVEL_ID PK
    NUMBER C_DUNNING_ID FK
    NUMBER DUNNING_PRINTFORMAT_ID FK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_C_DUNNINGRUN {
    NUMBER C_DUNNINGRUN_ID PK
    NUMBER C_DUNNINGLEVEL_ID FK
    NUMBER C_DUNNING_ID FK
  }
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
  ADEMPIERE_C_BP_GROUP }o--o| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
  ADEMPIERE_C_DUNNINGLEVEL }o--|| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
  ADEMPIERE_C_DUNNINGRUN }o--o| ADEMPIERE_C_DUNNINGLEVEL : "C_DUNNINGLEVEL_ID"
  ADEMPIERE_C_DUNNINGRUN }o--|| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_DUNNING` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_DUNNING](../../target/silver/tables/adempiere__c_dunning.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_DUNNING_ID` | `ADEMPIERE__C_DUNNING.C_DUNNING_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_DUNNING.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_DUNNING.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_DUNNING.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_DUNNING.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_DUNNING.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_DUNNING.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_DUNNING.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_DUNNING.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_DUNNING.DESCRIPTION` |  |  |
| `SENDDUNNINGLETTER` | `ADEMPIERE__C_DUNNING.SENDDUNNINGLETTER` |  |  |
| `ISDEFAULT` | `ADEMPIERE__C_DUNNING.ISDEFAULT` |  |  |
| `CREATELEVELSSEQUENTIALLY` | `ADEMPIERE__C_DUNNING.CREATELEVELSSEQUENTIALLY` |  |  |
| `C_DUNNING_UU` | `ADEMPIERE__C_DUNNING.C_DUNNING_UU` |  |  |

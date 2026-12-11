---
title: "ADEMPIERE.C_BP_RELATION"
order: 478
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.433de3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BP_RELATION

<!-- ekos:manual id="source-adempiere.c_bp_relation" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BP_RELATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 12 | `C_BPARTNER_LOCATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_ID](../../source/tables/adempiere.c_bpartner_location.md) |  |  |  |
| 13 | `ISSHIPTO` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISBILLTO` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISPAYFROM` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `ISREMITTO` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `C_BPARTNERRELATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 18 | `C_BPARTNERRELATION_LOCATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_ID](../../source/tables/adempiere.c_bpartner_location.md) |  |  |  |
| 19 | `C_BP_RELATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPRELATION |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNERRELATION_ID → C_BPARTNER_ID | CBPARTNER_CBPRELATIONBP |
| → references | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | C_BPARTNER_LOCATION_ID → C_BPARTNER_LOCATION_ID | CBPLOCATION_CBPRELATION |
| → references | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | C_BPARTNERRELATION_LOCATION_ID → C_BPARTNER_LOCATION_ID | CBPLOCATION_CBPRELATIONBP |

```mermaid
erDiagram
  ADEMPIERE_C_BP_RELATION {
    NUMBER C_BP_RELATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    CHAR ISSHIPTO
    CHAR ISBILLTO
    CHAR ISPAYFROM
    CHAR ISREMITTO
    NUMBER C_BPARTNERRELATION_ID FK
    NUMBER C_BPARTNERRELATION_LOCATION_ID FK
    VARCHAR2 C_BP_RELATION_UU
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
  ADEMPIERE_C_BPARTNER_LOCATION {
    NUMBER C_BPARTNER_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
  }
  ADEMPIERE_C_BP_RELATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_RELATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNERRELATION_ID"
  ADEMPIERE_C_BP_RELATION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_BP_RELATION }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNERRELATION_LOCATION_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BP_RELATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_BP_RELATION](../../target/silver/tables/adempiere__c_bp_relation.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BP_RELATION_ID` | `ADEMPIERE__C_BP_RELATION.C_BP_RELATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BP_RELATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BP_RELATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BP_RELATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BP_RELATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BP_RELATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BP_RELATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BP_RELATION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_BP_RELATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BP_RELATION.DESCRIPTION` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__C_BP_RELATION.C_BPARTNER_ID` |  |  |
| `C_BPARTNER_LOCATION_ID` | `ADEMPIERE__C_BP_RELATION.C_BPARTNER_LOCATION_ID` |  |  |
| `ISSHIPTO` | `ADEMPIERE__C_BP_RELATION.ISSHIPTO` |  |  |
| `ISBILLTO` | `ADEMPIERE__C_BP_RELATION.ISBILLTO` |  |  |
| `ISPAYFROM` | `ADEMPIERE__C_BP_RELATION.ISPAYFROM` |  |  |
| `ISREMITTO` | `ADEMPIERE__C_BP_RELATION.ISREMITTO` |  |  |
| `C_BPARTNERRELATION_ID` | `ADEMPIERE__C_BP_RELATION.C_BPARTNERRELATION_ID` |  |  |
| `C_BPARTNERRELATION_LOCATION_ID` | `ADEMPIERE__C_BP_RELATION.C_BPARTNERRELATION_LOCATION_ID` |  |  |
| `C_BP_RELATION_UU` | `ADEMPIERE__C_BP_RELATION.C_BP_RELATION_UU` |  |  |

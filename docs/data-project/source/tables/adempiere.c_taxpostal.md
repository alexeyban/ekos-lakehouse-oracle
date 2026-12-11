---
title: "ADEMPIERE.C_TAXPOSTAL"
order: 626
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d1fc64
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXPOSTAL

<!-- ekos:manual id="source-adempiere.c_taxpostal" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_TAXPOSTAL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_TAX_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_TAX.C_TAX_ID](../../source/tables/adempiere.c_tax.md) |  |  |  |
| 10 | `POSTAL` | `VARCHAR2(10 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `POSTAL_TO` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 12 | `C_TAXPOSTAL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_TAX_ID → C_TAX_ID | CTAX_CTAXPOSTAL |

```mermaid
erDiagram
  ADEMPIERE_C_TAXPOSTAL {
    NUMBER C_TAXPOSTAL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_TAX_ID FK
    VARCHAR2 POSTAL
    VARCHAR2 POSTAL_TO
    VARCHAR2 C_TAXPOSTAL_UU
  }
  ADEMPIERE_C_TAX {
    NUMBER C_TAX_ID PK
    NUMBER PARENT_TAX_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER AD_RULE_ID FK
    NUMBER C_TAXPROVIDER_ID FK
    NUMBER C_COUNTRYGROUPFROM_ID FK
    NUMBER C_COUNTRYGROUPTO_ID FK
  }
  ADEMPIERE_C_TAXPOSTAL }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXPOSTAL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXPOSTAL](../../target/silver/tables/adempiere__c_taxpostal.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_TAXPOSTAL_ID` | `ADEMPIERE__C_TAXPOSTAL.C_TAXPOSTAL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXPOSTAL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXPOSTAL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXPOSTAL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXPOSTAL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXPOSTAL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXPOSTAL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXPOSTAL.UPDATEDBY` |  |  |
| `C_TAX_ID` | `ADEMPIERE__C_TAXPOSTAL.C_TAX_ID` |  |  |
| `POSTAL` | `ADEMPIERE__C_TAXPOSTAL.POSTAL` |  |  |
| `POSTAL_TO` | `ADEMPIERE__C_TAXPOSTAL.POSTAL_TO` |  |  |
| `C_TAXPOSTAL_UU` | `ADEMPIERE__C_TAXPOSTAL.C_TAXPOSTAL_UU` |  |  |

---
title: "ADEMPIERE.M_EDI_INFO"
order: 738
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.de1dc2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_EDI_INFO

<!-- ekos:manual id="source-adempiere.m_edi_info" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_EDI_INFO_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_EDI_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_EDI.M_EDI_ID](../../source/tables/adempiere.m_edi.md) |  |  |  |
| 10 | `INFO` | `CLOB` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_EDI](../../source/tables/adempiere.m_edi.md) | M_EDI_ID → M_EDI_ID | MEDI_EDIINFO |

```mermaid
erDiagram
  ADEMPIERE_M_EDI_INFO {
    NUMBER M_EDI_INFO_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_EDI_ID FK
    CLOB INFO
  }
  ADEMPIERE_M_EDI {
    NUMBER M_EDI_ID PK
    NUMBER C_BP_EDI_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_EDI_INFO }o--|| ADEMPIERE_M_EDI : "M_EDI_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_EDI_INFO` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_EDI_INFO](../../target/silver/tables/adempiere__m_edi_info.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_EDI_INFO_ID` | `ADEMPIERE__M_EDI_INFO.M_EDI_INFO_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_EDI_INFO.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_EDI_INFO.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_EDI_INFO.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_EDI_INFO.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_EDI_INFO.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_EDI_INFO.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_EDI_INFO.UPDATEDBY` |  |  |
| `M_EDI_ID` | `ADEMPIERE__M_EDI_INFO.M_EDI_ID` |  |  |
| `INFO` | `ADEMPIERE__M_EDI_INFO.INFO` |  |  |

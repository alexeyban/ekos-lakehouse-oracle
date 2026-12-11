---
title: "ADEMPIERE.M_SERNOCTLEXCLUDE"
order: 808
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5c5302
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SERNOCTLEXCLUDE

<!-- ekos:manual id="source-adempiere.m_sernoctlexclude" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_SERNOCTLEXCLUDE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_SERNOCTL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_SERNOCTL.M_SERNOCTL_ID](../../source/tables/adempiere.m_sernoctl.md) |  |  |  |
| 10 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 11 | `ISSOTRX` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `M_SERNOCTLEXCLUDE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_MSERNOCTLEXCLUDE |
| → references | [ADEMPIERE.M_SERNOCTL](../../source/tables/adempiere.m_sernoctl.md) | M_SERNOCTL_ID → M_SERNOCTL_ID | MSERNOCTL_MSERNOCTLEXCLUDE |

```mermaid
erDiagram
  ADEMPIERE_M_SERNOCTLEXCLUDE {
    NUMBER M_SERNOCTLEXCLUDE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_SERNOCTL_ID FK
    NUMBER AD_TABLE_ID FK
    CHAR ISSOTRX
    VARCHAR2 M_SERNOCTLEXCLUDE_UU
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_M_SERNOCTL {
    NUMBER M_SERNOCTL_ID PK
  }
  ADEMPIERE_M_SERNOCTLEXCLUDE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_M_SERNOCTLEXCLUDE }o--|| ADEMPIERE_M_SERNOCTL : "M_SERNOCTL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SERNOCTLEXCLUDE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SERNOCTLEXCLUDE](../../target/silver/tables/adempiere__m_sernoctlexclude.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_SERNOCTLEXCLUDE_ID` | `ADEMPIERE__M_SERNOCTLEXCLUDE.M_SERNOCTLEXCLUDE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_SERNOCTLEXCLUDE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SERNOCTLEXCLUDE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SERNOCTLEXCLUDE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_SERNOCTLEXCLUDE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SERNOCTLEXCLUDE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_SERNOCTLEXCLUDE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SERNOCTLEXCLUDE.UPDATEDBY` |  |  |
| `M_SERNOCTL_ID` | `ADEMPIERE__M_SERNOCTLEXCLUDE.M_SERNOCTL_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__M_SERNOCTLEXCLUDE.AD_TABLE_ID` |  |  |
| `ISSOTRX` | `ADEMPIERE__M_SERNOCTLEXCLUDE.ISSOTRX` |  |  |
| `M_SERNOCTLEXCLUDE_UU` | `ADEMPIERE__M_SERNOCTLEXCLUDE.M_SERNOCTLEXCLUDE_UU` |  |  |

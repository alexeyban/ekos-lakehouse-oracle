---
title: "ADEMPIERE.AD_ELEMENT"
order: 135
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d0fa1c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ELEMENT

<!-- ekos:manual id="source-adempiere.ad_element" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `COLUMNNAME` | `VARCHAR2(63 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PRINTNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PO_NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 16 | `PO_PRINTNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 17 | `PO_DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 18 | `PO_HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 19 | `AD_ELEMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `PLACEHOLDER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADELEMENT |
| ← referenced by | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_ELEMENT_ID → AD_ELEMENT_ID | AD_ELEMENT_AD_COLUMN |
| ← referenced by | [ADEMPIERE.AD_ELEMENT_TRL](../../source/tables/adempiere.ad_element_trl.md) | AD_ELEMENT_ID → AD_ELEMENT_ID | ADELEMENT_ADELEMENTTRL |
| ← referenced by | [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md) | AD_ELEMENT_ID → AD_ELEMENT_ID | ADELEMENT_ADINFOCOLUMN |
| ← referenced by | [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md) | AD_ELEMENT_ID → AD_ELEMENT_ID | ADELEMENT_ADPROCESSPARA |
| ← referenced by | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_ELEMENT_ID → AD_ELEMENT_ID | ADELEMENT_ADREFERENCE |
| ← referenced by | [ADEMPIERE.MFA_METHOD](../../source/tables/adempiere.mfa_method.md) | MFA_ELEMENTPRM_ID → AD_ELEMENT_ID | MFAELEMENTPRM_MFAMETHOD |

```mermaid
erDiagram
  ADEMPIERE_AD_ELEMENT {
    NUMBER AD_ELEMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 COLUMNNAME
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 NAME
    VARCHAR2 PRINTNAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 PO_NAME
    VARCHAR2 PO_PRINTNAME
    VARCHAR2 PO_DESCRIPTION
    VARCHAR2 PO_HELP
    VARCHAR2 AD_ELEMENT_UU
    VARCHAR2 PLACEHOLDER
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_ELEMENT_TRL {
    NUMBER AD_ELEMENT_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_AD_INFOCOLUMN {
    NUMBER AD_INFOCOLUMN_ID PK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
  }
  ADEMPIERE_AD_PROCESS_PARA {
    NUMBER AD_PROCESS_PARA_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_FIELDGROUP_ID FK
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_MFA_METHOD {
    NUMBER MFA_METHOD_ID PK
    NUMBER R_MAILTEXT_ID FK
    NUMBER MFA_ELEMENTPRM_ID FK
  }
  ADEMPIERE_AD_ELEMENT }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_ELEMENT : "AD_ELEMENT_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_ELEMENT_TRL }o--|| ADEMPIERE_AD_ELEMENT : "AD_ELEMENT_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--o| ADEMPIERE_AD_ELEMENT : "AD_ELEMENT_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_PROCESS_PARA }o--o| ADEMPIERE_AD_ELEMENT : "AD_ELEMENT_ID"
  ADEMPIERE_AD_PROCESS_PARA }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_PROCESS_PARA }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_PROCESS_PARA }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_REFERENCE }o--o| ADEMPIERE_AD_ELEMENT : "AD_ELEMENT_ID"
  ADEMPIERE_AD_REFERENCE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_MFA_METHOD }o--o| ADEMPIERE_AD_ELEMENT : "MFA_ELEMENTPRM_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ELEMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ELEMENT](../../target/silver/tables/adempiere__ad_element.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ELEMENT_ID` | `ADEMPIERE__AD_ELEMENT.AD_ELEMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ELEMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ELEMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ELEMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ELEMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ELEMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ELEMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ELEMENT.UPDATEDBY` |  |  |
| `COLUMNNAME` | `ADEMPIERE__AD_ELEMENT.COLUMNNAME` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_ELEMENT.ENTITYTYPE` |  |  |
| `NAME` | `ADEMPIERE__AD_ELEMENT.NAME` |  |  |
| `PRINTNAME` | `ADEMPIERE__AD_ELEMENT.PRINTNAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ELEMENT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_ELEMENT.HELP` |  |  |
| `PO_NAME` | `ADEMPIERE__AD_ELEMENT.PO_NAME` |  |  |
| `PO_PRINTNAME` | `ADEMPIERE__AD_ELEMENT.PO_PRINTNAME` |  |  |
| `PO_DESCRIPTION` | `ADEMPIERE__AD_ELEMENT.PO_DESCRIPTION` |  |  |
| `PO_HELP` | `ADEMPIERE__AD_ELEMENT.PO_HELP` |  |  |
| `AD_ELEMENT_UU` | `ADEMPIERE__AD_ELEMENT.AD_ELEMENT_UU` |  |  |
| `PLACEHOLDER` | `ADEMPIERE__AD_ELEMENT.PLACEHOLDER` |  |  |

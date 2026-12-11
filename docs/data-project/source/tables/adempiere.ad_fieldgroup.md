---
title: "ADEMPIERE.AD_FIELDGROUP"
order: 140
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c02e5a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_FIELDGROUP

<!-- ekos:manual id="source-adempiere.ad_fieldgroup" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_FIELDGROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 11 | `FIELDGROUPTYPE` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `ISCOLLAPSEDBYDEFAULT` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `AD_FIELDGROUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADFIELDGROUP |
| ← referenced by | [ADEMPIERE.AD_FIELD](../../source/tables/adempiere.ad_field.md) | AD_FIELDGROUP_ID → AD_FIELDGROUP_ID | ADFIELDGROUP_ADFIELD |
| ← referenced by | [ADEMPIERE.AD_FIELDGROUP_TRL](../../source/tables/adempiere.ad_fieldgroup_trl.md) | AD_FIELDGROUP_ID → AD_FIELDGROUP_ID | ADFIELDGROUP_TRL |
| ← referenced by | [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md) | AD_FIELDGROUP_ID → AD_FIELDGROUP_ID | ADFIELDGROUP_ADPROCESSPARA |
| ← referenced by | [ADEMPIERE.AD_USERDEF_FIELD](../../source/tables/adempiere.ad_userdef_field.md) | AD_FIELDGROUP_ID → AD_FIELDGROUP_ID | ADFIELDGROUP_ADUSERDEFFIELD |
| ← referenced by | [ADEMPIERE.AD_USERDEF_PROC_PARAMETER](../../source/tables/adempiere.ad_userdef_proc_parameter.md) | AD_FIELDGROUP_ID → AD_FIELDGROUP_ID | ADFIELDGROUP_ADUSERDEFPROCPARA |

```mermaid
erDiagram
  ADEMPIERE_AD_FIELDGROUP {
    NUMBER AD_FIELDGROUP_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 FIELDGROUPTYPE
    CHAR ISCOLLAPSEDBYDEFAULT
    VARCHAR2 AD_FIELDGROUP_UU
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_FIELD {
    NUMBER AD_FIELD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER INCLUDED_TAB_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_CHART_ID FK
  }
  ADEMPIERE_AD_FIELDGROUP_TRL {
    NUMBER AD_FIELDGROUP_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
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
  ADEMPIERE_AD_USERDEF_FIELD {
    NUMBER AD_USERDEF_FIELD_ID PK
    NUMBER AD_USERDEF_TAB_ID FK
    NUMBER AD_FIELD_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    NUMBER AD_CHART_ID FK
  }
  ADEMPIERE_AD_USERDEF_PROC_PARAMETER {
    NUMBER AD_USERDEF_PROC_PARAMETER_ID PK
    NUMBER AD_USERDEF_PROC_ID FK
    NUMBER AD_PROCESS_PARA_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDGROUP_ID FK
  }
  ADEMPIERE_AD_FIELDGROUP }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_FIELDGROUP : "AD_FIELDGROUP_ID"
  ADEMPIERE_AD_FIELD }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_FIELDGROUP_TRL }o--|| ADEMPIERE_AD_FIELDGROUP : "AD_FIELDGROUP_ID"
  ADEMPIERE_AD_PROCESS_PARA }o--o| ADEMPIERE_AD_FIELDGROUP : "AD_FIELDGROUP_ID"
  ADEMPIERE_AD_PROCESS_PARA }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_USERDEF_FIELD }o--o| ADEMPIERE_AD_FIELDGROUP : "AD_FIELDGROUP_ID"
  ADEMPIERE_AD_USERDEF_FIELD }o--|| ADEMPIERE_AD_FIELD : "AD_FIELD_ID"
  ADEMPIERE_AD_USERDEF_PROC_PARAMETER }o--o| ADEMPIERE_AD_FIELDGROUP : "AD_FIELDGROUP_ID"
  ADEMPIERE_AD_USERDEF_PROC_PARAMETER }o--|| ADEMPIERE_AD_PROCESS_PARA : "AD_PROCESS_PARA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_FIELDGROUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_FIELDGROUP](../../target/silver/tables/adempiere__ad_fieldgroup.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_FIELDGROUP_ID` | `ADEMPIERE__AD_FIELDGROUP.AD_FIELDGROUP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_FIELDGROUP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_FIELDGROUP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_FIELDGROUP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_FIELDGROUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_FIELDGROUP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_FIELDGROUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_FIELDGROUP.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_FIELDGROUP.NAME` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_FIELDGROUP.ENTITYTYPE` |  |  |
| `FIELDGROUPTYPE` | `ADEMPIERE__AD_FIELDGROUP.FIELDGROUPTYPE` |  |  |
| `ISCOLLAPSEDBYDEFAULT` | `ADEMPIERE__AD_FIELDGROUP.ISCOLLAPSEDBYDEFAULT` |  |  |
| `AD_FIELDGROUP_UU` | `ADEMPIERE__AD_FIELDGROUP.AD_FIELDGROUP_UU` |  |  |

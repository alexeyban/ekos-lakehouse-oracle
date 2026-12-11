---
title: "ADEMPIERE.CM_ACCESSLISTBPGROUP"
order: 409
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4d186d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_ACCESSLISTBPGROUP

<!-- ekos:manual id="source-adempiere.cm_accesslistbpgroup" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_ACCESSPROFILE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_ACCESSPROFILE.CM_ACCESSPROFILE_ID](../../source/tables/adempiere.cm_accessprofile.md) |  |  |  |
| 2 | `C_BP_GROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_BP_GROUP.C_BP_GROUP_ID](../../source/tables/adempiere.c_bp_group.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CM_ACCESSLISTBPGROUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BP_GROUP](../../source/tables/adempiere.c_bp_group.md) | C_BP_GROUP_ID → C_BP_GROUP_ID | CBPGRPUP_CMALISTBPGROUP |
| → references | [ADEMPIERE.CM_ACCESSPROFILE](../../source/tables/adempiere.cm_accessprofile.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMALBPGROUP |

```mermaid
erDiagram
  ADEMPIERE_CM_ACCESSLISTBPGROUP {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER C_BP_GROUP_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 CM_ACCESSLISTBPGROUP_UU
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
  ADEMPIERE_CM_ACCESSPROFILE {
    NUMBER CM_ACCESSPROFILE_ID PK
  }
  ADEMPIERE_CM_ACCESSLISTBPGROUP }o--|| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_CM_ACCESSLISTBPGROUP }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_ACCESSLISTBPGROUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_ACCESSLISTBPGROUP](../../target/silver/tables/adempiere__cm_accesslistbpgroup.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_ACCESSPROFILE_ID` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.CM_ACCESSPROFILE_ID` |  |  |
| `C_BP_GROUP_ID` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.C_BP_GROUP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.UPDATEDBY` |  |  |
| `CM_ACCESSLISTBPGROUP_UU` | `ADEMPIERE__CM_ACCESSLISTBPGROUP.CM_ACCESSLISTBPGROUP_UU` |  |  |

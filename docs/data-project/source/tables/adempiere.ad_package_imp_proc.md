---
title: "ADEMPIERE.AD_PACKAGE_IMP_PROC"
order: 193
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ff3516
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PACKAGE_IMP_PROC

<!-- ekos:manual id="source-adempiere.ad_package_imp_proc" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PACKAGE_IMP_PROC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_OVERRIDE_DICT` | `CHAR(1)` | null |  |  |  |  |  |  |
| 10 | `AD_PACKAGE_DIR` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `AD_PACKAGE_SOURCE` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `AD_PACKAGE_SOURCE_TYPE` | `VARCHAR2(10 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `AD_PACKAGE_IMP_PROC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `DATEPROCESSED` | `DATE` | null | yes |  |  |  |  |  |
| 16 | `P_MSG` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `NAME` | `VARCHAR2(500 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_PACKAGE_IMP](../../source/tables/adempiere.ad_package_imp.md) | AD_PACKAGE_IMP_PROC_ID → AD_PACKAGE_IMP_PROC_ID | ADPACKAGEIMPPROC_ADPACKAGEIMP |

```mermaid
erDiagram
  ADEMPIERE_AD_PACKAGE_IMP_PROC {
    NUMBER AD_PACKAGE_IMP_PROC_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR AD_OVERRIDE_DICT
    VARCHAR2 AD_PACKAGE_DIR
    VARCHAR2 AD_PACKAGE_SOURCE
    VARCHAR2 AD_PACKAGE_SOURCE_TYPE
    CHAR PROCESSING
    VARCHAR2 AD_PACKAGE_IMP_PROC_UU
    DATE DATEPROCESSED
    VARCHAR2 P_MSG
    VARCHAR2 NAME
  }
  ADEMPIERE_AD_PACKAGE_IMP {
    NUMBER AD_PACKAGE_IMP_ID PK
    NUMBER AD_PACKAGE_IMP_PROC_ID FK
  }
  ADEMPIERE_AD_PACKAGE_IMP }o--o| ADEMPIERE_AD_PACKAGE_IMP_PROC : "AD_PACKAGE_IMP_PROC_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_PROC` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PACKAGE_IMP_PROC](../../target/silver/tables/adempiere__ad_package_imp_proc.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PACKAGE_IMP_PROC_ID` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_PACKAGE_IMP_PROC_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.UPDATEDBY` |  |  |
| `AD_OVERRIDE_DICT` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_OVERRIDE_DICT` |  |  |
| `AD_PACKAGE_DIR` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_PACKAGE_DIR` |  |  |
| `AD_PACKAGE_SOURCE` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_PACKAGE_SOURCE` |  |  |
| `AD_PACKAGE_SOURCE_TYPE` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_PACKAGE_SOURCE_TYPE` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.PROCESSING` |  |  |
| `AD_PACKAGE_IMP_PROC_UU` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.AD_PACKAGE_IMP_PROC_UU` |  |  |
| `DATEPROCESSED` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.DATEPROCESSED` |  |  |
| `P_MSG` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.P_MSG` |  |  |
| `NAME` | `ADEMPIERE__AD_PACKAGE_IMP_PROC.NAME` |  |  |

---
title: "ADEMPIERE.AD_SEQUENCE_NO"
order: 253
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b28946
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SEQUENCE_NO

<!-- ekos:manual id="source-adempiere.ad_sequence_no" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_SEQUENCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_SEQUENCE.AD_SEQUENCE_ID](../../source/tables/adempiere.ad_sequence.md) |  |  |  |
| 2 | `CALENDARYEARMONTH` | `VARCHAR2(6 CHAR)` | NOT NULL | yes | PK |  |  |  | Usually 0 - Used, if ADD_Sequence.StartNewYear = Y |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CURRENTNEXT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `AD_SEQUENCE_NO_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SEQUENCE](../../source/tables/adempiere.ad_sequence.md) | AD_SEQUENCE_ID → AD_SEQUENCE_ID | AD_SEQUENCE_SEQUENCENO |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | SEQUENCE_NOCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | SEQUENCE_NOORG |

```mermaid
erDiagram
  ADEMPIERE_AD_SEQUENCE_NO {
    NUMBER AD_SEQUENCE_ID PK,FK
    VARCHAR2 CALENDARYEARMONTH PK "Usually 0 - Used, if ADD_Sequence.StartNewYear = Y"
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID PK,FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER CURRENTNEXT
    VARCHAR2 AD_SEQUENCE_NO_UU
  }
  ADEMPIERE_AD_SEQUENCE {
    NUMBER AD_SEQUENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_SEQUENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SEQUENCE_NO` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_SEQUENCE_NO](../../target/silver/tables/adempiere__ad_sequence_no.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_SEQUENCE_ID` | `ADEMPIERE__AD_SEQUENCE_NO.AD_SEQUENCE_ID` |  |  |
| `CALENDARYEARMONTH` | `ADEMPIERE__AD_SEQUENCE_NO.CALENDARYEARMONTH` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SEQUENCE_NO.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SEQUENCE_NO.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SEQUENCE_NO.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_SEQUENCE_NO.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SEQUENCE_NO.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SEQUENCE_NO.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SEQUENCE_NO.UPDATEDBY` |  |  |
| `CURRENTNEXT` | `ADEMPIERE__AD_SEQUENCE_NO.CURRENTNEXT` |  |  |
| `AD_SEQUENCE_NO_UU` | `ADEMPIERE__AD_SEQUENCE_NO.AD_SEQUENCE_NO_UU` |  |  |

---
title: "ADEMPIERE.C_CHANNEL"
order: 491
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b3f5d8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CHANNEL

<!-- ekos:manual id="source-adempiere.c_channel" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CHANNEL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_PRINTCOLOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTCOLOR.AD_PRINTCOLOR_ID](../../source/tables/adempiere.ad_printcolor.md) |  |  |  |
| 12 | `C_CHANNEL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTCOLOR](../../source/tables/adempiere.ad_printcolor.md) | AD_PRINTCOLOR_ID → AD_PRINTCOLOR_ID | ADPRINTCOLOR_CCHANNEL |
| ← referenced by | [ADEMPIERE.C_CAMPAIGN](../../source/tables/adempiere.c_campaign.md) | C_CHANNEL_ID → C_CHANNEL_ID | CCHANNEL_CCAMPAIGN |

```mermaid
erDiagram
  ADEMPIERE_C_CHANNEL {
    NUMBER C_CHANNEL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_PRINTCOLOR_ID FK
    VARCHAR2 C_CHANNEL_UU
  }
  ADEMPIERE_AD_PRINTCOLOR {
    NUMBER AD_PRINTCOLOR_ID PK
  }
  ADEMPIERE_C_CAMPAIGN {
    NUMBER C_CAMPAIGN_ID PK
    NUMBER C_CHANNEL_ID FK
  }
  ADEMPIERE_C_CHANNEL }o--o| ADEMPIERE_AD_PRINTCOLOR : "AD_PRINTCOLOR_ID"
  ADEMPIERE_C_CAMPAIGN }o--o| ADEMPIERE_C_CHANNEL : "C_CHANNEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CHANNEL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CHANNEL](../../target/silver/tables/adempiere__c_channel.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CHANNEL_ID` | `ADEMPIERE__C_CHANNEL.C_CHANNEL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CHANNEL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CHANNEL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CHANNEL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CHANNEL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CHANNEL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CHANNEL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CHANNEL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_CHANNEL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_CHANNEL.DESCRIPTION` |  |  |
| `AD_PRINTCOLOR_ID` | `ADEMPIERE__C_CHANNEL.AD_PRINTCOLOR_ID` |  |  |
| `C_CHANNEL_UU` | `ADEMPIERE__C_CHANNEL.C_CHANNEL_UU` |  |  |

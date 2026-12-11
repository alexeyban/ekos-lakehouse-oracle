---
title: "ADEMPIERE.W_STORE_TRL"
order: 948
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8e9b0a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_STORE_TRL

<!-- ekos:manual id="source-adempiere.w_store_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_STORE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.W_STORE.W_STORE_ID](../../source/tables/adempiere.w_store.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `WEBINFO` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `WEBPARAM1` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `WEBPARAM2` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `WEBPARAM3` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `WEBPARAM4` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `WEBPARAM5` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `WEBPARAM6` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 18 | `EMAILHEADER` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  | email |  |
| 19 | `EMAILFOOTER` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  | email |  |
| 20 | `W_STORE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | WSTORETRL_ADLANGAUGE |
| → references | [ADEMPIERE.W_STORE](../../source/tables/adempiere.w_store.md) | W_STORE_ID → W_STORE_ID | WSTORE_WSTORETRL |

```mermaid
erDiagram
  ADEMPIERE_W_STORE_TRL {
    NUMBER W_STORE_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISTRANSLATED
    VARCHAR2 WEBINFO
    VARCHAR2 WEBPARAM1
    VARCHAR2 WEBPARAM2
    VARCHAR2 WEBPARAM3
    VARCHAR2 WEBPARAM4
    VARCHAR2 WEBPARAM5
    VARCHAR2 WEBPARAM6
    VARCHAR2 EMAILHEADER
    VARCHAR2 EMAILFOOTER
    VARCHAR2 W_STORE_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_W_STORE {
    NUMBER W_STORE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_W_STORE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_W_STORE_TRL }o--|| ADEMPIERE_W_STORE : "W_STORE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_STORE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_STORE_TRL](../../target/silver/tables/adempiere__w_store_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_STORE_ID` | `ADEMPIERE__W_STORE_TRL.W_STORE_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__W_STORE_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_STORE_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_STORE_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_STORE_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_STORE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_STORE_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_STORE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_STORE_TRL.UPDATEDBY` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__W_STORE_TRL.ISTRANSLATED` |  |  |
| `WEBINFO` | `ADEMPIERE__W_STORE_TRL.WEBINFO` |  |  |
| `WEBPARAM1` | `ADEMPIERE__W_STORE_TRL.WEBPARAM1` |  |  |
| `WEBPARAM2` | `ADEMPIERE__W_STORE_TRL.WEBPARAM2` |  |  |
| `WEBPARAM3` | `ADEMPIERE__W_STORE_TRL.WEBPARAM3` |  |  |
| `WEBPARAM4` | `ADEMPIERE__W_STORE_TRL.WEBPARAM4` |  |  |
| `WEBPARAM5` | `ADEMPIERE__W_STORE_TRL.WEBPARAM5` |  |  |
| `WEBPARAM6` | `ADEMPIERE__W_STORE_TRL.WEBPARAM6` |  |  |
| `EMAILHEADER` | `ADEMPIERE__W_STORE_TRL.EMAILHEADER` |  |  |
| `EMAILFOOTER` | `ADEMPIERE__W_STORE_TRL.EMAILFOOTER` |  |  |
| `W_STORE_TRL_UU` | `ADEMPIERE__W_STORE_TRL.W_STORE_TRL_UU` |  |  |

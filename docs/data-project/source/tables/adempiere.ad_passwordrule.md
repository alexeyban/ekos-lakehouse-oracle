---
title: "ADEMPIERE.AD_PASSWORDRULE"
order: 195
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8f704f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PASSWORDRULE

<!-- ekos:manual id="source-adempiere.ad_passwordrule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_PASSWORDRULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  | credential |  |
| 4 | `ALPHABETICALCHARACTER` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISDICTMATCHBACKWARDS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 8 | `DIGITCHARACTER` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `LOWERCASECHARACTER` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 11 | `MAXLENGTH` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 12 | `MINLENGTH` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `NONALPHANUMERICCHARACTER` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 15 | `NUMERICALSEQUENCE` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 16 | `PATHDICTIONARY` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `REPEATCHARACTERREGEX` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 18 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 19 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 20 | `UPPERCASECHARACTER` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 21 | `ISUSERNAMERULE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 22 | `ISUSINGDICTIONARY` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 23 | `ISWHITESPACE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 24 | `AD_PASSWORDRULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  | credential |  |
| 25 | `ALPHABETICALSEQUENCE` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 26 | `QWERTYSEQUENCE` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 27 | `DAYS_REUSE_PASSWORD` | `NUMBER(10,0)` | null | yes |  |  |  | credential |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_PASSWORDRULE_ID → AD_PASSWORDRULE_ID | ADPASSWORDRULE_ADCLIENT |

```mermaid
erDiagram
  ADEMPIERE_AD_PASSWORDRULE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_PASSWORDRULE_ID PK
    NUMBER ALPHABETICALCHARACTER
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISDICTMATCHBACKWARDS
    NUMBER DIGITCHARACTER
    CHAR ISACTIVE
    NUMBER LOWERCASECHARACTER
    NUMBER MAXLENGTH
    NUMBER MINLENGTH
    VARCHAR2 NAME
    NUMBER NONALPHANUMERICCHARACTER
    NUMBER NUMERICALSEQUENCE
    VARCHAR2 PATHDICTIONARY
    NUMBER REPEATCHARACTERREGEX
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER UPPERCASECHARACTER
    CHAR ISUSERNAMERULE
    CHAR ISUSINGDICTIONARY
    CHAR ISWHITESPACE
    VARCHAR2 AD_PASSWORDRULE_UU
    NUMBER ALPHABETICALSEQUENCE
    NUMBER QWERTYSEQUENCE
    NUMBER DAYS_REUSE_PASSWORD
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_PASSWORDRULE : "AD_PASSWORDRULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PASSWORDRULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PASSWORDRULE](../../target/silver/tables/adempiere__ad_passwordrule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PASSWORDRULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PASSWORDRULE.AD_ORG_ID` |  |  |
| `AD_PASSWORDRULE_ID` | `ADEMPIERE__AD_PASSWORDRULE.AD_PASSWORDRULE_ID` |  |  |
| `ALPHABETICALCHARACTER` | `ADEMPIERE__AD_PASSWORDRULE.ALPHABETICALCHARACTER` |  |  |
| `CREATED` | `ADEMPIERE__AD_PASSWORDRULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PASSWORDRULE.CREATEDBY` |  |  |
| `ISDICTMATCHBACKWARDS` | `ADEMPIERE__AD_PASSWORDRULE.ISDICTMATCHBACKWARDS` |  |  |
| `DIGITCHARACTER` | `ADEMPIERE__AD_PASSWORDRULE.DIGITCHARACTER` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PASSWORDRULE.ISACTIVE` |  |  |
| `LOWERCASECHARACTER` | `ADEMPIERE__AD_PASSWORDRULE.LOWERCASECHARACTER` |  |  |
| `MAXLENGTH` | `ADEMPIERE__AD_PASSWORDRULE.MAXLENGTH` |  |  |
| `MINLENGTH` | `ADEMPIERE__AD_PASSWORDRULE.MINLENGTH` |  |  |
| `NAME` | `ADEMPIERE__AD_PASSWORDRULE.NAME` |  |  |
| `NONALPHANUMERICCHARACTER` | `ADEMPIERE__AD_PASSWORDRULE.NONALPHANUMERICCHARACTER` |  |  |
| `NUMERICALSEQUENCE` | `ADEMPIERE__AD_PASSWORDRULE.NUMERICALSEQUENCE` |  |  |
| `PATHDICTIONARY` | `ADEMPIERE__AD_PASSWORDRULE.PATHDICTIONARY` |  |  |
| `REPEATCHARACTERREGEX` | `ADEMPIERE__AD_PASSWORDRULE.REPEATCHARACTERREGEX` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PASSWORDRULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PASSWORDRULE.UPDATEDBY` |  |  |
| `UPPERCASECHARACTER` | `ADEMPIERE__AD_PASSWORDRULE.UPPERCASECHARACTER` |  |  |
| `ISUSERNAMERULE` | `ADEMPIERE__AD_PASSWORDRULE.ISUSERNAMERULE` |  |  |
| `ISUSINGDICTIONARY` | `ADEMPIERE__AD_PASSWORDRULE.ISUSINGDICTIONARY` |  |  |
| `ISWHITESPACE` | `ADEMPIERE__AD_PASSWORDRULE.ISWHITESPACE` |  |  |
| `AD_PASSWORDRULE_UU` | `ADEMPIERE__AD_PASSWORDRULE.AD_PASSWORDRULE_UU` |  |  |
| `ALPHABETICALSEQUENCE` | `ADEMPIERE__AD_PASSWORDRULE.ALPHABETICALSEQUENCE` |  |  |
| `QWERTYSEQUENCE` | `ADEMPIERE__AD_PASSWORDRULE.QWERTYSEQUENCE` |  |  |
| `DAYS_REUSE_PASSWORD` | `ADEMPIERE__AD_PASSWORDRULE.DAYS_REUSE_PASSWORD` |  |  |

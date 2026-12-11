---
title: "ADEMPIERE.AD_SEQUENCE"
order: 251
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b3e068
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SEQUENCE

<!-- ekos:manual id="source-adempiere.ad_sequence" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_SEQUENCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `VFORMAT` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISAUTOSEQUENCE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `INCREMENTNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `STARTNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `CURRENTNEXT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  | Only used, if StartNewYear = N |
| 16 | `CURRENTNEXTSYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `ISAUDITED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 18 | `ISTABLEID` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 19 | `PREFIX` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `SUFFIX` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `STARTNEWYEAR` | `CHAR(1)` | null | yes |  |  |  |  | Start new for each year with Start |
| 22 | `DATECOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `DECIMALPATTERN` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 24 | `AD_SEQUENCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 25 | `STARTNEWMONTH` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 26 | `ISORGLEVELSEQUENCE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 27 | `ORGCOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | SEQUENCECLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | SEQUENCEORG |
| ← referenced by | [ADEMPIERE.AD_SEQUENCE_AUDIT](../../source/tables/adempiere.ad_sequence_audit.md) | AD_SEQUENCE_ID → AD_SEQUENCE_ID | AD_SEQUENCE_SEQUENCEAUDIT |
| ← referenced by | [ADEMPIERE.AD_SEQUENCE_NO](../../source/tables/adempiere.ad_sequence_no.md) | AD_SEQUENCE_ID → AD_SEQUENCE_ID | AD_SEQUENCE_SEQUENCENO |
| ← referenced by | [ADEMPIERE.C_BP_EDI](../../source/tables/adempiere.c_bp_edi.md) | AD_SEQUENCE_ID → AD_SEQUENCE_ID | ADSEQUENCE_CBPEDI |
| ← referenced by | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | DOCNOSEQUENCE_ID → AD_SEQUENCE_ID | AD_SEQUENCE_DOCTYPEDOC |
| ← referenced by | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | DEFINITESEQUENCE_ID → AD_SEQUENCE_ID | DEFINITESEQUENCE_CDOCTYPE |
| ← referenced by | [ADEMPIERE.C_PAYMENTPROCESSOR](../../source/tables/adempiere.c_paymentprocessor.md) | AD_SEQUENCE_ID → AD_SEQUENCE_ID | ADSEQUENCE_CPAYMENTPROCESSOR |

```mermaid
erDiagram
  ADEMPIERE_AD_SEQUENCE {
    NUMBER AD_SEQUENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 VFORMAT
    CHAR ISAUTOSEQUENCE
    NUMBER INCREMENTNO
    NUMBER STARTNO
    NUMBER CURRENTNEXT "Only used, if StartNewYear = N"
    NUMBER CURRENTNEXTSYS
    CHAR ISAUDITED
    CHAR ISTABLEID
    VARCHAR2 PREFIX
    VARCHAR2 SUFFIX
    CHAR STARTNEWYEAR "Start new for each year with Start"
    VARCHAR2 DATECOLUMN
    VARCHAR2 DECIMALPATTERN
    VARCHAR2 AD_SEQUENCE_UU
    CHAR STARTNEWMONTH
    CHAR ISORGLEVELSEQUENCE
    VARCHAR2 ORGCOLUMN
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
  ADEMPIERE_AD_SEQUENCE_AUDIT {
    NUMBER AD_SEQUENCE_ID PK,FK
    VARCHAR2 DOCUMENTNO PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_SEQUENCE_NO {
    NUMBER AD_SEQUENCE_ID PK,FK
    VARCHAR2 CALENDARYEARMONTH PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID PK,FK
  }
  ADEMPIERE_C_BP_EDI {
    NUMBER C_BP_EDI_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER AD_SEQUENCE_ID FK
  }
  ADEMPIERE_C_DOCTYPE {
    NUMBER C_DOCTYPE_ID PK
    NUMBER C_DOCTYPEPROFORMA_ID FK
    NUMBER C_DOCTYPESHIPMENT_ID FK
    NUMBER C_DOCTYPEINVOICE_ID FK
    NUMBER DOCNOSEQUENCE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_DOCTYPEDIFFERENCE_ID FK
    NUMBER DEFINITESEQUENCE_ID FK
  }
  ADEMPIERE_C_PAYMENTPROCESSOR {
    NUMBER C_PAYMENTPROCESSOR_ID PK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER AD_SEQUENCE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_AD_SEQUENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE_AUDIT }o--|| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
  ADEMPIERE_AD_SEQUENCE_AUDIT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE_AUDIT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BP_EDI }o--|| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_AD_SEQUENCE : "DOCNOSEQUENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_AD_SEQUENCE : "DEFINITESEQUENCE_ID"
  ADEMPIERE_C_PAYMENTPROCESSOR }o--o| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SEQUENCE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1438 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_SEQUENCE](../../target/silver/tables/adempiere__ad_sequence.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_SEQUENCE_ID` | `ADEMPIERE__AD_SEQUENCE.AD_SEQUENCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SEQUENCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SEQUENCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SEQUENCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_SEQUENCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SEQUENCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SEQUENCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SEQUENCE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_SEQUENCE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_SEQUENCE.DESCRIPTION` |  |  |
| `VFORMAT` | `ADEMPIERE__AD_SEQUENCE.VFORMAT` |  |  |
| `ISAUTOSEQUENCE` | `ADEMPIERE__AD_SEQUENCE.ISAUTOSEQUENCE` |  |  |
| `INCREMENTNO` | `ADEMPIERE__AD_SEQUENCE.INCREMENTNO` |  |  |
| `STARTNO` | `ADEMPIERE__AD_SEQUENCE.STARTNO` |  |  |
| `CURRENTNEXT` | `ADEMPIERE__AD_SEQUENCE.CURRENTNEXT` |  |  |
| `CURRENTNEXTSYS` | `ADEMPIERE__AD_SEQUENCE.CURRENTNEXTSYS` |  |  |
| `ISAUDITED` | `ADEMPIERE__AD_SEQUENCE.ISAUDITED` |  |  |
| `ISTABLEID` | `ADEMPIERE__AD_SEQUENCE.ISTABLEID` |  |  |
| `PREFIX` | `ADEMPIERE__AD_SEQUENCE.PREFIX` |  |  |
| `SUFFIX` | `ADEMPIERE__AD_SEQUENCE.SUFFIX` |  |  |
| `STARTNEWYEAR` | `ADEMPIERE__AD_SEQUENCE.STARTNEWYEAR` |  |  |
| `DATECOLUMN` | `ADEMPIERE__AD_SEQUENCE.DATECOLUMN` |  |  |
| `DECIMALPATTERN` | `ADEMPIERE__AD_SEQUENCE.DECIMALPATTERN` |  |  |
| `AD_SEQUENCE_UU` | `ADEMPIERE__AD_SEQUENCE.AD_SEQUENCE_UU` |  |  |
| `STARTNEWMONTH` | `ADEMPIERE__AD_SEQUENCE.STARTNEWMONTH` |  |  |
| `ISORGLEVELSEQUENCE` | `ADEMPIERE__AD_SEQUENCE.ISORGLEVELSEQUENCE` |  |  |
| `ORGCOLUMN` | `ADEMPIERE__AD_SEQUENCE.ORGCOLUMN` |  |  |

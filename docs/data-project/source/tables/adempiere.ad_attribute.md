---
title: "ADEMPIERE.AD_ATTRIBUTE"
order: 107
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a04256
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ATTRIBUTE

User Defined Attributes

<!-- ekos:manual id="source-adempiere.ad_attribute" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  | AD_Table_ID Definition |
| 13 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 14 | `AD_REFERENCE_VALUE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 15 | `AD_VAL_RULE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_VAL_RULE.AD_VAL_RULE_ID](../../source/tables/adempiere.ad_val_rule.md) |  |  |  |
| 16 | `CALLOUT` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 17 | `VALUEMIN` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 18 | `VALUEMAX` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 19 | `DEFAULTVALUE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 20 | `ISREADONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `ISUPDATEABLE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 22 | `ISMANDATORY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `ISENCRYPTED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 24 | `FIELDLENGTH` | `NUMBER(10,0)` | null |  |  |  |  |  | Only for VARCHAR and CHAR |
| 25 | `DISPLAYLENGTH` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 26 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 27 | `VFORMAT` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 28 | `ISSAMELINE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 29 | `ISHEADING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 30 | `ISFIELDONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 31 | `SEQNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 32 | `AD_ATTRIBUTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_VALUE_ID → AD_REFERENCE_ID | ADREFERENCEVALUE_ADATTRIBUTE |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_ADATTRIBUTE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADATTRIBUTE |
| → references | [ADEMPIERE.AD_VAL_RULE](../../source/tables/adempiere.ad_val_rule.md) | AD_VAL_RULE_ID → AD_VAL_RULE_ID | ADVALRULE_ADATTRIBUTE |
| ← referenced by | [ADEMPIERE.AD_ATTRIBUTE_VALUE](../../source/tables/adempiere.ad_attribute_value.md) | AD_ATTRIBUTE_ID → AD_ATTRIBUTE_ID | ADATTRIBUTE_ADATTRIBUTEVALUE |

```mermaid
erDiagram
  ADEMPIERE_AD_ATTRIBUTE {
    NUMBER AD_ATTRIBUTE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER AD_TABLE_ID FK "AD_Table_ID Definition"
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    VARCHAR2 CALLOUT
    VARCHAR2 VALUEMIN
    VARCHAR2 VALUEMAX
    VARCHAR2 DEFAULTVALUE
    CHAR ISREADONLY
    CHAR ISUPDATEABLE
    CHAR ISMANDATORY
    CHAR ISENCRYPTED
    NUMBER FIELDLENGTH "Only for VARCHAR and CHAR"
    NUMBER DISPLAYLENGTH
    VARCHAR2 DISPLAYLOGIC
    VARCHAR2 VFORMAT
    CHAR ISSAMELINE
    CHAR ISHEADING
    CHAR ISFIELDONLY
    NUMBER SEQNO
    VARCHAR2 AD_ATTRIBUTE_UU
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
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
  ADEMPIERE_AD_VAL_RULE {
    NUMBER AD_VAL_RULE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_ATTRIBUTE_VALUE {
    NUMBER AD_ATTRIBUTE_ID PK,FK
    NUMBER RECORD_ID PK
  }
  ADEMPIERE_AD_ATTRIBUTE }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_ATTRIBUTE }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_ATTRIBUTE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_ATTRIBUTE }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
  ADEMPIERE_AD_ATTRIBUTE_VALUE }o--|| ADEMPIERE_AD_ATTRIBUTE : "AD_ATTRIBUTE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ATTRIBUTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ATTRIBUTE](../../target/silver/tables/adempiere__ad_attribute.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ATTRIBUTE_ID` | `ADEMPIERE__AD_ATTRIBUTE.AD_ATTRIBUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ATTRIBUTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ATTRIBUTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ATTRIBUTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ATTRIBUTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ATTRIBUTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ATTRIBUTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ATTRIBUTE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ATTRIBUTE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ATTRIBUTE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_ATTRIBUTE.HELP` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_ATTRIBUTE.AD_TABLE_ID` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__AD_ATTRIBUTE.AD_REFERENCE_ID` |  |  |
| `AD_REFERENCE_VALUE_ID` | `ADEMPIERE__AD_ATTRIBUTE.AD_REFERENCE_VALUE_ID` |  |  |
| `AD_VAL_RULE_ID` | `ADEMPIERE__AD_ATTRIBUTE.AD_VAL_RULE_ID` |  |  |
| `CALLOUT` | `ADEMPIERE__AD_ATTRIBUTE.CALLOUT` |  |  |
| `VALUEMIN` | `ADEMPIERE__AD_ATTRIBUTE.VALUEMIN` |  |  |
| `VALUEMAX` | `ADEMPIERE__AD_ATTRIBUTE.VALUEMAX` |  |  |
| `DEFAULTVALUE` | `ADEMPIERE__AD_ATTRIBUTE.DEFAULTVALUE` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_ATTRIBUTE.ISREADONLY` |  |  |
| `ISUPDATEABLE` | `ADEMPIERE__AD_ATTRIBUTE.ISUPDATEABLE` |  |  |
| `ISMANDATORY` | `ADEMPIERE__AD_ATTRIBUTE.ISMANDATORY` |  |  |
| `ISENCRYPTED` | `ADEMPIERE__AD_ATTRIBUTE.ISENCRYPTED` |  |  |
| `FIELDLENGTH` | `ADEMPIERE__AD_ATTRIBUTE.FIELDLENGTH` |  |  |
| `DISPLAYLENGTH` | `ADEMPIERE__AD_ATTRIBUTE.DISPLAYLENGTH` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_ATTRIBUTE.DISPLAYLOGIC` |  |  |
| `VFORMAT` | `ADEMPIERE__AD_ATTRIBUTE.VFORMAT` |  |  |
| `ISSAMELINE` | `ADEMPIERE__AD_ATTRIBUTE.ISSAMELINE` |  |  |
| `ISHEADING` | `ADEMPIERE__AD_ATTRIBUTE.ISHEADING` |  |  |
| `ISFIELDONLY` | `ADEMPIERE__AD_ATTRIBUTE.ISFIELDONLY` |  |  |
| `SEQNO` | `ADEMPIERE__AD_ATTRIBUTE.SEQNO` |  |  |
| `AD_ATTRIBUTE_UU` | `ADEMPIERE__AD_ATTRIBUTE.AD_ATTRIBUTE_UU` |  |  |

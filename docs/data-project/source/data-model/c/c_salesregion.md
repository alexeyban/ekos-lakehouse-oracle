---
title: "C_SALESREGION"
order: 165
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c141ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_SALESREGION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_SalesRegion`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_salesregion_id` | numeric(10,0) | PK | yes | Sales Region |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `c_salesregion_uu` | character varying(36) |  |  | C_SalesRegion_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_salesregion.c_salesregion_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_salesregion.salesrep_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_bpartner_location.c_salesregion_id → c_salesregion.c_salesregion_id | SET NULL |
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionline.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [C_SALESREGION_TRL](../../../source/data-model/c/c_salesregion_trl.md) | c_salesregion_trl.c_salesregion_id → c_salesregion.c_salesregion_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_salesregion_id → c_salesregion.c_salesregion_id | SET NULL |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.c_salesregion_id → c_salesregion.c_salesregion_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ C_SALESREGION : ""
  C_SALESREGION ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_SALESREGION ||--o{ C_BPARTNER_LOCATION : ""
  C_SALESREGION ||--o{ C_COMMISSIONLINE : ""
  C_SALESREGION ||--o{ C_SALESREGION_TRL : ""
  C_SALESREGION ||--o{ C_VALIDCOMBINATION : ""
  C_SALESREGION ||--o{ FACT_ACCT : ""
  C_SALESREGION ||--o{ FACT_ACCT_SUMMARY : ""
  C_SALESREGION ||--o{ GL_DISTRIBUTION : ""
  C_SALESREGION ||--o{ GL_DISTRIBUTIONLINE : ""
  C_SALESREGION ||--o{ GL_JOURNALLINE : ""
  C_SALESREGION ||--o{ I_FAJOURNAL : ""
  C_SALESREGION ||--o{ I_GLJOURNAL : ""
  C_SALESREGION ||--o{ PA_REPORTCOLUMN : ""
  C_SALESREGION ||--o{ PA_REPORTSOURCE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, insert |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

21 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_SALESREGION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_salesregion.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->

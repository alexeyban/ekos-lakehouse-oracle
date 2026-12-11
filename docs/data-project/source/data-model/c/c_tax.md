---
title: "C_TAX"
order: 176
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e2bf7c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_TAX

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Tax`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_tax_id` | numeric(10,0) | PK | yes | Tax |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `taxindicator` | character varying(10) |  |  | Tax Indicator |  |  |  |
| `isdocumentlevel` | character(1) |  | yes | Document Level |  |  |  |
| `validfrom` | timestamp without time zone |  | yes | Valid from |  |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `requirestaxcertificate` | character(1) |  | yes | Requires Tax Certificate |  |  |  |
| `rate` | numeric |  | yes | Rate |  |  |  |
| `parent_tax_id` | numeric(10,0) |  |  | Parent Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `c_country_id` | numeric(10,0) |  |  | Country |  |  |  |
| `c_region_id` | numeric(10,0) |  |  | Region | [C_REGION](../../../source/data-model/c/c_region.md) |  |  |
| `to_country_id` | numeric(10,0) |  |  | To |  |  |  |
| `to_region_id` | numeric(10,0) |  |  | To | [C_REGION](../../../source/data-model/c/c_region.md) |  |  |
| `c_taxcategory_id` | numeric(10,0) |  | yes | Tax Category | [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `istaxexempt` | character(1) |  | yes | SO Tax exempt |  |  |  |
| `sopotype` | character(1) |  | yes | SO/PO Type |  |  |  |
| `issalestax` | character(1) |  | yes | Sales Tax |  |  |  |
| `ad_rule_id` | numeric(10,0) |  |  | Rule | [AD_RULE](../../../source/data-model/ad/ad_rule.md) |  |  |
| `c_tax_uu` | character varying(36) |  |  | C_Tax_UU |  |  |  |
| `c_taxprovider_id` | numeric(10,0) |  |  | Tax Provider | [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) |  |  |
| `c_countrygroupfrom_id` | numeric(10,0) |  |  | Country Group From | [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) |  |  |
| `c_countrygroupto_id` | numeric(10,0) |  |  | Country Group To | [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) |  |  |
| `taxpostingindicator` | character(1) |  |  | Posting Indicator |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_tax.c_tax_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_tax.c_tax_isdocumentlevel_check` | `isdocumentlevel = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_tax.c_tax_requirestaxcertificate_check` | `requirestaxcertificate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | c_tax.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_tax.c_country_id → c_country.c_country_id | NO ACTION |
| [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) | c_tax.c_countrygroupfrom_id → c_countrygroup.c_countrygroup_id | NO ACTION |
| [C_REGION](../../../source/data-model/c/c_region.md) | c_tax.c_region_id → c_region.c_region_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_tax.parent_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | c_tax.c_taxcategory_id → c_taxcategory.c_taxcategory_id | CASCADE |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | c_tax.c_taxprovider_id → c_taxprovider.c_taxprovider_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_INVOICETAX](../../../source/data-model/c/c_invoicetax.md) | c_invoicetax.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_ORDERTAX](../../../source/data-model/c/c_ordertax.md) | c_ordertax.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_tax.parent_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | c_taxdeclarationline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXDEFINITION](../../../source/data-model/c/c_taxdefinition.md) | c_taxdefinition.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAXPOSTAL](../../../source/data-model/c/c_taxpostal.md) | c_taxpostal.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [C_TAX_ACCT](../../../source/data-model/c/c_tax_acct.md) | c_tax_acct.c_tax_id → c_tax.c_tax_id | CASCADE |
| [C_TAX_TRL](../../../source/data-model/c/c_tax_trl.md) | c_tax_trl.c_tax_id → c_tax.c_tax_id | CASCADE |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_tax_id → c_tax.c_tax_id | NO ACTION |
| `I_INVOICE` | i_invoice.c_tax_id → c_tax.c_tax_id | SET NULL |
| `I_ORDER` | i_order.c_tax_id → c_tax.c_tax_id | SET NULL |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [M_RMATAX](../../../source/data-model/m/m_rmatax.md) | m_rmatax.c_tax_id → c_tax.c_tax_id | NO ACTION |

```mermaid
erDiagram
  AD_RULE ||--o{ C_TAX : ""
  C_COUNTRY ||--o{ C_TAX : ""
  C_COUNTRYGROUP ||--o{ C_TAX : ""
  C_REGION ||--o{ C_TAX : ""
  C_TAX ||--o{ C_INVOICEBATCHLINE : ""
  C_TAX ||--o{ C_INVOICELINE : ""
  C_TAX ||--o{ C_INVOICETAX : ""
  C_TAX ||--o{ C_ORDERLINE : ""
  C_TAX ||--o{ C_ORDERTAX : ""
  C_TAX ||--o{ C_TAX : ""
  C_TAX ||--o{ C_TAXDECLARATIONLINE : ""
  C_TAX ||--o{ C_TAXDEFINITION : ""
  C_TAX ||--o{ C_TAXPOSTAL : ""
  C_TAX ||--o{ C_TAX_ACCT : ""
  C_TAX ||--o{ C_TAX_TRL : ""
  C_TAX ||--o{ FACT_ACCT : ""
  C_TAX ||--o{ I_INVOICE : ""
  C_TAX ||--o{ I_ORDER : ""
  C_TAX ||--o{ M_RMALINE : ""
  C_TAX ||--o{ M_RMATAX : ""
  C_TAXCATEGORY ||--o{ C_TAX : ""
  C_TAXPROVIDER ||--o{ C_TAX : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `c_invoice_linetax_v` | read |  |  |
| routine | `c_invoice_linetax_vt` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |

## Schema history

49 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-29T07:00 | iD10 | `add_column` | TaxPostingIndicator | IDEMPIERE-5057 |
| 2022-03-29T07:00 | iD10 | `add_column` | TaxPostingIndicator | IDEMPIERE-5057 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_tax.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->

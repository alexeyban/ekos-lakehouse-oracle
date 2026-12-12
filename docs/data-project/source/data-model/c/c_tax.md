---
title: "C_TAX"
order: 176
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a67bbd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_TAX

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Tax`, access level 2 - Client.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_tax_id` | Tax | numeric(10,0) | PK | yes |  | Tax identifier |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `taxindicator` | Tax Indicator | character varying(10) |  |  |  | Short form for Tax to be printed on documents |
| `isdocumentlevel` | Document Level | character(1) |  | yes | `Y` yes, `N` no | Tax is calculated on document level (rather than line by line); default `'Y'::bpchar` |
| `validfrom` | Valid from | timestamp without time zone |  | yes |  | Valid from including this date (first day) |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `requirestaxcertificate` | Requires Tax Certificate | character(1) |  | yes | `Y` yes, `N` no | This tax rate requires the Business Partner to be tax exempt; default `'N'::bpchar` |
| `rate` | Rate | numeric |  | yes |  | Rate or Tax or Exchange |
| `parent_tax_id` | Parent Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) |  |  | Parent Tax indicates a tax that is made up of multiple taxes |
| `c_country_id` | Country | numeric(10,0) | → [C_COUNTRY](../../../source/data-model/c/c_country.md) |  |  | Country |
| `c_region_id` | Region | numeric(10,0) | → [C_REGION](../../../source/data-model/c/c_region.md) |  |  | Identifies a geographical Region |
| `to_country_id` | To | numeric(10,0) |  |  |  | Receiving Country |
| `to_region_id` | To | numeric(10,0) | → [C_REGION](../../../source/data-model/c/c_region.md) (code) |  |  | Receiving Region |
| `c_taxcategory_id` | Tax Category | numeric(10,0) | → [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | yes |  | Tax Category |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `istaxexempt` | SO Tax exempt | character(1) |  | yes | `Y` yes, `N` no | Business partner is exempt from tax on sales; default `'N'::bpchar` |
| `sopotype` | SO/PO Type | character(1) |  | yes | `B` Both, `P` Purchase Tax, `S` Sales Tax | Sales Tax applies to sales situations, Purchase Tax to purchase situations; default `'B'::bpchar` |
| `issalestax` | Sales Tax | character(1) |  | yes | `Y` yes, `N` no | This is a sales tax (i.e. not a value added tax); default `'N'::bpchar` |
| `ad_rule_id` | Rule | numeric(10,0) | → [AD_RULE](../../../source/data-model/ad/ad_rule.md) |  |  | Rule |
| `c_tax_uu` | C_Tax_UU | character varying(36) |  |  |  | C_Tax_UU; default `NULL::character varying` |
| `c_taxprovider_id` | Tax Provider | numeric(10,0) | → [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) |  |  | Tax Provider; default `NULL::numeric` |
| `c_countrygroupfrom_id` | Country Group From | numeric(10,0) | → [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) |  |  | Country Group From; default `NULL::numeric` |
| `c_countrygroupto_id` | Country Group To | numeric(10,0) | → [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) (code) |  |  | Country Group To; default `NULL::numeric` |
| `taxpostingindicator` | Posting Indicator | character(1) |  |  | `0` Separate Tax Posting, `1` Distribute Tax with Relevant Expense | Type of input tax (deductible and non deductible); default `'0'::bpchar` |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `SOPOTYPE` | `B` | Both |
| `SOPOTYPE` | `P` | Purchase Tax |
| `SOPOTYPE` | `S` | Sales Tax |
| `TAXPOSTINGINDICATOR` | `0` | Separate Tax Posting |
| `TAXPOSTINGINDICATOR` | `1` | Distribute Tax with Relevant Expense |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 8 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.base.process` |
| routine | `c_invoice_linetax_v` |
| routine | `c_invoice_linetax_vt` |
| routine | `c_order_linetax_v` |
| routine | `c_order_linetax_vt` |
| routine | `rv_fact_adaxa` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_tax.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->

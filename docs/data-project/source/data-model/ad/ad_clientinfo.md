---
title: "AD_CLIENTINFO"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.afc5b4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_CLIENTINFO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ClientInfo`, access level 6 - System - Client.

## Columns

37 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | PK → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isdiscountlineamt` | Discount calculated from Line Amounts | character(1) |  | yes | `Y` yes, `N` no | Payment Discount calculation does not include Taxes and Charges; default `'Y'::bpchar` |
| `c_calendar_id` | Calendar | numeric(10,0) | → [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  |  | Accounting Calendar Name |
| `c_acctschema1_id` | Primary Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  | Primary rules for accounting |
| `c_uom_volume_id` | UOM for Volume | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) (code) |  |  | Standard Unit of Measure for Volume |
| `c_uom_weight_id` | UOM for Weight | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) (code) |  |  | Standard Unit of Measure for Weight |
| `c_uom_length_id` | UOM for Length | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Standard Unit of Measure for Length |
| `c_uom_time_id` | UOM for Time | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) (code) |  |  | Standard Unit of Measure for Time |
| `ad_tree_menu_id` | Menu Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Tree of the menu |
| `ad_tree_org_id` | Organization Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Trees are used for (financial) reporting and security access (via role) |
| `ad_tree_bpartner_id` | BPartner Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Trees are used for (financial) reporting |
| `ad_tree_project_id` | Project Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Trees are used for (financial) reporting |
| `ad_tree_salesregion_id` | Sales Region Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Trees are used for (financial) reporting |
| `ad_tree_product_id` | Product Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Trees are used for (financial) reporting |
| `m_productfreight_id` | Product for Freight | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product for Freight |
| `c_bpartnercashtrx_id` | Template B.Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Business Partner used for creating new Business Partners on the fly |
| `keeplogdays` | Days to keep Log | numeric(10,0) |  |  |  | Number of days to keep the log entries |
| `ad_tree_activity_id` | Activity Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  | Trees are used for (financial) reporting |
| `ad_tree_campaign_id` | Campaign Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Trees are used for (financial) reporting |
| `logo_id` | Logo | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Logo; default `NULL::numeric` |
| `logoreport_id` | Logo Report | numeric(10,0) |  |  |  | Logo Report; default `NULL::numeric` |
| `logoweb_id` | Logo Web | numeric(10,0) |  |  |  | Logo Web; default `NULL::numeric` |
| `ad_clientinfo_uu` | AD_ClientInfo_UU | character varying(36) |  |  |  | AD_ClientInfo_UU; default `NULL::character varying` |
| `ad_storageprovider_id` | Storage Provider | numeric(10,0) | → [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  |  | Storage Provider; default `NULL::numeric` |
| `storagearchive_id` | Archive Store | numeric(10,0) | → [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) (code) |  |  | Archive Store; default `NULL::numeric` |
| `c_chargefreight_id` | Charge for Freight | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Charge for Freight; default `NULL::numeric` |
| `fy_startdate` | Financial Year Start Date | timestamp without time zone |  |  |  | Financial Year Start Date |
| `isconfirmondocclose` | Show Confirmation On Document Action Close | character(1) |  | yes | `Y` yes, `N` no | Show Confirmation On Document Action Close; default `'N'::bpchar` |
| `isconfirmondocvoid` | Show Confirmation On Document Action Void | character(1) |  | yes | `Y` yes, `N` no | Show Confirmation On Document Action Void; default `'N'::bpchar` |
| `storageimage_id` | Image Store | numeric(10,0) | → [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) (code) |  |  | Storage provider for Image; default `NULL::numeric` |
| `timezone` | Time Zone | character varying(60) |  |  |  | Time zone name; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_clientinfo.ad_clientinfo_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_clientinfo.ad_clientinfo_isconfirmondocclose_check` | `isconfirmondocclose = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_clientinfo.ad_clientinfo_isconfirmondocvoid_check` | `isconfirmondocvoid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_clientinfo.ad_clientinfo_isdiscountlineamt_check` | `isdiscountlineamt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_clientinfo.ad_client_id → ad_client.ad_client_id | CASCADE |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_clientinfo.logo_id → ad_image.ad_image_id | NO ACTION |
| [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) | ad_clientinfo.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | ad_clientinfo.ad_tree_activity_id → ad_tree.ad_tree_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | ad_clientinfo.c_acctschema1_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | ad_clientinfo.c_bpartnercashtrx_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | ad_clientinfo.c_calendar_id → c_calendar.c_calendar_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | ad_clientinfo.c_chargefreight_id → c_charge.c_charge_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | ad_clientinfo.c_uom_length_id → c_uom.c_uom_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | ad_clientinfo.m_productfreight_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_CLIENTINFO : ""
  AD_IMAGE ||--o{ AD_CLIENTINFO : ""
  AD_STORAGEPROVIDER ||--o{ AD_CLIENTINFO : ""
  AD_TREE ||--o{ AD_CLIENTINFO : ""
  C_ACCTSCHEMA ||--o{ AD_CLIENTINFO : ""
  C_BPARTNER ||--o{ AD_CLIENTINFO : ""
  C_CALENDAR ||--o{ AD_CLIENTINFO : ""
  C_CHARGE ||--o{ AD_CLIENTINFO : ""
  C_UOM ||--o{ AD_CLIENTINFO : ""
  M_PRODUCT ||--o{ AD_CLIENTINFO : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `c_dunning_header_v` | read |
| routine | `c_dunning_header_vt` | read |
| routine | `c_invoice_header_v` | read |
| routine | `c_invoice_header_vt` | read |
| routine | `c_order_header_v` | read |
| routine | `c_order_header_vt` | read |
| routine | `c_payselection_check_v` | read |
| routine | `c_payselection_check_vt` | read |
| routine | `c_project_header_v` | read |
| routine | `c_project_header_vt` | read |
| routine | [currencyBase](../../../source/logic/currencybase.md) | read |
| routine | [currencyConvertInvoice](../../../source/logic/currencyconvertinvoice.md) | read |
| routine | [currencyConvertPayment](../../../source/logic/currencyconvertpayment.md) | read |
| routine | `dd_order_header_v` | read |
| routine | `dd_order_header_vt` | read |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) | read |
| routine | `m_inout_header_v` | read |
| routine | `m_inout_header_vt` | read |
| routine | `m_packagelines_avail_v` | read |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) | read |
| routine | [paymenttermDiscount](../../../source/logic/paymenttermdiscount.md) | read |
| routine | `pp_order_bom_header_v` | read |
| routine | `pp_order_bom_header_vt` | read |
| routine | `pp_order_header_v` | read |
| routine | `pp_order_header_vt` | read |
| routine | `pp_order_workflow_header_v` | read |
| routine | `pp_order_workflow_header_vt` | read |
| routine | `pp_product_bom_header_v` | read |
| routine | `pp_product_bom_header_vt` | read |
| routine | `rv_fact_adaxa` | read |

## Schema history

71 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-24T08:30 | iD10 | `add_column` | TimeZone | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `add_column` | TimeZone | IDEMPIERE-5093 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_clientinfo.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->

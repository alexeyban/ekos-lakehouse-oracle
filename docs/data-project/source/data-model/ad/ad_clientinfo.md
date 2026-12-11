---
title: "AD_CLIENTINFO"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6816cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_CLIENTINFO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ClientInfo`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) | PK | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `isdiscountlineamt` | character(1) |  | yes | Discount calculated from Line Amounts |  |  |  |
| `c_calendar_id` | numeric(10,0) |  |  | Calendar | [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  |  |
| `c_acctschema1_id` | numeric(10,0) |  |  | Primary Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `c_uom_volume_id` | numeric(10,0) |  |  | UOM for Volume | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_uom_weight_id` | numeric(10,0) |  |  | UOM for Weight | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_uom_length_id` | numeric(10,0) |  |  | UOM for Length | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `c_uom_time_id` | numeric(10,0) |  |  | UOM for Time | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `ad_tree_menu_id` | numeric(10,0) |  |  | Menu Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_org_id` | numeric(10,0) |  |  | Organization Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_bpartner_id` | numeric(10,0) |  |  | BPartner Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_project_id` | numeric(10,0) |  |  | Project Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_salesregion_id` | numeric(10,0) |  |  | Sales Region Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_product_id` | numeric(10,0) |  |  | Product Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `m_productfreight_id` | numeric(10,0) |  |  | Product for Freight | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `c_bpartnercashtrx_id` | numeric(10,0) |  |  | Template B.Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `keeplogdays` | numeric(10,0) |  |  | Days to keep Log |  |  |  |
| `ad_tree_activity_id` | numeric(10,0) |  |  | Activity Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ad_tree_campaign_id` | numeric(10,0) |  |  | Campaign Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `logo_id` | numeric(10,0) |  |  | Logo |  |  |  |
| `logoreport_id` | numeric(10,0) |  |  | Logo Report |  |  |  |
| `logoweb_id` | numeric(10,0) |  |  | Logo Web |  |  |  |
| `ad_clientinfo_uu` | character varying(36) |  |  | AD_ClientInfo_UU |  |  |  |
| `ad_storageprovider_id` | numeric(10,0) |  |  | Storage Provider | [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  |  |
| `storagearchive_id` | numeric(10,0) |  |  | Archive Store | [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  |  |
| `c_chargefreight_id` | numeric(10,0) |  |  | Charge for Freight | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `fy_startdate` | timestamp without time zone |  |  | Financial Year Start Date |  |  |  |
| `isconfirmondocclose` | character(1) |  | yes | Show Confirmation On Document Action Close |  |  |  |
| `isconfirmondocvoid` | character(1) |  | yes | Show Confirmation On Document Action Void |  |  |  |
| `storageimage_id` | numeric(10,0) |  |  | Image Store | [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  |  |
| `timezone` | character varying(60) |  |  | Time Zone |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `c_dunning_header_v` | read |  |  |
| routine | `c_dunning_header_vt` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_header_vt` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_order_header_vt` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `c_payselection_check_vt` | read |  |  |
| routine | `c_project_header_v` | read |  |  |
| routine | `c_project_header_vt` | read |  |  |
| routine | [currencyBase](../../../source/logic/currencybase.md) | read |  |  |
| routine | [currencyConvertInvoice](../../../source/logic/currencyconvertinvoice.md) | read |  |  |
| routine | [currencyConvertPayment](../../../source/logic/currencyconvertpayment.md) | read |  |  |
| routine | `dd_order_header_v` | read |  |  |
| routine | `dd_order_header_vt` | read |  |  |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) | read |  |  |
| routine | `m_inout_header_v` | read |  |  |
| routine | `m_inout_header_vt` | read |  |  |
| routine | `m_packagelines_avail_v` | read |  |  |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) | read |  |  |
| routine | [paymenttermDiscount](../../../source/logic/paymenttermdiscount.md) | read |  |  |
| routine | `pp_order_bom_header_v` | read |  |  |
| routine | `pp_order_bom_header_vt` | read |  |  |
| routine | `pp_order_header_v` | read |  |  |
| routine | `pp_order_header_vt` | read |  |  |
| routine | `pp_order_workflow_header_v` | read |  |  |
| routine | `pp_order_workflow_header_vt` | read |  |  |
| routine | `pp_product_bom_header_v` | read |  |  |
| routine | `pp_product_bom_header_vt` | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.ad_clientinfo.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->

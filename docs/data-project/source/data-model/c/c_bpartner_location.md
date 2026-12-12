---
title: "C_BPARTNER_LOCATION"
order: 26
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b3fdcb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BPARTNER_LOCATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BPartner_Location`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | PK | yes |  | Identifies the (ship to) address for this Business Partner |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `isbillto` | Invoice Address | character(1) |  | yes | `Y` yes, `N` no | Business Partner Invoice/Bill Address; default `'Y'::bpchar` |
| `isshipto` | Ship Address | character(1) |  | yes | `Y` yes, `N` no | Business Partner Shipment Address; default `'Y'::bpchar` |
| `ispayfrom` | Pay-From | character(1) |  | yes | `Y` yes, `N` no | Business Partner can pay invoices from the related Business Partner; default `'Y'::bpchar` |
| `isremitto` | Remit-To Address | character(1) |  | yes | `Y` yes, `N` no | Business Partner payment address; default `'Y'::bpchar` |
| `phone` | Phone | character varying(40) |  |  |  | Identifies a telephone number; ⚠️ may hold personal data (phone) |
| `phone2` | 2nd Phone | character varying(40) |  |  |  | Identifies an alternate telephone number.; ⚠️ may hold personal data (phone) |
| `fax` | Fax | character varying(40) |  |  |  | Facsimile number |
| `isdn` | ISDN | character varying(40) |  |  |  | ISDN or modem line |
| `c_salesregion_id` | Sales Region | numeric(10,0) | → [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  | Sales coverage region |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address |
| `c_bpartner_location_uu` | C_BPartner_Location_UU | character varying(36) |  |  |  | C_BPartner_Location_UU; default `NULL::character varying` |
| `customeraddressid` | Customer Address ID | character varying(60) |  |  |  | Customer Address ID; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `ispreservecustomname` | Preserve custom name | character(1) |  | yes | `Y` yes, `N` no | Preserve custom name; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `c_bpartner_location.c_bpartner_location_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner_location.c_bpartner_location_isbillto_check` | `isbillto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner_location.c_bpartner_location_ispayfrom_check` | `ispayfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner_location.c_bpartner_location_ispreservecustomname_check` | `ispreservecustomname = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner_location.c_bpartner_location_isremitto_check` | `isremitto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner_location.c_bpartner_location_isshipto_check` | `isshipto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_bpartner_location.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_bpartner_location.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner_location.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_bpartner_location.c_location_id → c_location.c_location_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | c_bpartner_location.c_salesregion_id → c_salesregion.c_salesregion_id | SET NULL |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_BP_RELATION](../../../source/data-model/c/c_bp_relation.md) | c_bp_relation.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) | c_bp_shippingacct.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | c_dunningrunentry.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_RFQ](../../../source/data-model/c/c_rfq.md) | c_rfq.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | c_rfqresponse.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_RFQ_TOPICSUBSCRIBER](../../../source/data-model/c/c_rfq_topicsubscriber.md) | c_rfq_topicsubscriber.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| `I_ASSET` | i_asset.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| `I_BPARTNER` | i_bpartner.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | SET NULL |
| `I_INVOICE` | i_invoice.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | SET NULL |
| `I_ORDER` | i_order.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | SET NULL |
| [M_DISTRIBUTIONLISTLINE](../../../source/data-model/m/m_distributionlistline.md) | m_distributionlistline.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [M_DISTRIBUTIONRUN](../../../source/data-model/m/m_distributionrun.md) | m_distributionrun.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.dropship_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [M_PACKAGE](../../../source/data-model/m/m_package.md) | m_package.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.bill_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| `T_DISTRIBUTIONRUNDETAIL` | t_distributionrundetail.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_BPARTNER_LOCATION : ""
  AD_ORG ||--o{ C_BPARTNER_LOCATION : ""
  C_BPARTNER ||--o{ C_BPARTNER_LOCATION : ""
  C_BPARTNER_LOCATION ||--o{ AD_USER : ""
  C_BPARTNER_LOCATION ||--o{ A_ASSET : ""
  C_BPARTNER_LOCATION ||--o{ A_ASSET_CHANGE : ""
  C_BPARTNER_LOCATION ||--o{ C_BP_RELATION : ""
  C_BPARTNER_LOCATION ||--o{ C_BP_SHIPPINGACCT : ""
  C_BPARTNER_LOCATION ||--o{ C_DUNNINGRUNENTRY : ""
  C_BPARTNER_LOCATION ||--o{ C_INVOICE : ""
  C_BPARTNER_LOCATION ||--o{ C_INVOICEBATCHLINE : ""
  C_BPARTNER_LOCATION ||--o{ C_ORDER : ""
  C_BPARTNER_LOCATION ||--o{ C_ORDERLINE : ""
  C_BPARTNER_LOCATION ||--o{ C_PROJECT : ""
  C_BPARTNER_LOCATION ||--o{ C_RFQ : ""
  C_BPARTNER_LOCATION ||--o{ C_RFQRESPONSE : ""
  C_BPARTNER_LOCATION ||--o{ C_RFQ_TOPICSUBSCRIBER : ""
  C_BPARTNER_LOCATION ||--o{ DD_ORDER : ""
  C_BPARTNER_LOCATION ||--o{ I_ASSET : ""
  C_BPARTNER_LOCATION ||--o{ I_BPARTNER : ""
  C_BPARTNER_LOCATION ||--o{ I_INVOICE : ""
  C_BPARTNER_LOCATION ||--o{ I_ORDER : ""
  C_BPARTNER_LOCATION ||--o{ M_DISTRIBUTIONLISTLINE : ""
  C_BPARTNER_LOCATION ||--o{ M_DISTRIBUTIONRUN : ""
  C_BPARTNER_LOCATION ||--o{ M_INOUT : ""
  C_BPARTNER_LOCATION ||--o{ M_MOVEMENT : ""
  C_BPARTNER_LOCATION ||--o{ M_PACKAGE : ""
  C_LOCATION ||--o{ C_BPARTNER_LOCATION : ""
  C_SALESREGION ||--o{ C_BPARTNER_LOCATION : ""
```

2 more neighbour(s) not drawn.

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 27 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui.zk` |
| routine | `C_ORDER_HEADER_V` |
| routine | `C_ORDER_HEADER_VT` |
| routine | `M_INOUT_HEADER_V` |
| routine | `M_INOUT_HEADER_VT` |
| routine | [bpartnerRemitLocation](../../../source/logic/bpartnerremitlocation.md) |
| routine | `c_dunning_header_v` |
| routine | `c_dunning_header_vt` |
| routine | `c_invoice_header_v` |
| routine | `c_invoice_header_vt` |
| routine | `c_order_header_v` |
| routine | `c_order_header_vt` |
| routine | `c_order_linetax_v` |
| routine | `c_order_linetax_vt` |
| routine | `c_project_header_v` |
| routine | `c_project_header_vt` |
| routine | `c_rfqresponse_v` |
| routine | `c_rfqresponse_vt` |
| routine | `dd_order_header_v` |
| routine | `dd_order_header_vt` |
| routine | `m_inout_header_v` |
| routine | `m_inout_header_vt` |
| routine | `rv_bpartner` |
| routine | `rv_c_invoice` |

## Schema history

37 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISDN | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_Location_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bpartner_location.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->

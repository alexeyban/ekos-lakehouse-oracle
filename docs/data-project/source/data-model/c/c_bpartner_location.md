---
title: "C_BPARTNER_LOCATION"
order: 26
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.427de1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BPARTNER_LOCATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BPartner_Location`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bpartner_location_id` | numeric(10,0) | PK | yes | Partner Location |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `isbillto` | character(1) |  | yes | Invoice Address |  |  |  |
| `isshipto` | character(1) |  | yes | Ship Address |  |  |  |
| `ispayfrom` | character(1) |  | yes | Pay-From |  |  |  |
| `isremitto` | character(1) |  | yes | Remit-To Address |  |  |  |
| `phone` | character varying(40) |  |  | Phone |  |  |  |
| `phone2` | character varying(40) |  |  | 2nd Phone |  |  |  |
| `fax` | character varying(40) |  |  | Fax |  |  |  |
| `isdn` | character varying(40) |  |  | ISDN |  |  |  |
| `c_salesregion_id` | numeric(10,0) |  |  | Sales Region | [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_bpartner_location_uu` | character varying(36) |  |  | C_BPartner_Location_UU |  |  |  |
| `customeraddressid` | character varying(60) |  |  | Customer Address ID |  |  |  |
| `ispreservecustomname` | character(1) |  | yes | Preserve custom name |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `C_ORDER_HEADER_V` | read |  |  |
| routine | `C_ORDER_HEADER_VT` | read |  |  |
| routine | `M_INOUT_HEADER_V` | read |  |  |
| routine | `M_INOUT_HEADER_VT` | read |  |  |
| routine | [bpartnerRemitLocation](../../../source/logic/bpartnerremitlocation.md) | read |  |  |
| routine | `c_dunning_header_v` | read |  |  |
| routine | `c_dunning_header_vt` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_header_vt` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_order_header_vt` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | `c_project_header_v` | read |  |  |
| routine | `c_project_header_vt` | read |  |  |
| routine | `c_rfqresponse_v` | read |  |  |
| routine | `c_rfqresponse_vt` | read |  |  |
| routine | `dd_order_header_v` | read |  |  |
| routine | `dd_order_header_vt` | read |  |  |
| routine | `m_inout_header_v` | read |  |  |
| routine | `m_inout_header_vt` | read |  |  |
| routine | `rv_bpartner` | read |  |  |
| routine | `rv_c_invoice` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_bpartner_location.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->

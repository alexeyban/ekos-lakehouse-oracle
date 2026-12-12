---
title: "Data dictionary — OTHER"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.f1f247
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — OTHER

Every column of area **OTHER**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [DBREPLICASYNCVERIFIER](../../source/data-model/other/dbreplicasyncverifier.md) | `lastupdate` | timestamp without time zone | yes | timestamp |  |  |  |
| [DUAL](../../source/data-model/other/dual.md) | `dummy` | CHAR | yes | text |  |  |  |
| [TEST](../../source/data-model/other/test.md) | `test_id` | numeric(10,0) | no | identifier | Test ID | Test ID |  |
| [TEST](../../source/data-model/other/test.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [TEST](../../source/data-model/other/test.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [TEST](../../source/data-model/other/test.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [TEST](../../source/data-model/other/test.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [TEST](../../source/data-model/other/test.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [TEST](../../source/data-model/other/test.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [TEST](../../source/data-model/other/test.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [TEST](../../source/data-model/other/test.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [TEST](../../source/data-model/other/test.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [TEST](../../source/data-model/other/test.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [TEST](../../source/data-model/other/test.md) | `t_integer` | numeric(10,0) | yes | number | Integer | Integer |  |
| [TEST](../../source/data-model/other/test.md) | `t_number` | numeric | yes | number | Number | Number |  |
| [TEST](../../source/data-model/other/test.md) | `t_date` | timestamp without time zone | yes | timestamp | Date | Date |  |
| [TEST](../../source/data-model/other/test.md) | `t_datetime` | timestamp without time zone | yes | timestamp | DateTime | DateTime |  |
| [TEST](../../source/data-model/other/test.md) | `c_uom_id` | numeric(10,0) | yes | identifier | UOM | Unit of Measure | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [TEST](../../source/data-model/other/test.md) | `t_qty` | numeric | yes | quantity | Qty | Qty |  |
| [TEST](../../source/data-model/other/test.md) | `c_currency_id` | numeric(10,0) | yes | identifier | Currency | The Currency for this record | → [C_CURRENCY](../../source/data-model/c/c_currency.md) |
| [TEST](../../source/data-model/other/test.md) | `t_amount` | numeric | yes | amount | Amount | Amount |  |
| [TEST](../../source/data-model/other/test.md) | `c_location_id` | numeric(10,0) | yes | identifier | Address | Location or Address | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [TEST](../../source/data-model/other/test.md) | `account_acct` | numeric(10,0) | yes | identifier | Account_Acct | Account_Acct | → [C_VALIDCOMBINATION](../../source/data-model/c/c_validcombination.md) |
| [TEST](../../source/data-model/other/test.md) | `c_payment_id` | numeric(10,0) | yes | identifier | Payment | Payment identifier | → [C_PAYMENT](../../source/data-model/c/c_payment.md) |
| [TEST](../../source/data-model/other/test.md) | `m_product_id` | numeric(10,0) | yes | identifier | Product | Product, Service, Item | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [TEST](../../source/data-model/other/test.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [TEST](../../source/data-model/other/test.md) | `m_locator_id` | numeric(10,0) | yes | identifier | Locator | Warehouse Locator | → [M_LOCATOR](../../source/data-model/m/m_locator.md) |
| [TEST](../../source/data-model/other/test.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [TEST](../../source/data-model/other/test.md) | `binarydata` | bytea | yes | other | Binary Data | Binary Data |  |
| [TEST](../../source/data-model/other/test.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [TEST](../../source/data-model/other/test.md) | `characterdata` | text | yes | text | Character Data | Long Character Field |  |
| [TEST](../../source/data-model/other/test.md) | `test_uu` | character varying(36) | yes | text | Test_UU | Test_UU |  |
| [TEST](../../source/data-model/other/test.md) | `color` | character varying(7) | yes | text | Color | Color |  |
| [TEST](../../source/data-model/other/test.md) | `t_timestamp` | timestamp with time zone | yes | timestamp | Timestamp | Timestamp with time zone |  |
| [TEST](../../source/data-model/other/test.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [TEST](../../source/data-model/other/test.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [TEST](../../source/data-model/other/test.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [TEST](../../source/data-model/other/test.md) | `jsondata` | json | yes | other | JSON Data | The json field stores json data. |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [TESTUU](../../source/data-model/other/testuu.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [TESTUU](../../source/data-model/other/testuu.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [TESTUU](../../source/data-model/other/testuu.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [TESTUU](../../source/data-model/other/testuu.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `testuu_uu` | character varying(36) | no | identifier | Test UU | Test UU |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [TESTUU](../../source/data-model/other/testuu.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `alttestuu_uu` | character varying(36) | yes | identifier | Alternate Test UU | Alternate Test UU | → [TESTUU](../../source/data-model/other/testuu.md) |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `testuudet_uu` | character varying(36) | no | identifier | TestUUDet_UU | TestUUDet_UU |  |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `testuu_uu` | character varying(36) | no | text | Test UU | Test UU |  |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [TESTUUDET](../../source/data-model/other/testuudet.md) | `testuu_uus` | character varying(2000) | yes | text | Multi Test UU | Multi Test UU |  |

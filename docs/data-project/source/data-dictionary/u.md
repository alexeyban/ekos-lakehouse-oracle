---
title: "Data dictionary — U"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.7b444d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — U

Every column of area **U**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `u_blacklistcheque_id` | numeric(10,0) | no | identifier |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `bankname` | character varying(120) | no | text |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `chequeno` | character varying(120) | no | text |  |  |  |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `u_blacklistcheque_uu` | character varying(36) | yes | text |  |  |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `autolock` | character(1) | no | flag | Auto Lock | Whether to automatically lock the terminal when till is closed | `Y`, `N`<br>check `autolock = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `card_bankaccount_id` | numeric(10,0) | yes | identifier | Card Bank Account | Bank Account on which card transactions will be processed | → [C_BANKACCOUNT](../../source/data-model/c/c_bankaccount.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `cardtransferbankaccount_id` | numeric(10,0) | yes | identifier | Transfer Card trx to | Bank account on which to transfer Card transactions | → [C_BANKACCOUNT](../../source/data-model/c/c_bankaccount.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `cardtransfercashbook_id` | numeric(10,0) | yes | identifier | Transfer Card trx to | Cash Book on which to transfer all Card transactions | → [C_CASHBOOK](../../source/data-model/c/c_cashbook.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `cardtransfertype` | character(1) | yes | code | Card Transfer Type | Card Transfer Type | `B` = Bank Account; `C` = CashBook |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `cashbooktransfertype` | character(1) | no | code | Cash Book Transfer Type | Where the money in the cash book should be transferred to. Either a Bank Account or another Cash Book | `B` = Bank Account; `C` = CashBook |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `cashtransferbankaccount_id` | numeric(10,0) | yes | identifier | Transfer Cash trx to | Bank Account on which to transfer all Cash transactions | → [C_BANKACCOUNT](../../source/data-model/c/c_bankaccount.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `cashtransfercashbook_id` | numeric(10,0) | yes | identifier | Transfer Cash trx to | Cash Book on which to transfer all Cash transactions | → [C_CASHBOOK](../../source/data-model/c/c_cashbook.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `c_cashbook_id` | numeric(10,0) | no | identifier | Cash Book | Cash Book for recording petty cash transactions | → [C_CASHBOOK](../../source/data-model/c/c_cashbook.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `c_cashbpartner_id` | numeric(10,0) | no | identifier | Cash BPartner | BPartner to be used for Cash transactions | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `check_bankaccount_id` | numeric(10,0) | yes | identifier | Check Bank Account | Bank Account to be used for processing Check transactions | → [C_BANKACCOUNT](../../source/data-model/c/c_bankaccount.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `checktransferbankaccount_id` | numeric(10,0) | yes | identifier | Transfer Check trx to | Bank account on which to transfer Check transactions | → [C_BANKACCOUNT](../../source/data-model/c/c_bankaccount.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `checktransfercashbook_id` | numeric(10,0) | yes | identifier | Transfer Check trx to | Cash Book on which to transfer all Check transactions | → [C_CASHBOOK](../../source/data-model/c/c_cashbook.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `checktransfertype` | character(1) | yes | code | Check Transfer Type | Check Transfer Type | `B` = Bank Account; `C` = CashBook |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `c_templatebpartner_id` | numeric(10,0) | yes | identifier | Template BPartner | BPartner that is to be used as template when new customers are created | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `lastlocktime` | timestamp without time zone | yes | timestamp | Last Lock Time | Last time at which the terminal was locked |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `locked` | character(1) | yes | flag | Locked | Whether the terminal is locked | `Y`, `N`<br>check `locked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `locktime` | numeric(10,0) | yes | number | Lock Time | Time in minutes the terminal should be kept in a locked state. |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `m_warehouse_id` | numeric(10,0) | yes | identifier | Warehouse | Storage Warehouse and Service Point | → [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `po_pricelist_id` | numeric(10,0) | yes | identifier | Purchase Price List | Price List used by this Business Partner | → [M_PRICELIST](../../source/data-model/m/m_pricelist.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `printername` | character varying(60) | yes | text | Printer Name | Name of the Printer |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `salesrep_id` | numeric(10,0) | yes | identifier | Sales Representative | Sales Representative or Company Agent | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `so_pricelist_id` | numeric(10,0) | yes | identifier | Sales Price List | Sales Price List | → [M_PRICELIST](../../source/data-model/m/m_pricelist.md) |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `unlockingtime` | timestamp without time zone | yes | timestamp | Unlocking Time | Time at which the terminal should be unlocked |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `u_posterminal_id` | numeric(10,0) | no | identifier | POS Terminal | POS Terminal |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [U_POSTERMINAL](../../source/data-model/u/u_posterminal.md) | `u_posterminal_uu` | character varying(36) | yes | text | U_POSTerminal_UU | U_POSTerminal_UU |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `u_rolemenu_id` | numeric(10,0) | no | identifier | Role Menu | Role Menu |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `u_webmenu_id` | numeric(10,0) | no | identifier | Web Menu | Web Menu | → [U_WEBMENU](../../source/data-model/u/u_webmenu.md) |
| [U_ROLEMENU](../../source/data-model/u/u_rolemenu.md) | `u_rolemenu_uu` | character varying(36) | yes | text | U_RoleMenu_UU | U_RoleMenu_UU |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `u_webmenu_id` | numeric(10,0) | no | identifier | Web Menu | Web Menu |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `name` | character varying(120) | no | text | Name | Alphanumeric identifier of the entity |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `menulink` | character varying(510) | no | text | Menu Link | Menu Link |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `module` | character varying(120) | no | text | Module | Module |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `parentmenu_id` | numeric(10,0) | yes | identifier | Parent Menu | Parent Menu | → [U_WEBMENU](../../source/data-model/u/u_webmenu.md) |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `hassubmenu` | character(1) | no | flag | Has SubMenu | Has SubMenu | `Y`, `N`<br>check `hassubmenu = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `description` | character varying(200) | yes | text | Description | Optional short description of the record |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `imagelink` | character varying(510) | yes | text | Image Link | Image Link |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `position` | character varying(10) | yes | text | Position | Position |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `category` | character varying(120) | yes | text | Category | Category |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `sequence` | numeric(10,0) | yes | number | Sequence | Sequence |  |
| [U_WEBMENU](../../source/data-model/u/u_webmenu.md) | `u_webmenu_uu` | character varying(36) | yes | text | U_WebMenu_UU | U_WebMenu_UU |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `u_web_properties_id` | numeric(10,0) | no | identifier | Web Properties | Web Properties |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `u_key` | character varying(240) | no | text | Key | Key |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `u_value` | character varying(240) | no | text | Value | Value |  |
| [U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md) | `u_web_properties_uu` | character varying(36) | yes | text | U_Web_Properties_UU | U_Web_Properties_UU |  |

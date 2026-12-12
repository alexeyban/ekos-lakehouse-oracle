---
title: "Logical model — U"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.4373e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — U

Entities of area **U** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  U_BLACKLISTCHEQUE {
    identifier u_blacklistcheque_id PK
    text bankname
    text chequeno
    text u_blacklistcheque_uu
  }
  U_POSTERMINAL {
    flag autolock "Auto Lock"
    identifier card_bankaccount_id FK "Card Bank Account"
    identifier cardtransferbankaccount_id "Transfer Card trx to"
    identifier cardtransfercashbook_id FK "Transfer Card trx to"
    code cardtransfertype "Card Transfer Type"
    code cashbooktransfertype "Cash Book Transfer Type"
    identifier cashtransferbankaccount_id "Transfer Cash trx to"
    identifier cashtransfercashbook_id "Transfer Cash trx to"
    identifier c_cashbook_id "Cash Book"
    identifier c_cashbpartner_id FK "Cash BPartner"
    identifier check_bankaccount_id "Check Bank Account"
    identifier checktransferbankaccount_id "Transfer Check trx to"
    identifier checktransfercashbook_id "Transfer Check trx to"
    code checktransfertype "Check Transfer Type"
    identifier c_templatebpartner_id "Template BPartner"
    text help "Comment/Help"
    timestamp lastlocktime "Last Lock Time"
    flag locked "Locked"
    number locktime "Lock Time"
    identifier m_warehouse_id FK "Warehouse"
    identifier po_pricelist_id FK "Purchase Price List"
    text printername "Printer Name"
    identifier salesrep_id FK "Sales Representative"
    identifier so_pricelist_id "Sales Price List"
    timestamp unlockingtime "Unlocking Time"
    identifier u_posterminal_id PK "POS Terminal"
    text value "Search Key"
    text u_posterminal_uu "U_POSTerminal_UU"
  }
  U_ROLEMENU {
    identifier u_rolemenu_id PK "Role Menu"
    identifier ad_role_id FK "Role"
    identifier u_webmenu_id FK "Web Menu"
    text u_rolemenu_uu "U_RoleMenu_UU"
  }
  U_WEBMENU {
    identifier u_webmenu_id PK "Web Menu"
    text menulink "Menu Link"
    text module "Module"
    identifier parentmenu_id FK "Parent Menu"
    flag hassubmenu "Has SubMenu"
    text imagelink "Image Link"
    text position "Position"
    text help "Comment/Help"
    text category "Category"
    number sequence "Sequence"
    text u_webmenu_uu "U_WebMenu_UU"
  }
  U_WEB_PROPERTIES {
    identifier u_web_properties_id PK "Web Properties"
    text u_key "Key"
    text u_value "Value"
    text u_web_properties_uu "U_Web_Properties_UU"
  }
  U_WEBMENU ||--o{ U_ROLEMENU : "Web Menu"
  U_WEBMENU |o--o{ U_WEBMENU : "Parent Menu"
```

**Coded columns** (their values and meanings are on the table page): [U_POSTERMINAL.cardtransfertype](../../source/data-model/u/u_posterminal.md#codes), [U_POSTERMINAL.cashbooktransfertype](../../source/data-model/u/u_posterminal.md#codes), [U_POSTERMINAL.checktransfertype](../../source/data-model/u/u_posterminal.md#codes).

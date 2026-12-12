---
title: "Area A"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f9f330
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area A

42 table(s), 42 in scope.

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET : ""
  A_ASSET ||--o{ A_ASSET_ACCT : ""
  A_ASSET ||--o{ A_ASSET_ADDITION : ""
  A_ASSET ||--o{ A_ASSET_CHANGE : ""
  A_ASSET ||--o{ A_ASSET_DELIVERY : ""
  A_ASSET ||--o{ A_ASSET_DISPOSED : ""
  A_ASSET ||--o{ A_ASSET_INFO_FIN : ""
  A_ASSET ||--o{ A_ASSET_INFO_LIC : ""
  A_ASSET ||--o{ A_ASSET_PRODUCT : ""
  A_ASSET ||--o{ A_ASSET_RETIREMENT : ""
  A_ASSET ||--o{ A_ASSET_REVAL : ""
  A_ASSET ||--o{ A_ASSET_SPLIT : ""
  A_ASSET ||--o{ A_ASSET_TRANSFER : ""
  A_ASSET ||--o{ A_DEPRECIATION_EXP : ""
  A_ASSET ||--o{ A_DEPRECIATION_WORKFILE : ""
  A_ASSET ||--o{ A_REGISTRATION : ""
  A_ASSET_ADDITION ||--o{ A_ASSET_CHANGE : ""
  A_ASSET_ADDITION ||--o{ A_DEPRECIATION_EXP : ""
  A_ASSET_CHANGE ||--o{ A_ASSET_CHANGE_AMT : ""
  A_ASSET_CLASS ||--o{ A_ASSET : ""
  A_ASSET_CLASS ||--o{ A_ASSET_GROUP : ""
  A_ASSET_DISPOSED ||--o{ A_DEPRECIATION_EXP : ""
  A_ASSET_GROUP ||--o{ A_ASSET : ""
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_ACCT : ""
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_TRL : ""
  A_ASSET_RETIREMENT ||--o{ A_ASSET_CHANGE : ""
  A_ASSET_SPREAD ||--o{ A_ASSET_ACCT : ""
  A_ASSET_TYPE ||--o{ A_ASSET : ""
  A_ASSET_TYPE ||--o{ A_ASSET_GROUP : ""
  A_DEPRECIATION ||--o{ A_ASSET_ACCT : ""
  A_DEPRECIATION ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION_CONVENTION ||--o{ A_ASSET_ACCT : ""
  A_DEPRECIATION_CONVENTION ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION_METHOD ||--o{ A_ASSET_ACCT : ""
  A_DEPRECIATION_METHOD ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_ACCT : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_CHANGE : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_GROUP_ACCT : ""
  A_FUNDINGMODE ||--o{ A_DEPRECIATION_WORKFILE : ""
  A_REGISTRATION ||--o{ A_REGISTRATIONVALUE : ""
  A_REGISTRATIONATTRIBUTE ||--o{ A_REGISTRATIONVALUE : ""
```

The diagram shows the 30 most connected tables; 12 more are listed below.

scope: in (all 42 rows).

| table | class |
|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | business |
| [A_ASSET_ACCT](../../../source/data-model/a/a_asset_acct.md) | business |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | business |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | business |
| [A_ASSET_CHANGE_AMT](../../../source/data-model/a/a_asset_change_amt.md) | business |
| [A_ASSET_CLASS](../../../source/data-model/a/a_asset_class.md) | business |
| [A_ASSET_DELIVERY](../../../source/data-model/a/a_asset_delivery.md) | business |
| [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) | business |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | business |
| [A_ASSET_GROUP_ACCT](../../../source/data-model/a/a_asset_group_acct.md) | business |
| [A_ASSET_GROUP_TRL](../../../source/data-model/a/a_asset_group_trl.md) | translation |
| [A_ASSET_INFO_FIN](../../../source/data-model/a/a_asset_info_fin.md) | business |
| [A_ASSET_INFO_INS](../../../source/data-model/a/a_asset_info_ins.md) | business |
| [A_ASSET_INFO_LIC](../../../source/data-model/a/a_asset_info_lic.md) | business |
| [A_ASSET_INFO_OTH](../../../source/data-model/a/a_asset_info_oth.md) | business |
| [A_ASSET_INFO_TAX](../../../source/data-model/a/a_asset_info_tax.md) | business |
| [A_ASSET_PRODUCT](../../../source/data-model/a/a_asset_product.md) | business |
| [A_ASSET_RETIREMENT](../../../source/data-model/a/a_asset_retirement.md) | business |
| [A_ASSET_REVAL](../../../source/data-model/a/a_asset_reval.md) | business |
| [A_ASSET_REVAL_ENTRY](../../../source/data-model/a/a_asset_reval_entry.md) | business |
| [A_ASSET_REVAL_INDEX](../../../source/data-model/a/a_asset_reval_index.md) | business |
| [A_ASSET_SPLIT](../../../source/data-model/a/a_asset_split.md) | business |
| [A_ASSET_SPREAD](../../../source/data-model/a/a_asset_spread.md) | business |
| [A_ASSET_TRANSFER](../../../source/data-model/a/a_asset_transfer.md) | business |
| [A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) | business |
| [A_ASSET_USE](../../../source/data-model/a/a_asset_use.md) | business |
| [A_DEPRECIATION](../../../source/data-model/a/a_depreciation.md) | business |
| [A_DEPRECIATION_BUILD](../../../source/data-model/a/a_depreciation_build.md) | business |
| [A_DEPRECIATION_CONVENTION](../../../source/data-model/a/a_depreciation_convention.md) | business |
| [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) | business |
| [A_DEPRECIATION_EXP](../../../source/data-model/a/a_depreciation_exp.md) | business |
| [A_DEPRECIATION_FORECAST](../../../source/data-model/a/a_depreciation_forecast.md) | business |
| [A_DEPRECIATION_METHOD](../../../source/data-model/a/a_depreciation_method.md) | business |
| [A_DEPRECIATION_TABLE_DETAIL](../../../source/data-model/a/a_depreciation_table_detail.md) | business |
| [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) | business |
| [A_DEPRECIATION_WORKFILE](../../../source/data-model/a/a_depreciation_workfile.md) | business |
| [A_FUNDINGMODE](../../../source/data-model/a/a_fundingmode.md) | business |
| [A_FUNDINGMODE_ACCT](../../../source/data-model/a/a_fundingmode_acct.md) | business |
| [A_REGISTRATION](../../../source/data-model/a/a_registration.md) | business |
| [A_REGISTRATIONATTRIBUTE](../../../source/data-model/a/a_registrationattribute.md) | business |
| [A_REGISTRATIONPRODUCT](../../../source/data-model/a/a_registrationproduct.md) | business |
| [A_REGISTRATIONVALUE](../../../source/data-model/a/a_registrationvalue.md) | business |

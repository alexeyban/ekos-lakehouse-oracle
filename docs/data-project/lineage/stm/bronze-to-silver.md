---
title: "Source-to-target mapping: bronze → silver"
order: 53
ekos_generated: true
doc_id: PR-STM
purpose: "One row per target column - source, expression, type conversion, defaults, null handling, rules."
owner: "Data Engineer"
status: generated
version: 2.3c96ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source-to-target mapping: bronze → silver

Every silver column, parsed from the dbt SQL. Bronze row metadata (`_ekos_*`) is left out. Rule ids: [requirements and constraints](../../business/requirements.md), [business rules](../../business/business-rules.md).

Of 16920 columns, 16892 follow 18 pattern(s); the 28 others are listed below. Each model's page shows every one of its columns with its source and transform.

- 5986 columns are read unchanged: `bigint` (same).
- 3428 columns are read unchanged: `varchar` (same).
- 1738 columns are read unchanged: `timestamp(6)` (same).
- 1691 Y/N flags become booleans (`Y` true, `N` false).
- 1561 columns are read unchanged: `bigint` (same).
- 804 columns are read unchanged: `varchar` (same).
- 535 Y/N flags become booleans (`Y` true, `N` false).
- 353 columns are read unchanged: `timestamp(6)` (same).
- 324 columns are read unchanged: `decimal(38,10)` (same).
- 172 columns are read unchanged: `decimal(38,0)` (same).
- 118 columns are read unchanged: `decimal(38,10)` (same).
- 109 columns are read unchanged: `decimal(38,0)` (same).
- 19 columns are read unchanged: `decimal(38,2)` (same).
- 14 columns are read unchanged: `decimal(38,5)` (same).
- 13 columns are read unchanged: `decimal(38,2)` (same).
- 9 columns are read unchanged: `decimal(38,1)` (same).
- 9 columns are read unchanged: `decimal(38,3)` (same).
- 9 columns are read unchanged: `decimal(38,1)` (same).

| Target column | Source column | Expression | Type (source → target) | Null handling | DQ tests | Rules |
|---|---|---|---|---|---|---|
| [ADEMPIERE__AD_ARCHIVE.BINARYDATA](../../target/silver/tables/adempiere__ad_archive.md) | `bronze_idem_ADEMPIERE.AD_ARCHIVE.BINARYDATA` | `latest."binarydata"` | `varbinary` (same) | kept as is | — |  |
| [ADEMPIERE__AD_ATTACHMENT.BINARYDATA](../../target/silver/tables/adempiere__ad_attachment.md) | `bronze_idem_ADEMPIERE.AD_ATTACHMENT.BINARYDATA` | `latest."binarydata"` | `varbinary` (same) | kept as is | — |  |
| [ADEMPIERE__AD_IMAGE.BINARYDATA](../../target/silver/tables/adempiere__ad_image.md) | `bronze_idem_ADEMPIERE.AD_IMAGE.BINARYDATA` | `latest."binarydata"` | `varbinary` (same) | kept as is | — |  |
| [ADEMPIERE__AD_MIGRATIONSCRIPT.SCRIPT](../../target/silver/tables/adempiere__ad_migrationscript.md) | `bronze_idem_ADEMPIERE.AD_MIGRATIONSCRIPT.SCRIPT` | `bronze."script"` | `varbinary` (same) | kept as is | — |  |
| [ADEMPIERE__AD_ORGINFO.EMAIL](../../target/silver/tables/adempiere__ad_orginfo.md) | `bronze_idem_ADEMPIERE.AD_ORGINFO.EMAIL` | `LOWER(TO_HEX(HMAC_SHA256(TO_UTF8(CAST(bronze."email" AS VARCHAR)), TO_UTF8('var:ekos_pii_key'))))` | `varchar` (same) | masked | — |  |
| [ADEMPIERE__AD_ROLE.USERDISCOUNT](../../target/silver/tables/adempiere__ad_role.md) | `bronze_idem_ADEMPIERE.AD_ROLE.USERDISCOUNT` | `latest."userdiscount"` | `decimal(22,2)` (same) | kept as is | — |  |
| [ADEMPIERE__AD_SCHEDULER.DATELASTRUN](../../target/silver/tables/adempiere__ad_scheduler.md) | `bronze_idem_ADEMPIERE.AD_SCHEDULER.DATELASTRUN` | `latest."datelastrun"` | `timestamp(6) with time zone` (same) | kept as is | — |  |
| [ADEMPIERE__AD_SCHEDULER.DATENEXTRUN](../../target/silver/tables/adempiere__ad_scheduler.md) | `bronze_idem_ADEMPIERE.AD_SCHEDULER.DATENEXTRUN` | `latest."datenextrun"` | `timestamp(6) with time zone` (same) | kept as is | — |  |
| [ADEMPIERE__CREATE_JAVA_LOB_TABLE_7c31827c.NAME](../../target/silver/tables/adempiere__create_java_lob_table_7c31827c.md) | — | — | `?` → `varchar` | kept as is | — |  ⚠ incomplete |
| [ADEMPIERE__CREATE_JAVA_LOB_TABLE_7c31827c.LOB](../../target/silver/tables/adempiere__create_java_lob_table_7c31827c.md) | — | — | `?` → `varbinary` | kept as is | — |  ⚠ incomplete |
| [ADEMPIERE__CREATE_JAVA_LOB_TABLE_7c31827c.LOADTIME](../../target/silver/tables/adempiere__create_java_lob_table_7c31827c.md) | — | — | `?` → `timestamp(6)` | kept as is | — |  ⚠ incomplete |
| [ADEMPIERE__C_CURRENCY.EMURATE](../../target/silver/tables/adempiere__c_currency.md) | `bronze_idem_ADEMPIERE.C_CURRENCY.EMURATE` | `latest."emurate"` | `decimal(38,6)` (same) | kept as is | — |  |
| [ADEMPIERE__C_ORDER.AMOUNTTENDERED](../../target/silver/tables/adempiere__c_order.md) | `bronze_idem_ADEMPIERE.C_ORDER.AMOUNTTENDERED` | `bronze."amounttendered"` | `decimal(22,2)` (same) | kept as is | — |  |
| [ADEMPIERE__C_ORDER.AMOUNTREFUNDED](../../target/silver/tables/adempiere__c_order.md) | `bronze_idem_ADEMPIERE.C_ORDER.AMOUNTREFUNDED` | `bronze."amountrefunded"` | `decimal(22,2)` (same) | kept as is | — |  |
| [ADEMPIERE__C_UOM_CONVERSION.MULTIPLYRATE](../../target/silver/tables/adempiere__c_uom_conversion.md) | `bronze_idem_ADEMPIERE.C_UOM_CONVERSION.MULTIPLYRATE` | `latest."multiplyrate"` | `decimal(38,12)` (same) | NULL fails the `not_null` test | not_null | CON-1927 |
| [ADEMPIERE__JAVA_CLASS_MD5_TABLE_e0ebfb63.NAME](../../target/silver/tables/adempiere__java_class_md5_table_e0ebfb63.md) | — | — | `?` → `varchar` | kept as is | — |  ⚠ incomplete |
| [ADEMPIERE__JAVA_CLASS_MD5_TABLE_e0ebfb63.MD5](../../target/silver/tables/adempiere__java_class_md5_table_e0ebfb63.md) | — | — | `?` → `varbinary` | kept as is | — |  ⚠ incomplete |
| [ADEMPIERE__M_FREIGHT.MAXWEIGHT](../../target/silver/tables/adempiere__m_freight.md) | `bronze_idem_ADEMPIERE.M_FREIGHT.MAXWEIGHT` | `latest."maxweight"` | `decimal(38,3)` (same) | kept as is | — |  |
| [ADEMPIERE__M_LOCATOR.Z](../../target/silver/tables/adempiere__m_locator.md) | `bronze_idem_ADEMPIERE.M_LOCATOR.Z` | `bronze."z"` | `varchar` (same) | kept as is | — |  |
| [ADEMPIERE__M_PRODUCTPRICE.PRICESTD](../../target/silver/tables/adempiere__m_productprice.md) | `bronze_idem_ADEMPIERE.M_PRODUCTPRICE.PRICESTD` | `latest."pricestd"` | `decimal(38,3)` (same) | NULL fails the `not_null` test | not_null | CON-2072 |
| [ADEMPIERE__M_PRODUCTPRICE.PRICELIMIT](../../target/silver/tables/adempiere__m_productprice.md) | `bronze_idem_ADEMPIERE.M_PRODUCTPRICE.PRICELIMIT` | `latest."pricelimit"` | `decimal(38,3)` (same) | NULL fails the `not_null` test | not_null | CON-2072 |
| [ADEMPIERE__M_RMALINE.AMT](../../target/silver/tables/adempiere__m_rmaline.md) | `bronze_idem_ADEMPIERE.M_RMALINE.AMT` | `bronze."amt"` | `decimal(22,2)` (same) | kept as is | — |  |
| [ADEMPIERE__M_RMALINE.LINENETAMT](../../target/silver/tables/adempiere__m_rmaline.md) | `bronze_idem_ADEMPIERE.M_RMALINE.LINENETAMT` | `bronze."linenetamt"` | `decimal(22,2)` (same) | kept as is | — |  |
| [ADEMPIERE__M_RMALINE.QTYDELIVERED](../../target/silver/tables/adempiere__m_rmaline.md) | `bronze_idem_ADEMPIERE.M_RMALINE.QTYDELIVERED` | `bronze."qtydelivered"` | `decimal(22,2)` (same) | kept as is | — |  |
| [ADEMPIERE__PP_MRP.QTY](../../target/silver/tables/adempiere__pp_mrp.md) | `bronze_idem_ADEMPIERE.PP_MRP.QTY` | `latest."qty"` | `decimal(38,8)` (same) | kept as is | — |  |
| [ADEMPIERE__PP_ORDER_BOMLINE.QTYREQUIERED](../../target/silver/tables/adempiere__pp_order_bomline.md) | `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE.QTYREQUIERED` | `latest."qtyrequiered"` | `decimal(38,8)` (same) | NULL fails the `not_null` test | not_null | CON-2155 |
| [ADEMPIERE__TEST.BINARYDATA](../../target/silver/tables/adempiere__test.md) | `bronze_idem_ADEMPIERE.TEST.BINARYDATA` | `bronze."binarydata"` | `varbinary` (same) | kept as is | — |  |
| [ADEMPIERE__TEST.T_TIMESTAMP](../../target/silver/tables/adempiere__test.md) | `bronze_idem_ADEMPIERE.TEST.T_TIMESTAMP` | `bronze."t_timestamp"` | `timestamp(6) with time zone` (same) | kept as is | — |  |

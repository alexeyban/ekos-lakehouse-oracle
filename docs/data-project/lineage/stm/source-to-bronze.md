---
title: "Source-to-target mapping: source → bronze"
order: 52
ekos_generated: true
doc_id: PR-STM
purpose: "One row per target column - source, expression, type conversion, defaults, null handling, rules."
owner: "Data Engineer"
status: generated
version: 2.9409a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source-to-target mapping: source → bronze

Every bronze column from the deployed plan's mapping: expression, the PostgreSQL → Iceberg type and its lossiness. Rule ids: [requirements and constraints](../../business/requirements.md), [business rules](../../business/business-rules.md).

Of 16920 columns, 16860 follow 37 pattern(s); the 60 others are listed below. Each model's page shows every one of its columns with its source and transform.

- 7547 columns are each `CAST("the column" AS bigint)`: `NUMBER(10,0)` → `bigint`.
- 2715 columns are each `CAST("the column" AS varchar)`: `CHAR(1)` → `varchar` [as_text].
- 2092 columns are each `CAST("the column" AS timestamp(6))`: `DATE` → `timestamp(6)` [widening].
- 858 columns are read unchanged: `VARCHAR2(36 CHAR)` → `varchar`.
- 694 columns are read unchanged: `VARCHAR2(255 CHAR)` → `varchar`.
- 661 columns are read unchanged: `VARCHAR2(60 CHAR)` → `varchar`.
- 481 columns are read unchanged: `VARCHAR2(2000 CHAR)` → `varchar`.
- 442 columns are each `CAST("the column" AS decimal(38,10))`: `NUMBER` → `decimal(38,10)` [narrowing_safe].
- 276 columns are each `CAST("the column" AS decimal(38,0))`: `NUMBER` → `decimal(38,0)` [narrowing_safe].
- 215 columns are read unchanged: `VARCHAR2(40 CHAR)` → `varchar`.
- 128 columns are read unchanged: `VARCHAR2(20 CHAR)` → `varchar`.
- 88 columns are read unchanged: `VARCHAR2(6 CHAR)` → `varchar`.
- 86 columns are each `rpad(CAST("the column" AS varchar), 2, ' ')`: `CHAR(2)` → `varchar` [as_text].
- 72 columns are read unchanged: `VARCHAR2(120 CHAR)` → `varchar`.
- 72 columns are read unchanged: `VARCHAR2(30 CHAR)` → `varchar`.
- 71 columns are read unchanged: `VARCHAR2(10 CHAR)` → `varchar`.
- 39 columns are read unchanged: `VARCHAR2(2 CHAR)` → `varchar`.
- 34 columns are read unchanged: `VARCHAR2(22 CHAR)` → `varchar`.
- 33 columns are read unchanged: `VARCHAR2(3 CHAR)` → `varchar`.
- 32 columns are each `CAST("the column" AS decimal(38,2))`: `NUMBER` → `decimal(38,2)` [narrowing_safe].
- 31 columns are read unchanged: `CLOB` → `varchar`.
- 30 columns are read unchanged: `VARCHAR2(4000 CHAR)` → `varchar`.
- 19 columns are read unchanged: `VARCHAR2(510 CHAR)` → `varchar`.
- 18 columns are each `CAST("the column" AS decimal(38,1))`: `NUMBER` → `decimal(38,1)` [narrowing_safe].
- 14 columns are each `CAST("the column" AS decimal(38,5))`: `NUMBER` → `decimal(38,5)` [narrowing_safe].
- 14 columns are read unchanged: `VARCHAR2(1 CHAR)` → `varchar`.
- 14 columns are read unchanged: `VARCHAR2(124 CHAR)` → `varchar`.
- 12 columns are each `CAST("the column" AS decimal(38,3))`: `NUMBER` → `decimal(38,3)` [narrowing_safe].
- 12 columns are read unchanged: `VARCHAR2(1000 CHAR)` → `varchar`.
- 10 columns are read unchanged: `VARCHAR2(63 CHAR)` → `varchar`.
- 8 columns are each `rpad(CAST("the column" AS varchar), 3, ' ')`: `CHAR(3)` → `varchar` [as_text].
- 8 columns are read unchanged: `VARCHAR2(4 CHAR)` → `varchar`.
- 8 columns are read unchanged: `VARCHAR2(50 CHAR)` → `varchar`.
- 7 columns are read unchanged: `VARCHAR2(100 CHAR)` → `varchar`.
- 7 columns are read unchanged: `VARCHAR2(80 CHAR)` → `varchar`.
- 6 columns are each `CAST("the column" AS decimal(22,2))`: `NUMBER(22,2)` → `decimal(22,2)`.
- 6 columns are read unchanged: `BLOB` → `varbinary`.

| Target column | Source column | Expression | Type (source → target) | Default | Null handling | Rules |
|---|---|---|---|---|---|---|
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.EMAIL` | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT.EMAIL](../../source/data-model/ad/ad_authorizationaccount.md) | pass-through | `VARCHAR2(200 CHAR)` → `varchar` | source default | nullable, kept as is | CON-555 |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTTYPE` | [ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTTYPE](../../source/data-model/ad/ad_broadcastmessage.md) | pass-through | `VARCHAR2(32 CHAR)` → `varchar` | — | NOT NULL in the source | CON-559 |
| `bronze_idem_ADEMPIERE.AD_MIGRATIONSCRIPT.FILENAME` | [ADEMPIERE.AD_MIGRATIONSCRIPT.FILENAME](../../source/data-model/ad/ad_migrationscript.md) | pass-through | `VARCHAR2(500 CHAR)` → `varchar` | — | NOT NULL in the source | CON-624 |
| `bronze_idem_ADEMPIERE.AD_ORGINFO.DUNS` | [ADEMPIERE.AD_ORGINFO.DUNS](../../source/data-model/ad/ad_orginfo.md) | pass-through | `VARCHAR2(11 CHAR)` → `varchar` | — | NOT NULL in the source | CON-630 |
| `bronze_idem_ADEMPIERE.AD_ORGINFO.RECEIPTFOOTERMSG` | [ADEMPIERE.AD_ORGINFO.RECEIPTFOOTERMSG](../../source/data-model/ad/ad_orginfo.md) | pass-through | `VARCHAR2(1023 CHAR)` → `varchar` | — | nullable, kept as is | CON-630 |
| `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP.NAME` | [ADEMPIERE.AD_PACKAGE_IMP.NAME](../../source/data-model/ad/ad_package_imp.md) | pass-through | `VARCHAR2(500 CHAR)` → `varchar` | — | NOT NULL in the source | CON-635 |
| `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP.CREATEDDATE` | [ADEMPIERE.AD_PACKAGE_IMP.CREATEDDATE](../../source/data-model/ad/ad_package_imp.md) | pass-through | `VARCHAR2(25 CHAR)` → `varchar` | — | nullable, kept as is | CON-635 |
| `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP.UPDATEDDATE` | [ADEMPIERE.AD_PACKAGE_IMP.UPDATEDDATE](../../source/data-model/ad/ad_package_imp.md) | pass-through | `VARCHAR2(25 CHAR)` → `varchar` | — | nullable, kept as is | CON-635 |
| `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_INST.NAME` | [ADEMPIERE.AD_PACKAGE_IMP_INST.NAME](../../source/data-model/ad/ad_package_imp_inst.md) | pass-through | `VARCHAR2(240 CHAR)` → `varchar` | — | nullable, kept as is | CON-638 |
| `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_INST.PK_STATUS` | [ADEMPIERE.AD_PACKAGE_IMP_INST.PK_STATUS](../../source/data-model/ad/ad_package_imp_inst.md) | pass-through | `VARCHAR2(44 CHAR)` → `varchar` | — | nullable, kept as is | CON-638 |
| `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_PROC.NAME` | [ADEMPIERE.AD_PACKAGE_IMP_PROC.NAME](../../source/data-model/ad/ad_package_imp_proc.md) | pass-through | `VARCHAR2(500 CHAR)` → `varchar` | — | NOT NULL in the source | CON-639 |
| `bronze_idem_ADEMPIERE.AD_PASSWORD_HISTORY.PASSWORD` | [ADEMPIERE.AD_PASSWORD_HISTORY.PASSWORD](../../source/data-model/ad/ad_password_history.md) | pass-through | `VARCHAR2(1024 CHAR)` → `varchar` | source default | nullable, kept as is | CON-642 |
| `bronze_idem_ADEMPIERE.AD_PASSWORD_HISTORY.SALT` | [ADEMPIERE.AD_PASSWORD_HISTORY.SALT](../../source/data-model/ad/ad_password_history.md) | pass-through | `VARCHAR2(16 CHAR)` → `varchar` | source default | nullable, kept as is | CON-642 |
| `bronze_idem_ADEMPIERE.AD_PINSTANCE.REPORTTYPE` | [ADEMPIERE.AD_PINSTANCE.REPORTTYPE](../../source/data-model/ad/ad_pinstance.md) | pass-through | `VARCHAR2(5 CHAR)` → `varchar` | source default | nullable, kept as is | CON-643 |
| `bronze_idem_ADEMPIERE.AD_PRINTFORMAT.CLASSNAME` | [ADEMPIERE.AD_PRINTFORMAT.CLASSNAME](../../source/data-model/ad/ad_printformat.md) | pass-through | `VARCHAR2(240 CHAR)` → `varchar` | — | nullable, kept as is | CON-651 |
| `bronze_idem_ADEMPIERE.AD_SCHEDULE.DESCRIPTION` | [ADEMPIERE.AD_SCHEDULE.DESCRIPTION](../../source/data-model/ad/ad_schedule.md) | pass-through | `VARCHAR2(225 CHAR)` → `varchar` | source default | nullable, kept as is | CON-692 |
| `bronze_idem_ADEMPIERE.AD_SCHEDULER.DATELASTRUN` | [ADEMPIERE.AD_SCHEDULER.DATELASTRUN](../../source/data-model/ad/ad_scheduler.md) | `CAST("DATELASTRUN" AS timestamp(6) with time zone)` | `TIMESTAMP(6) WITH TIME ZONE` (same) | source default | nullable, kept as is | CON-693 |
| `bronze_idem_ADEMPIERE.AD_SCHEDULER.DATENEXTRUN` | [ADEMPIERE.AD_SCHEDULER.DATENEXTRUN](../../source/data-model/ad/ad_scheduler.md) | `CAST("DATENEXTRUN" AS timestamp(6) with time zone)` | `TIMESTAMP(6) WITH TIME ZONE` (same) | source default | nullable, kept as is | CON-693 |
| `bronze_idem_ADEMPIERE.AD_SEARCHDEFINITION.TRANSACTIONCODE` | [ADEMPIERE.AD_SEARCHDEFINITION.TRANSACTIONCODE](../../source/data-model/ad/ad_searchdefinition.md) | pass-through | `VARCHAR2(8 CHAR)` → `varchar` | — | nullable, kept as is | CON-696 |
| `bronze_idem_ADEMPIERE.AD_STORAGEPROVIDER.URL` | [ADEMPIERE.AD_STORAGEPROVIDER.URL](../../source/data-model/ad/ad_storageprovider.md) | pass-through | `VARCHAR2(225 CHAR)` → `varchar` | source default | nullable, kept as is | CON-704 |
| `bronze_idem_ADEMPIERE.AD_TABLEPARTITION.EXPRESSIONPARTITION` | [ADEMPIERE.AD_TABLEPARTITION.EXPRESSIONPARTITION](../../source/data-model/ad/ad_tablepartition.md) | pass-through | `VARCHAR2(250 CHAR)` → `varchar` | — | NOT NULL in the source | CON-712 |
| `bronze_idem_ADEMPIERE.AD_USER.PASSWORD` | [ADEMPIERE.AD_USER.PASSWORD](../../source/data-model/ad/ad_user.md) | pass-through | `VARCHAR2(1024 CHAR)` → `varchar` | source default | nullable, kept as is | CON-741 |
| `bronze_idem_ADEMPIERE.AD_USER.SALT` | [ADEMPIERE.AD_USER.SALT](../../source/data-model/ad/ad_user.md) | pass-through | `VARCHAR2(16 CHAR)` → `varchar` | source default | nullable, kept as is | CON-741 |
| `bronze_idem_ADEMPIERE.AD_USER.SECURITYQUESTION` | [ADEMPIERE.AD_USER.SECURITYQUESTION](../../source/data-model/ad/ad_user.md) | pass-through | `VARCHAR2(1024 CHAR)` → `varchar` | source default | nullable, kept as is | CON-741 |
| `bronze_idem_ADEMPIERE.AD_USER.ANSWER` | [ADEMPIERE.AD_USER.ANSWER](../../source/data-model/ad/ad_user.md) | pass-through | `VARCHAR2(1024 CHAR)` → `varchar` | source default | nullable, kept as is | CON-741 |
| `bronze_idem_ADEMPIERE.AD_USERDEF_THEME.STYLESHEET` | [ADEMPIERE.AD_USERDEF_THEME.STYLESHEET](../../source/data-model/ad/ad_userdef_theme.md) | pass-through | `VARCHAR2(512 CHAR)` → `varchar` | source default | nullable, kept as is | CON-750 |
| `bronze_idem_ADEMPIERE.AD_WF_NODE.ISATTACHEDDOCUMENTTOEMAIL` | [ADEMPIERE.AD_WF_NODE.ISATTACHEDDOCUMENTTOEMAIL](../../source/data-model/ad/ad_wf_node.md) | `CAST("ISATTACHEDDOCUMENTTOEMAIL" AS varchar)` | `CHAR(1 CHAR)` → `varchar` [as_text] | source default | NOT NULL in the source | CON-769 |
| `bronze_idem_ADEMPIERE.A_ASSET_CHANGE.ASSETVALUEAMT` | [ADEMPIERE.A_ASSET_CHANGE.ASSETVALUEAMT](../../source/data-model/a/a_asset_change.md) | `CAST("ASSETVALUEAMT" AS decimal(38,0))` | `INTEGER` → `decimal(38,0)` | source default | NOT NULL in the source | CON-805 |
| `bronze_idem_ADEMPIERE.CREATE$JAVA$LOB$TABLE.NAME` | [ADEMPIERE.CREATE$JAVA$LOB$TABLE.NAME](../../source/tables/adempiere.create-java-lob-table.md) | pass-through | `VARCHAR2(700 CHAR)` → `varchar` | — | nullable, kept as is | CON-891 |
| `bronze_idem_ADEMPIERE.C_BPARTNER.DUNS` | [ADEMPIERE.C_BPARTNER.DUNS](../../source/data-model/c/c_bpartner.md) | pass-through | `VARCHAR2(11 CHAR)` → `varchar` | source default | nullable, kept as is | CON-915 |
| `bronze_idem_ADEMPIERE.C_CITY.COORDINATES` | [ADEMPIERE.C_CITY.COORDINATES](../../source/data-model/c/c_city.md) | pass-through | `VARCHAR2(15 CHAR)` → `varchar` | — | nullable, kept as is | CON-943 |
| `bronze_idem_ADEMPIERE.C_CURRENCY.EMURATE` | [ADEMPIERE.C_CURRENCY.EMURATE](../../source/data-model/c/c_currency.md) | `CAST("EMURATE" AS decimal(38,6))` | `NUMBER` → `decimal(38,6)` [narrowing_safe] | source default | nullable, kept as is | CON-956 |
| `bronze_idem_ADEMPIERE.C_UOM_CONVERSION.MULTIPLYRATE` | [ADEMPIERE.C_UOM_CONVERSION.MULTIPLYRATE](../../source/data-model/c/c_uom_conversion.md) | `CAST("MULTIPLYRATE" AS decimal(38,12))` | `NUMBER` → `decimal(38,12)` [narrowing_safe] | source default | NOT NULL in the source | CON-1079 |
| `bronze_idem_ADEMPIERE.HR_PROCESS.DOCUMENTNO` | [ADEMPIERE.HR_PROCESS.DOCUMENTNO](../../source/data-model/hr/hr_process.md) | pass-through | `VARCHAR2(90 CHAR)` → `varchar` | — | nullable, kept as is | CON-1129 |
| `bronze_idem_ADEMPIERE.JAVA$CLASS$MD5$TABLE.NAME` | [ADEMPIERE.JAVA$CLASS$MD5$TABLE.NAME](../../source/tables/adempiere.java-class-md5-table.md) | pass-through | `VARCHAR2(200 CHAR)` → `varchar` | — | nullable, kept as is | CON-1134 |
| `bronze_idem_ADEMPIERE.JAVA$CLASS$MD5$TABLE.MD5` | [ADEMPIERE.JAVA$CLASS$MD5$TABLE.MD5](../../source/tables/adempiere.java-class-md5-table.md) | pass-through | `RAW(16)` → `varbinary` | — | nullable, kept as is | CON-1134 |
| `bronze_idem_ADEMPIERE.M_ATTRIBUTESET.SERNOCHARSOVERWRITE` | [ADEMPIERE.M_ATTRIBUTESET.SERNOCHARSOVERWRITE](../../source/data-model/m/m_attributeset.md) | `CAST("SERNOCHARSOVERWRITE" AS varchar)` | `CHAR(1 CHAR)` → `varchar` [as_text] | — | nullable, kept as is | CON-1155 |
| `bronze_idem_ADEMPIERE.M_ATTRIBUTESET.LOTCHARSOVERWRITE` | [ADEMPIERE.M_ATTRIBUTESET.LOTCHARSOVERWRITE](../../source/data-model/m/m_attributeset.md) | `CAST("LOTCHARSOVERWRITE" AS varchar)` | `CHAR(1 CHAR)` → `varchar` [as_text] | — | nullable, kept as is | CON-1155 |
| `bronze_idem_ADEMPIERE.M_ATTRIBUTESET.LOTCHAREOVERWRITE` | [ADEMPIERE.M_ATTRIBUTESET.LOTCHAREOVERWRITE](../../source/data-model/m/m_attributeset.md) | `CAST("LOTCHAREOVERWRITE" AS varchar)` | `CHAR(1 CHAR)` → `varchar` [as_text] | — | nullable, kept as is | CON-1155 |
| `bronze_idem_ADEMPIERE.M_ATTRIBUTESET.SERNOCHAREOVERWRITE` | [ADEMPIERE.M_ATTRIBUTESET.SERNOCHAREOVERWRITE](../../source/data-model/m/m_attributeset.md) | `CAST("SERNOCHAREOVERWRITE" AS varchar)` | `CHAR(1 CHAR)` → `varchar` [as_text] | — | nullable, kept as is | CON-1155 |
| `bronze_idem_ADEMPIERE.M_ATTRIBUTESETINSTANCE.DESCRIPTION` | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.DESCRIPTION](../../source/data-model/m/m_attributesetinstance.md) | pass-through | `VARCHAR2(1023 CHAR)` → `varchar` | source default | nullable, kept as is | CON-1157 |
| `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMALINE.CLASSIFICATION` | [ADEMPIERE.M_DISCOUNTSCHEMALINE.CLASSIFICATION](../../source/data-model/m/m_discountschemaline.md) | pass-through | `VARCHAR2(12 CHAR)` → `varchar` | — | nullable, kept as is | CON-1178 |
| `bronze_idem_ADEMPIERE.M_PRODUCT.CLASSIFICATION` | [ADEMPIERE.M_PRODUCT.CLASSIFICATION](../../source/data-model/m/m_product.md) | pass-through | `VARCHAR2(12 CHAR)` → `varchar` | source default | nullable, kept as is | CON-1219 |
| `bronze_idem_ADEMPIERE.PA_REPORTCOLUMN.OPER_2_LINENAME` | [ADEMPIERE.PA_REPORTCOLUMN.OPER_2_LINENAME](../../source/data-model/pa/pa_reportcolumn.md) | pass-through | `VARCHAR2(512 CHAR)` → `varchar` | source default | nullable, kept as is | CON-1293 |
| `bronze_idem_ADEMPIERE.PP_MRP.DESCRIPTION` | [ADEMPIERE.PP_MRP.DESCRIPTION](../../source/data-model/pp/pp_mrp.md) | pass-through | `VARCHAR2(1020 CHAR)` → `varchar` | — | nullable, kept as is | CON-1306 |
| `bronze_idem_ADEMPIERE.PP_MRP.QTY` | [ADEMPIERE.PP_MRP.QTY](../../source/data-model/pp/pp_mrp.md) | `CAST("QTY" AS decimal(38,8))` | `NUMBER` → `decimal(38,8)` [narrowing_safe] | — | nullable, kept as is | CON-1306 |
| `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE.QTYREQUIERED` | [ADEMPIERE.PP_ORDER_BOMLINE.QTYREQUIERED](../../source/data-model/pp/pp_order_bomline.md) | `CAST("QTYREQUIERED" AS decimal(38,8))` | `NUMBER` → `decimal(38,8)` [narrowing_safe] | — | NOT NULL in the source | CON-1309 |
| `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW.DOCUMENTNO` | [ADEMPIERE.PP_ORDER_WORKFLOW.DOCUMENTNO](../../source/data-model/pp/pp_order_workflow.md) | pass-through | `VARCHAR2(32 CHAR)` → `varchar` | — | nullable, kept as is | CON-1318 |
| `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW.VALUE` | [ADEMPIERE.PP_ORDER_WORKFLOW.VALUE](../../source/data-model/pp/pp_order_workflow.md) | pass-through | `VARCHAR2(240 CHAR)` → `varchar` | — | nullable, kept as is | CON-1318 |
| `bronze_idem_ADEMPIERE.R_REQUESTTYPE.HEADERCOLOR` | [ADEMPIERE.R_REQUESTTYPE.HEADERCOLOR](../../source/data-model/r/r_requesttype.md) | pass-through | `VARCHAR2(7 CHAR)` → `varchar` | source default | nullable, kept as is | CON-1348 |
| `bronze_idem_ADEMPIERE.R_REQUESTTYPE.CONTENTCOLOR` | [ADEMPIERE.R_REQUESTTYPE.CONTENTCOLOR](../../source/data-model/r/r_requesttype.md) | pass-through | `VARCHAR2(7 CHAR)` → `varchar` | source default | nullable, kept as is | CON-1348 |
| `bronze_idem_ADEMPIERE.TEST.COLOR` | [ADEMPIERE.TEST.COLOR](../../source/data-model/other/test.md) | pass-through | `VARCHAR2(7 CHAR)` → `varchar` | source default | nullable, kept as is | CON-1367 |
| `bronze_idem_ADEMPIERE.TEST.T_TIMESTAMP` | [ADEMPIERE.TEST.T_TIMESTAMP](../../source/data-model/other/test.md) | `CAST("T_TIMESTAMP" AS timestamp(6) with time zone)` | `TIMESTAMP(6) WITH TIME ZONE` (same) | source default | nullable, kept as is | CON-1367 |
| `bronze_idem_ADEMPIERE.U_ROLEMENU.CREATEDBY` | [ADEMPIERE.U_ROLEMENU.CREATEDBY](../../source/data-model/u/u_rolemenu.md) | `CAST("CREATEDBY" AS decimal(38,0))` | `INTEGER` → `decimal(38,0)` | — | NOT NULL in the source | CON-1374 |
| `bronze_idem_ADEMPIERE.U_ROLEMENU.UPDATEDBY` | [ADEMPIERE.U_ROLEMENU.UPDATEDBY](../../source/data-model/u/u_rolemenu.md) | `CAST("UPDATEDBY" AS decimal(38,0))` | `INTEGER` → `decimal(38,0)` | — | NOT NULL in the source | CON-1374 |
| `bronze_idem_ADEMPIERE.U_WEBMENU.DESCRIPTION` | [ADEMPIERE.U_WEBMENU.DESCRIPTION](../../source/data-model/u/u_webmenu.md) | pass-through | `VARCHAR2(200 CHAR)` → `varchar` | — | nullable, kept as is | CON-1375 |
| `bronze_idem_ADEMPIERE.U_WEB_PROPERTIES.CREATEDBY` | [ADEMPIERE.U_WEB_PROPERTIES.CREATEDBY](../../source/data-model/u/u_web_properties.md) | `CAST("CREATEDBY" AS decimal(38,0))` | `INTEGER` → `decimal(38,0)` | — | NOT NULL in the source | CON-1376 |
| `bronze_idem_ADEMPIERE.U_WEB_PROPERTIES.UPDATEDBY` | [ADEMPIERE.U_WEB_PROPERTIES.UPDATEDBY](../../source/data-model/u/u_web_properties.md) | `CAST("UPDATEDBY" AS decimal(38,0))` | `INTEGER` → `decimal(38,0)` | — | NOT NULL in the source | CON-1376 |
| `bronze_idem_ADEMPIERE.U_WEB_PROPERTIES.U_KEY` | [ADEMPIERE.U_WEB_PROPERTIES.U_KEY](../../source/data-model/u/u_web_properties.md) | pass-through | `VARCHAR2(240 CHAR)` → `varchar` | — | NOT NULL in the source | CON-1376 |
| `bronze_idem_ADEMPIERE.U_WEB_PROPERTIES.U_VALUE` | [ADEMPIERE.U_WEB_PROPERTIES.U_VALUE](../../source/data-model/u/u_web_properties.md) | pass-through | `VARCHAR2(240 CHAR)` → `varchar` | — | NOT NULL in the source | CON-1376 |

---
title: "AD_LANGUAGE"
order: 79
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.95176c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_LANGUAGE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Language`, access level 4 - System.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_language` | Language | character varying(6) | PK | yes |  | Language for this entity |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'N'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `languageiso` | ISO Language Code | character(2) |  |  |  | Lower-case two-letter ISO-3166 code - http://www.ics.uci.edu/pub/ietf/http/related/iso639.txt |
| `countrycode` | ISO Country Code | character(2) |  |  |  | Upper-case two-letter alphanumeric ISO Country code according to ISO 3166-1 |
| `isbaselanguage` | Base Language | character(1) |  | yes | `Y` yes, `N` no | The system information is maintained in this language; default `'N'::bpchar` |
| `issystemlanguage` | System Language | character(1) |  | yes | `Y` yes, `N` no | The screens, etc. are maintained in this Language; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `ad_language_id` | Language ID | numeric(10,0) |  | yes |  | Language ID |
| `isdecimalpoint` | Decimal Point | character(1) |  |  | `Y` yes, `N` no | The number notation has a decimal point (no decimal comma) |
| `datepattern` | Date Pattern | character varying(20) |  |  |  | Java Date Pattern |
| `timepattern` | Time Pattern | character varying(20) |  |  |  | Java Time Pattern |
| `ad_language_uu` | AD_Language_UU | character varying(36) |  |  |  | AD_Language_UU; default `NULL::character varying` |
| `isloginlocale` | Login Locale | character(1) |  |  | `Y` yes, `N` no | Login Locale; default `'N'::bpchar` |
| `ad_printpaper_id` | Print Paper | numeric(10,0) | → [AD_PRINTPAPER](../../../source/data-model/ad/ad_printpaper.md) |  |  | Printer paper definition; default `NULL::numeric` |
| `printname` | Print Text | character varying(60) |  | yes |  | The label text to be printed on a document or correspondence.; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_language.ad_language_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_language.ad_language_isbaselanguage_check` | `isbaselanguage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_language.ad_language_isloginlocale_check` | `isloginlocale = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_language.ad_language_issystemlanguage_check` | `issystemlanguage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_language.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_language.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PRINTPAPER](../../../source/data-model/ad/ad_printpaper.md) | ad_language.ad_printpaper_id → ad_printpaper.ad_printpaper_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_BROADCASTMESSAGE_TRL](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | ad_broadcastmessage_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_CHARTDATASOURCE_TRL](../../../source/data-model/ad/ad_chartdatasource_trl.md) | ad_chartdatasource_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_CHART_TRL](../../../source/data-model/ad/ad_chart_trl.md) | ad_chart_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_client.ad_language → ad_language.ad_language | NO ACTION |
| [AD_COLOR_TRL](../../../source/data-model/ad/ad_color_trl.md) | ad_color_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_COLUMN_TRL](../../../source/data-model/ad/ad_column_trl.md) | ad_column_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_CTXHELPMSG_TRL](../../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | ad_ctxhelpmsg_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_CTXHELPSUGGESTION](../../../source/data-model/ad/ad_ctxhelpsuggestion.md) | ad_ctxhelpsuggestion.ad_language → ad_language.ad_language | NO ACTION |
| [AD_DESKTOP_TRL](../../../source/data-model/ad/ad_desktop_trl.md) | ad_desktop_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ELEMENT_TRL](../../../source/data-model/ad/ad_element_trl.md) | ad_element_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ERROR](../../../source/data-model/ad/ad_error.md) | ad_error.ad_language → ad_language.ad_language | NO ACTION |
| [AD_FIELDGROUP_TRL](../../../source/data-model/ad/ad_fieldgroup_trl.md) | ad_fieldgroup_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_FIELDSUGGESTION](../../../source/data-model/ad/ad_fieldsuggestion.md) | ad_fieldsuggestion.ad_language → ad_language.ad_language | NO ACTION |
| [AD_FIELD_TRL](../../../source/data-model/ad/ad_field_trl.md) | ad_field_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_FORM_TRL](../../../source/data-model/ad/ad_form_trl.md) | ad_form_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_INFOCOLUMN_TRL](../../../source/data-model/ad/ad_infocolumn_trl.md) | ad_infocolumn_trl.ad_language → ad_language.ad_language | CASCADE |
| [AD_INFOWINDOW_TRL](../../../source/data-model/ad/ad_infowindow_trl.md) | ad_infowindow_trl.ad_language → ad_language.ad_language | CASCADE |
| [AD_LABELCATEGORY_TRL](../../../source/data-model/ad/ad_labelcategory_trl.md) | ad_labelcategory_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_LABEL_TRL](../../../source/data-model/ad/ad_label_trl.md) | ad_label_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_MENU_TRL](../../../source/data-model/ad/ad_menu_trl.md) | ad_menu_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_MESSAGE_TRL](../../../source/data-model/ad/ad_message_trl.md) | ad_message_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | ad_pinstance.ad_language_id → ad_language.ad_language_id | NO ACTION |
| [AD_PRINTCOLOR_TRL](../../../source/data-model/ad/ad_printcolor_trl.md) | ad_printcolor_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PRINTFORMATITEM_TRL](../../../source/data-model/ad/ad_printformatitem_trl.md) | ad_printformatitem_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PRINTFORMAT_TRL](../../../source/data-model/ad/ad_printformat_trl.md) | ad_printformat_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PRINTLABELLINE_TRL](../../../source/data-model/ad/ad_printlabelline_trl.md) | ad_printlabelline_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PROCESS_DRILLRULE_TRL](../../../source/data-model/ad/ad_process_drillrule_trl.md) | ad_process_drillrule_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PROCESS_PARA_TRL](../../../source/data-model/ad/ad_process_para_trl.md) | ad_process_para_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PROCESS_TRL](../../../source/data-model/ad/ad_process_trl.md) | ad_process_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_REFERENCE_TRL](../../../source/data-model/ad/ad_reference_trl.md) | ad_reference_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_REF_LIST_TRL](../../../source/data-model/ad/ad_ref_list_trl.md) | ad_ref_list_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_TABLE_TRL](../../../source/data-model/ad/ad_table_trl.md) | ad_table_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_TAB_TRL](../../../source/data-model/ad/ad_tab_trl.md) | ad_tab_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_TASK_TRL](../../../source/data-model/ad/ad_task_trl.md) | ad_task_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info.ad_language → ad_language.ad_language | NO ACTION |
| [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | ad_userdef_proc.ad_language → ad_language.ad_language | NO ACTION |
| [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) | ad_userdef_win.ad_language → ad_language.ad_language | NO ACTION |
| [AD_WF_NODE_TRL](../../../source/data-model/ad/ad_wf_node_trl.md) | ad_wf_node_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_WINDOW_TRL](../../../source/data-model/ad/ad_window_trl.md) | ad_window_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_WORKBENCH_TRL](../../../source/data-model/ad/ad_workbench_trl.md) | ad_workbench_trl.ad_language → ad_language.ad_language | NO ACTION |
| [AD_WORKFLOW_TRL](../../../source/data-model/ad/ad_workflow_trl.md) | ad_workflow_trl.ad_language → ad_language.ad_language | NO ACTION |
| [A_ASSET_GROUP_TRL](../../../source/data-model/a/a_asset_group_trl.md) | a_asset_group_trl.ad_language → ad_language.ad_language | NO ACTION |
| [CM_CONTAINER_ELEMENT_TRL](../../../source/data-model/cm/cm_container_element_trl.md) | cm_container_element_trl.ad_language → ad_language.ad_language | CASCADE |
| [CM_CONTAINER_TRL](../../../source/data-model/cm/cm_container_trl.md) | cm_container_trl.ad_language → ad_language.ad_language | CASCADE |
| [CM_CSTAGE_ELEMENT_TRL](../../../source/data-model/cm/cm_cstage_element_trl.md) | cm_cstage_element_trl.ad_language → ad_language.ad_language | CASCADE |
| [CM_CSTAGE_TRL](../../../source/data-model/cm/cm_cstage_trl.md) | cm_cstage_trl.ad_language → ad_language.ad_language | CASCADE |
| [CM_NEWSCHANNEL](../../../source/data-model/cm/cm_newschannel.md) | cm_newschannel.ad_language → ad_language.ad_language | NO ACTION |
| [C_ACTIVITY_TRL](../../../source/data-model/c/c_activity_trl.md) | c_activity_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.ad_language → ad_language.ad_language | NO ACTION |
| [C_CAMPAIGN_TRL](../../../source/data-model/c/c_campaign_trl.md) | c_campaign_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_CHARGE_TRL](../../../source/data-model/c/c_charge_trl.md) | c_charge_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_country.ad_language → ad_language.ad_language | NO ACTION |
| [C_COUNTRYGROUP_TRL](../../../source/data-model/c/c_countrygroup_trl.md) | c_countrygroup_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_COUNTRY_TRL](../../../source/data-model/c/c_country_trl.md) | c_country_trl.ad_language → ad_language.ad_language | CASCADE |
| [C_CURRENCY_TRL](../../../source/data-model/c/c_currency_trl.md) | c_currency_trl.ad_language → ad_language.ad_language | CASCADE |
| [C_DOCTYPE_TRL](../../../source/data-model/c/c_doctype_trl.md) | c_doctype_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_DUNNINGLEVEL_TRL](../../../source/data-model/c/c_dunninglevel_trl.md) | c_dunninglevel_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_ELEMENTVALUE_TRL](../../../source/data-model/c/c_elementvalue_trl.md) | c_elementvalue_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_GREETING_TRL](../../../source/data-model/c/c_greeting_trl.md) | c_greeting_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_PAYMENTTERM_TRL](../../../source/data-model/c/c_paymentterm_trl.md) | c_paymentterm_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_REGION_TRL](../../../source/data-model/c/c_region_trl.md) | c_region_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_SALESREGION_TRL](../../../source/data-model/c/c_salesregion_trl.md) | c_salesregion_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_SALESSTAGE_TRL](../../../source/data-model/c/c_salesstage_trl.md) | c_salesstage_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_TAXCATEGORY_TRL](../../../source/data-model/c/c_taxcategory_trl.md) | c_taxcategory_trl.ad_language → ad_language.ad_language | NO ACTION |
| [C_TAX_TRL](../../../source/data-model/c/c_tax_trl.md) | c_tax_trl.ad_language → ad_language.ad_language | CASCADE |
| [C_UOM_TRL](../../../source/data-model/c/c_uom_trl.md) | c_uom_trl.ad_language → ad_language.ad_language | CASCADE |
| [GL_CATEGORY_TRL](../../../source/data-model/gl/gl_category_trl.md) | gl_category_trl.ad_language → ad_language.ad_language | NO ACTION |
| [K_SYNONYM](../../../source/data-model/k/k_synonym.md) | k_synonym.ad_language → ad_language.ad_language | NO ACTION |
| [M_PRICELIST_TRL](../../../source/data-model/m/m_pricelist_trl.md) | m_pricelist_trl.ad_language → ad_language.ad_language | NO ACTION |
| [M_PRICELIST_VERSION_TRL](../../../source/data-model/m/m_pricelist_version_trl.md) | m_pricelist_version_trl.ad_language → ad_language.ad_language | NO ACTION |
| [M_PRODUCT_CATEGORY_TRL](../../../source/data-model/m/m_product_category_trl.md) | m_product_category_trl.ad_language → ad_language.ad_language | NO ACTION |
| [M_PRODUCT_TRL](../../../source/data-model/m/m_product_trl.md) | m_product_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PA_DASHBOARDCONTENT_TRL](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | pa_dashboardcontent_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PA_DOCUMENTSTATUS_TRL](../../../source/data-model/pa/pa_documentstatus_trl.md) | pa_documentstatus_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PA_REPORTCOLUMN_TRL](../../../source/data-model/pa/pa_reportcolumn_trl.md) | pa_reportcolumn_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PA_REPORTLINE_TRL](../../../source/data-model/pa/pa_reportline_trl.md) | pa_reportline_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PP_ORDER_BOMLINE_TRL](../../../source/data-model/pp/pp_order_bomline_trl.md) | pp_order_bomline_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PP_ORDER_BOM_TRL](../../../source/data-model/pp/pp_order_bom_trl.md) | pp_order_bom_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PP_ORDER_NODE_TRL](../../../source/data-model/pp/pp_order_node_trl.md) | pp_order_node_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PP_ORDER_WORKFLOW_TRL](../../../source/data-model/pp/pp_order_workflow_trl.md) | pp_order_workflow_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PP_PRODUCT_BOMLINE_TRL](../../../source/data-model/pp/pp_product_bomline_trl.md) | pp_product_bomline_trl.ad_language → ad_language.ad_language | NO ACTION |
| [PP_PRODUCT_BOM_TRL](../../../source/data-model/pp/pp_product_bom_trl.md) | pp_product_bom_trl.ad_language → ad_language.ad_language | NO ACTION |
| [R_MAILTEXT_TRL](../../../source/data-model/r/r_mailtext_trl.md) | r_mailtext_trl.ad_language → ad_language.ad_language | NO ACTION |
| [TESTUU_TRL](../../../source/data-model/testuu/testuu_trl.md) | testuu_trl.ad_language → ad_language.ad_language | NO ACTION |
| [W_MAILMSG_TRL](../../../source/data-model/w/w_mailmsg_trl.md) | w_mailmsg_trl.ad_language → ad_language.ad_language | CASCADE |
| [W_STORE_TRL](../../../source/data-model/w/w_store_trl.md) | w_store_trl.ad_language → ad_language.ad_language | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_LANGUAGE : ""
  AD_LANGUAGE ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_LANGUAGE ||--o{ AD_CHARTDATASOURCE_TRL : ""
  AD_LANGUAGE ||--o{ AD_CHART_TRL : ""
  AD_LANGUAGE ||--o{ AD_CLIENT : ""
  AD_LANGUAGE ||--o{ AD_COLOR_TRL : ""
  AD_LANGUAGE ||--o{ AD_COLUMN_TRL : ""
  AD_LANGUAGE ||--o{ AD_CTXHELPMSG_TRL : ""
  AD_LANGUAGE ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_LANGUAGE ||--o{ AD_DESKTOP_TRL : ""
  AD_LANGUAGE ||--o{ AD_ELEMENT_TRL : ""
  AD_LANGUAGE ||--o{ AD_ERROR : ""
  AD_LANGUAGE ||--o{ AD_FIELDGROUP_TRL : ""
  AD_LANGUAGE ||--o{ AD_FIELDSUGGESTION : ""
  AD_LANGUAGE ||--o{ AD_FIELD_TRL : ""
  AD_LANGUAGE ||--o{ AD_FORM_TRL : ""
  AD_LANGUAGE ||--o{ AD_INFOCOLUMN_TRL : ""
  AD_LANGUAGE ||--o{ AD_INFOWINDOW_TRL : ""
  AD_LANGUAGE ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_LANGUAGE ||--o{ AD_LABEL_TRL : ""
  AD_LANGUAGE ||--o{ AD_MENU_TRL : ""
  AD_LANGUAGE ||--o{ AD_MESSAGE_TRL : ""
  AD_LANGUAGE ||--o{ AD_PINSTANCE : ""
  AD_LANGUAGE ||--o{ AD_PRINTCOLOR_TRL : ""
  AD_LANGUAGE ||--o{ AD_PRINTFORMATITEM_TRL : ""
  AD_LANGUAGE ||--o{ AD_PRINTFORMAT_TRL : ""
  AD_LANGUAGE ||--o{ AD_PRINTLABELLINE_TRL : ""
  AD_LANGUAGE ||--o{ AD_PROCESS_DRILLRULE_TRL : ""
  AD_ORG ||--o{ AD_LANGUAGE : ""
  AD_PRINTPAPER ||--o{ AD_LANGUAGE : ""
```

59 more neighbour(s) not drawn.

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 14 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui` |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) |
| routine | `c_invoice_linetax_vt` |
| routine | `c_order_linetax_vt` |
| routine | `c_payselection_check_vt` |
| routine | `c_payselection_remittance_vt` |
| routine | `c_project_details_vt` |
| routine | `c_rfqresponse_vt` |
| routine | `c_rfqresponseline_vt` |
| routine | `c_rfqresponselineqty_vt` |
| routine | [nextBusinessDay](../../../source/logic/nextbusinessday.md) |
| routine | [nextbusinessday](../../../source/logic/nextbusinessday.md) |

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DATEPATTERN | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PRINTNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PRINTNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_LANGUAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_language.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->

---
title: "Logical model — A"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.859d74
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — A

Entities of area **A** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  A_ASSET {
    identifier a_asset_id PK "Asset"
    text value "Search Key"
    text help "Comment/Help"
    identifier a_asset_group_id FK "Asset Group"
    identifier m_product_id FK "Product"
    text serno "Serial No"
    text lot "Lot No"
    text versionno "Version No"
    timestamp guaranteedate "Guarantee Date"
    timestamp assetservicedate "In Service Date"
    flag isowned "Owned"
    timestamp assetdepreciationdate "Asset Depreciation Date"
    number uselifeyears "Usable Life - Years"
    number uselifemonths "Usable Life - Months"
    number lifeuseunits "Life use"
    number useunits "Use units"
    flag isdisposed "Disposed"
    timestamp assetdisposaldate "Asset Disposal Date"
    flag isinposession "In Possession"
    text locationcomment "Location comment"
    identifier m_locator_id FK "Locator"
    identifier c_bpartner_id FK "Business Partner"
    identifier c_bpartner_location_id FK "Partner Location"
    identifier c_location_id FK "Address"
    flag processing "Process Now"
    flag isdepreciated "Depreciate"
    flag isfullydepreciated "Fully depreciated"
    identifier ad_user_id FK "User/Contact"
    identifier m_attributesetinstance_id FK "Attribute Set Instance"
    quantity qty "Quantity"
    identifier c_project_id FK "Project"
    identifier c_bpartnersr_id "BPartner (Agent)"
    identifier m_inoutline_id FK "Shipment/Receipt Line"
    timestamp lastmaintenencedate
    timestamp nextmaintenencedate "Next Maintenance"
    number lastmaintenanceuseunit
    number nextmaintenanceuseunit
    timestamp leaseterminationdate "Lease Termination"
    identifier lease_bpartner_id "Lessor"
    text lastmaintenancenote "Last Note"
    timestamp lastmaintenancedate "Last Maintenance"
    number lastmaintenanceunit "Last Unit"
    number nextmaintenenceunit "Next Unit"
    timestamp a_asset_createdate "Create Date"
    timestamp a_asset_revaldate "Revaluation Date"
    identifier a_parent_asset_id FK "Parent Asset"
    quantity a_qty_current "Current Qty"
    quantity a_qty_original "A_QTY_Original"
    text a_asset_uu "A_Asset_UU"
    identifier a_asset_class_id FK "Asset class"
    code a_asset_status "Asset Status"
    code a_asset_action "Asset Action"
    flag processed "Processed"
    timestamp assetactivationdate "Activation Date"
    text inventoryno "Inventory No"
    identifier a_asset_type_id FK "Asset Type"
    text a_assettype "Asset Type"
    identifier c_activity_id FK "Activity"
    text manufacturer "Manufacturer"
    number manufacturedyear "Manufactured Year"
  }
  A_ASSET_ACCT {
    identifier a_asset_id FK "Asset"
    identifier c_acctschema_id FK "Accounting Schema"
    identifier a_depreciation_id FK "Depreciation"
    number a_depreciation_acct "Depreciation Account"
    identifier a_accumdepreciation_acct FK "Accumulated Depreciation Account"
    text a_disposal_loss
    text a_disposal_gain
    number a_asset_acct "Asset Acct"
    identifier a_asset_acct_id PK "A_Asset_Acct_ID"
    code a_depreciation_manual_period "A_Depreciation_Manual_Period"
    identifier a_depreciation_table_header_id FK "A_Depreciation_Table_Header_ID"
    text a_reval_cost_offset_prior
    text a_reval_cost_offset
    code a_reval_cal_method "A_Reval_Cal_Method"
    text a_reval_accumdep_offset_prior
    text a_reval_accumdep_offset_cur
    number a_period_start "A_Period_Start"
    number a_period_end "A_Period_End"
    text a_disposal_revenue
    flag processing "Process Now"
    code postingtype "Posting Type"
    number a_split_percent "Split Percent"
    number a_salvage_value "Asset Salvage Value"
    text a_reval_depexp_offset
    number a_depreciation_variable_perc "Variable Percent"
    identifier a_depreciation_method_id FK "Depreciation Method"
    amount a_depreciation_manual_amount "A_Depreciation_Manual_Amount"
    identifier a_depreciation_conv_id FK "Convention Type"
    identifier a_asset_spread_id FK
    number a_disposal_gain_acct "Disposal Gain Acct"
    amount a_reval_cost_offset_prior_acct "Reval Cost Offset Prior Acct"
    amount a_reval_cost_offset_acct "Reval Cost Offset Acct"
    number a_reval_adep_offset_prior_acct "A_Reval_Accumdep_Offset_Prior"
    number a_reval_adep_offset_cur_acct "A_Reval_Accumdep_Offset_Cur"
    number a_disposal_revenue_acct "Disposal Revenue Acct"
    number a_disposal_loss_acct "Disposal Loss Acct"
    number a_reval_depexp_offset_acct "Reval Depexp Offset Acct"
    identifier a_depreciation_method_f_id "Depreciation Method (fiscal)"
    identifier a_depreciation_f_id "Depreciation (fiscal)"
    identifier a_depreciation_conv_f_id "Depreciation Convention (fiscal)"
    number a_depreciation_variable_perc_f "Variable Percent (fiscal)"
    timestamp validfrom "Valid from"
    text a_asset_acct_uu "A_Asset_Acct_UU"
  }
  A_ASSET_ADDITION {
    identifier a_asset_addition_id PK "Asset Addition"
    identifier a_asset_id FK "Asset"
    amount assetvalueamt "Asset value"
    identifier c_invoiceline_id FK "Invoice Line"
    quantity a_qty_current "Current Qty"
    identifier gl_journalbatch_id FK "Journal Batch"
    number line "Line No"
    code postingtype "Posting Type"
    identifier m_inoutline_id FK "Shipment/Receipt Line"
    text documentno "Document No"
    identifier c_invoice_id FK "Invoice"
    code a_sourcetype "Source Type"
    code a_capvsexp "Capital/Expense"
    text a_asset_addition_uu "A_Asset_Addition_UU"
    flag processed "Processed"
    code docstatus "Document Status"
    code docaction "Document Action"
    flag a_createasset "Create Asset"
    flag isapproved "Approved"
    identifier m_matchinv_id FK "Match Invoice"
    identifier m_product_id FK "Product"
    identifier m_attributesetinstance_id FK "Attribute Set Instance"
    identifier m_locator_id FK "Locator"
    identifier c_currency_id FK "Currency"
    identifier c_conversiontype_id FK "Currency Type"
    amount assetsourceamt "Source Amount"
    number deltauselifeyears
    number deltauselifeyears_f
    timestamp datedoc "Document Date"
    identifier i_fixedasset_id "Imported Fixed Asset"
    timestamp dateacct "Account Date"
    number currencyrate "Rate"
    number a_accumulated_depr
    number a_accumulated_depr_f
    identifier c_project_id FK "Project"
    flag processing "Process Now"
    text a_accumulated_depr_adjust
    amount assetamtentered "Entered Amount"
    flag posted "Posted"
    number a_period_start
    identifier c_charge_id FK "Charge"
    number processedon "Processed On"
    number a_salvage_value "Asset Salvage Value"
    identifier c_doctype_id FK "Document Type"
  }
  A_ASSET_CHANGE {
    identifier a_asset_change_id PK "A_Asset_Change_ID"
    identifier a_asset_id FK "Asset"
    code changetype "Change Type"
    timestamp changedate "Change Date"
    amount changeamt "Change Amt"
    number uselifeyears "Usable Life - Years"
    number uselifemonths "Usable Life - Months"
    number lifeuseunits "Life use"
    timestamp assetdepreciationdate "Asset Depreciation Date"
    identifier a_asset_retirement_id FK "Asset Retirement"
    identifier a_asset_addition_id FK "Asset Addition"
    text serno "Serial No"
    text lot "Lot No"
    text versionno "Version No"
    identifier a_accumdepreciation_acct FK "Accumulated Depreciation Account"
    timestamp a_asset_createdate "Create Date"
    text a_asset_spread_type
    text a_depreciation_calc_type
    code a_depreciation_manual_period "A_Depreciation_Manual_Period"
    quantity a_qty_original "A_QTY_Original"
    quantity a_qty_current "Current Qty"
    number a_period_start "A_Period_Start"
    number a_period_end "A_Period_End"
    identifier a_parent_asset_id "Parent Asset"
    text a_disposal_revenue
    text a_disposal_loss
    number a_depreciation_variable_perc "Variable Percent"
    identifier a_depreciation_table_header_id FK "A_Depreciation_Table_Header_ID"
    identifier c_acctschema_id FK "Accounting Schema"
    amount assetvalueamt "Asset value"
    timestamp assetservicedate "In Service Date"
    amount assetmarketvalueamt "Market value Amount"
    timestamp assetdisposaldate "Asset Disposal Date"
    amount assetbookvalueamt "Asset Book Value Amt"
    amount assetaccumdepreciationamt "Asset Accum Depreciation Amt"
    identifier ad_user_id FK "User/Contact"
    flag isinposession "In Possession"
    flag isfullydepreciated "Fully depreciated"
    flag isdisposed "Disposed"
    flag isdepreciated "Depreciate"
    text depreciationtype
    timestamp dateacct "Account Date"
    number useunits "Use units"
    text textdetails "Details"
    code postingtype "Posting Type"
    flag isowned "Owned"
    text conventiontype
    identifier c_validcombination_id "Combination"
    identifier c_location_id FK "Address"
    identifier c_bpartner_location_id FK "Partner Location"
    identifier c_bpartner_id FK "Business Partner"
    number a_split_percent "Split Percent"
    number a_salvage_value "Asset Salvage Value"
    number a_reval_depexp_offset "Revaluation Expense Offs"
    amount a_reval_cost_offset_prior "Revaluation Cost Offset for Prior Year"
    amount a_reval_cost_offset "Revaluation Cost Offset for Current Year"
    code a_reval_cal_method "A_Reval_Cal_Method"
    number a_reval_accumdep_offset_prior "Revaluation Accumulated Depreciation Offset for Prior Year"
    number a_reval_accumdep_offset_cur "Revaluation Accumulated Depreciation Offset for Current Year"
    amount a_depreciation_manual_amount "A_Depreciation_Manual_Amount"
    number a_depreciation_acct "Depreciation Account"
    timestamp a_asset_revaldate "Revaluation Date"
    number a_asset_acct "Asset Acct"
    identifier a_asset_acct_id "A_Asset_Acct_ID"
    text a_asset_change_uu "A_Asset_Change_UU"
    number a_disposal_revenue_acct "Disposal Revenue Acct"
    number a_disposal_loss_acct "Disposal Loss Acct"
    number a_reval_depexp_offset_acct "Reval Depexp Offset Acct"
    amount a_reval_cost_offset_prior_acct "Reval Cost Offset Prior Acct"
    amount a_reval_cost_offset_acct "Reval Cost Offset Acct"
    number a_reval_adep_offset_prior_acct "A_Reval_Accumdep_Offset_Prior"
    number a_reval_adep_offset_cur_acct "A_Reval_Accumdep_Offset_Cur"
  }
  A_ASSET_CHANGE_AMT {
    identifier a_asset_change_id PK, FK
    identifier c_acctschema_id PK, FK
    amount assetvalueamt
    amount assetmarketvalueamt
    amount assetbookvalueamt
    amount assetaccumdepreciationamt
  }
  A_ASSET_CLASS {
    identifier a_asset_class_id PK "Asset class"
    text value "Search Key"
    number a_life_period_min "Life periods (min)"
    number a_life_period_max "Life periods (max)"
    text a_value_2004 "Value 2004"
    number a_life_period_2004 "Life Periods 2004 (min)"
    number mfx_grupa "Fixed Asset Group"
    number mfx_subgrupa "Fixed Asset Subgroup"
    number mfx_clasa "Fixed Asset Class"
    number mfx_subclasa "Fixed Asset Subclass"
    text a_asset_class_uu "A_Asset_Class_UU"
  }
  A_ASSET_DELIVERY {
    identifier a_asset_delivery_id PK "Asset Delivery"
    identifier a_asset_id FK "Asset"
    timestamp movementdate "Movement Date"
    text serno "Serial No"
    text lot "Lot No"
    text versionno "Version No"
    identifier m_inoutline_id FK "Shipment/Receipt Line"
    text email "EMail Address"
    text messageid "Message ID"
    text deliveryconfirmation "Delivery Confirmation"
    text url "URL"
    text remote_addr "Remote Addr"
    text remote_host "Remote Host"
    text referrer "Referrer"
    identifier ad_user_id FK "User/Contact"
    identifier m_productdownload_id FK "Product Download"
    text a_asset_delivery_uu "A_Asset_Delivery_UU"
  }
  A_ASSET_DISPOSED {
    identifier a_asset_disposed_id PK "Asset Disposed"
    identifier a_asset_id FK "Asset"
    timestamp a_disposed_date "Disposed Date"
    code a_disposed_reason "Disposed Reason"
    identifier c_period_id FK "Period"
    timestamp datedoc "Document Date"
    flag processed "Processed"
    flag processing "Process Now"
    timestamp dateacct "Account Date"
    number a_proceeds "Asset Proceeds"
    code a_disposed_method "Disposed Method"
    identifier a_asset_trade_id "Asset Trade"
    text a_asset_disposed_uu "A_Asset_Disposed_UU"
    code docaction "Document Action"
    code docstatus "Document Status"
    flag isapproved "Approved"
    text documentno "Document No"
    code a_activation_method "Activation Method"
    flag isdisposed "Disposed"
    code a_asset_status "Asset Status"
    amount a_disposal_amt "Disposal Amount"
    number expense "Expense"
    number a_accumulated_depr "Accumulated Depreciation"
    code postingtype "Posting Type"
    flag posted "Posted"
    number a_accumulated_depr_delta "Accumulated Depreciation (delta)"
    amount a_asset_cost "Asset Cost"
    number processedon "Processed On"
    identifier c_invoice_id FK "Invoice"
    identifier c_invoiceline_id FK "Invoice Line"
    identifier c_doctype_id FK "Document Type"
  }
  A_ASSET_GROUP {
    identifier a_asset_group_id PK "Asset Group"
    text help "Comment/Help"
    flag isowned "Owned"
    flag isdepreciated "Depreciate"
    flag isoneassetperuom "One Asset Per UOM"
    flag iscreateasactive "Create As Active"
    flag istrackissues "Track Issues"
    text a_asset_group_uu "A_Asset_Group_UU"
    identifier a_asset_class_id FK "Asset class"
    flag isdefault "Default"
    identifier a_asset_type_id FK "Asset Type"
    flag isfixedasset "Is Fixed Asset"
  }
  A_ASSET_GROUP_ACCT {
    identifier a_asset_group_id FK "Asset Group"
    identifier c_acctschema_id FK "Accounting Schema"
    number a_asset_acct "Asset Acct"
    number a_depreciation_acct "Depreciation Account"
    identifier a_accumdepreciation_acct FK "Accumulated Depreciation Account"
    text a_disposal_loss
    text a_disposal_gain
    identifier a_depreciation_id FK "Depreciation"
    identifier a_asset_group_acct_id PK "Asset Group Accounting"
    code a_depreciation_manual_period "A_Depreciation_Manual_Period"
    number a_depreciation_variable_perc "Variable Percent"
    number a_split_percent "Split Percent"
    text a_reval_depexp_offset
    text a_reval_cost_offset_prior
    text a_reval_cost_offset
    code a_reval_cal_method "A_Reval_Cal_Method"
    text a_reval_accumdep_offset_prior
    text a_reval_accumdep_offset_cur
    text a_disposal_revenue
    number uselifeyears "Usable Life - Years"
    number uselifemonths "Usable Life - Months"
    flag processing "Process Now"
    code postingtype "Posting Type"
    text depreciationtype
    text conventiontype
    identifier a_depreciation_table_header_id FK "A_Depreciation_Table_Header_ID"
    amount a_depreciation_manual_amount "A_Depreciation_Manual_Amount"
    text a_depreciation_calc_type
    text a_asset_spread_type
    number a_reval_depexp_offset_acct "Reval Depexp Offset Acct"
    amount a_reval_cost_offset_prior_acct "Reval Cost Offset Prior Acct"
    amount a_reval_cost_offset_acct "Reval Cost Offset Acct"
    number a_reval_adep_offset_prior_acct "A_Reval_Accumdep_Offset_Prior"
    number a_reval_adep_offset_cur_acct "A_Reval_Accumdep_Offset_Cur"
    number a_disposal_gain_acct "Disposal Gain Acct"
    identifier a_depreciation_method_id FK "Depreciation Method"
    identifier a_depreciation_conv_f_id "Depreciation Convention (fiscal)"
    identifier a_depreciation_conv_id FK "Convention Type"
    identifier a_depreciation_method_f_id "Depreciation Method (fiscal)"
    number a_depreciation_variable_perc_f "Variable Percent (fiscal)"
    identifier a_depreciation_f_id "Depreciation (fiscal)"
    number uselifeyears_f "Use Life - Years (fiscal)"
    number uselifemonths_f "Use Life - Months (fiscal)"
    number a_disposal_revenue_acct "Disposal Revenue Acct"
    number a_disposal_loss_acct "Disposal Loss Acct"
    text a_asset_group_acct_uu "A_Asset_Group_Acct_UU"
  }
  A_ASSET_GROUP_TRL {
    identifier a_asset_group_id PK, FK
    text a_asset_group_trl_uu
    identifier ad_language PK, FK
    text help
    text istranslated
  }
  A_ASSET_INFO_FIN {
    identifier a_asset_info_fin_id PK "Asset Info Financial ID"
    code a_due_on "Asset Due On"
    code a_finance_meth "Asset Finance Method"
    flag a_purchase_option "Purchase Option"
    number a_purchase_option_credit_per "Purchase Option Credit %"
    identifier c_bpartner_id FK "Business Partner"
    text textmsg "Text Message"
    amount a_purchase_price "Purchase Price"
    number a_purchase_option_credit "Purchase Option Credit"
    number a_monthly_payment "Asset Monthly Payment"
    timestamp a_expired_date "Asset Expired Date"
    timestamp a_contract_date "Contract Date"
    identifier a_asset_id FK "Asset"
    text a_asset_info_fin_uu "A_Asset_Info_Fin_UU"
    flag processed "Processed"
  }
  A_ASSET_INFO_LIC {
    identifier a_asset_info_lic_id PK "A_Asset_Info_Lic_ID"
    number a_license_fee "Asset License Fee"
    timestamp a_renewal_date "Asset Renewal Date"
    text text "Description"
    text a_state "Account State"
    text a_license_no "Asset License No"
    text a_issuing_agency "Issuing Agency"
    identifier a_asset_id FK "Asset"
    text a_asset_info_lic_uu "A_Asset_Info_Lic_UU"
    flag processed "Processed"
  }
  A_ASSET_PRODUCT {
    identifier a_asset_product_id PK "Asset Product"
    identifier a_asset_id FK "Asset"
    identifier m_product_id FK "Product"
    identifier m_attributesetinstance_id FK "Attribute Set Instance"
    identifier m_locator_id FK "Locator"
    quantity a_qty_current "Current Qty"
    text a_asset_product_uu "A_Asset_Product_UU"
  }
  A_ASSET_RETIREMENT {
    identifier a_asset_retirement_id PK "Asset Retirement"
    identifier a_asset_id FK "Asset"
    amount assetvalueamt "Asset value"
    amount assetmarketvalueamt "Market value Amount"
    identifier c_invoiceline_id FK "Invoice Line"
    text a_asset_retirement_uu "A_Asset_Retirement_UU"
  }
  A_ASSET_REVAL {
    identifier a_asset_reval_id PK "Asset Revaluation"
    identifier a_asset_id FK "Asset"
    timestamp dateacct "Account Date"
    timestamp datedoc "Document Date"
    code docstatus "Document Status"
    text documentno "Document No"
    flag posted "Posted"
    code postingtype "Posting Type"
    flag processed "Processed"
    flag processing "Process Now"
    amount a_asset_cost "Asset Cost"
    number a_accumulated_depr "Accumulated Depreciation"
    amount a_asset_cost_change "Asset Cost Change"
    number a_change_acumulated_depr "Change Accumulated Depreciation"
    code docaction "Document Action"
    number processedon "Processed On"
    text a_asset_reval_uu "A_Asset_Reval_UU"
  }
  A_ASSET_SPLIT {
    identifier a_asset_split_id PK "Asset Split"
    amount a_amount_split "Amount Split"
    identifier a_asset_acct_id "A_Asset_Acct_ID"
    number a_percent_original "Original Percent"
    quantity a_qty_current "Current Qty"
    code a_split_type "Split Type"
    identifier c_period_id FK "Period"
    flag processing "Process Now"
    flag processed "Processed"
    code postingtype "Posting Type"
    timestamp dateacct "Account Date"
    flag a_transfer_balance_is "A_Transfer_Balance_IS"
    quantity a_qty_split "Qty. Split"
    number a_percent_split "A_Percent_Split"
    identifier a_depreciation_workfile_id "A_Depreciation_Workfile_ID"
    amount a_asset_cost "Asset Cost"
    identifier a_asset_id "Asset"
    identifier a_asset_id_to FK "To Asset ID"
    text a_asset_split_uu "A_Asset_Split_UU"
  }
  A_ASSET_SPREAD {
    identifier a_asset_spread_id PK
    text a_asset_spread_type
    number a_period_10
    number a_period_12
    number a_period_14
    number a_period_3
    number a_period_5
    number a_period_7
    number a_period_9
    number a_period_8
    number a_period_6
    number a_period_4
    number a_period_2
    number a_period_13
    number a_period_11
    number a_period_1
    text a_asset_spread_uu
  }
  A_ASSET_TRANSFER {
    identifier a_asset_acct_id "A_Asset_Acct_ID"
    identifier a_asset_transfer_id PK "A_Asset_Transfer_ID"
    identifier a_accumdepreciation_acct FK "Accumulated Depreciation Account"
    text a_asset_acct_new
    number a_depreciation_acct "Depreciation Account"
    text a_depreciation_acct_str "A_Depreciation_Acct_Str"
    text a_disposal_loss_new
    flag a_transfer_balance_is "A_Transfer_Balance_IS"
    flag a_transfer_balance "A_Transfer_Balance"
    number a_split_percent "Split Percent"
    number a_period_start "A_Period_Start"
    number a_period_end "A_Period_End"
    text a_disposal_revenue_str "Disposal Revenue Str"
    text a_disposal_revenue_new
    number a_disposal_revenue "Disposal Revenue"
    text a_disposal_loss_str "Disposal Loss Str"
    flag processing "Process Now"
    flag processed "Processed"
    code postingtype "Posting Type"
    timestamp dateacct "Account Date"
    identifier c_period_id FK "Period"
    identifier c_acctschema_id FK "Accounting Schema"
    number a_disposal_loss "Loss on Disposal"
    text a_depreciation_acct_new
    identifier a_asset_id FK "Asset"
    text a_asset_acct_str "A_Asset_Acct_Str"
    text a_accumdepreciation_acct_new
    text a_accumdepreciation_acct_str "Old Asset Cost Acct"
    number a_asset_acct "Asset Acct"
    text a_asset_transfer_uu "A_Asset_Transfer_UU"
    number a_accumdepreciation_new_acct "Accumulated Depreciation Account (new)"
    number a_depreciation_new_acct "Depreciation Acct (new)"
    number a_disposal_loss_acct "Disposal Loss Acct"
    number a_disposal_revenue_new_acct "Disposal Revenue Acct (new)"
    number a_disposal_revenue_acct "Disposal Revenue Acct"
    number a_disposal_loss_new_acct "Disposal Loss Acct (new)"
    number a_asset_new_acct "Asset Acct (new)"
    code docaction "Document Action"
    code docstatus "Document Status"
    flag posted "Posted"
    code a_capvsexp "Capital/Expense"
    number a_accumulated_depr_f "Accumulated Depreciation (fiscal)"
    text documentno "Document No"
    timestamp datedoc "Document Date"
    number processedon "Processed On"
  }
  A_ASSET_TYPE {
    identifier a_asset_type_id PK "Asset Type"
    text value "Search Key"
    code isowned "Owned"
    code isinposession "In Possession"
    code isdepreciable "Is Depreciable"
    text a_asset_type_uu "A_Asset_Type_UU"
  }
  A_DEPRECIATION {
    identifier a_depreciation_id PK "Depreciation"
    text depreciationtype "Depreciation Type"
    text script
    flag processed "Processed"
    text text "Description"
    text a_depreciation_uu "A_Depreciation_UU"
  }
  A_DEPRECIATION_CONVENTION {
    identifier a_depreciation_convention_id PK "Depreciation Convention"
    text conventiontype "Convention Type"
    flag processed "Processed"
    text textmsg "Text Message"
    flag processing "Process Now"
    text a_depreciation_convention_uu "A_Depreciation_Convention_UU"
  }
  A_DEPRECIATION_EXP {
    identifier a_depreciation_exp_id PK "A_Depreciation_Exp_ID"
    code a_entry_type "Entry Type"
    timestamp dateacct "Account Date"
    number expense "Expense"
    flag isdepreciated "Depreciate"
    flag processed "Processed"
    code postingtype "Posting Type"
    number a_period "Asset Period"
    identifier a_asset_id FK "Asset"
    text a_depreciation_exp_uu "A_Depreciation_Exp_UU"
    identifier dr_account_id "Account (debit)"
    identifier cr_account_id "Account (credit)"
    number expense_f "Expense (fiscal)"
    flag processing "Process Now"
    text help "Comment/Help"
    amount a_asset_cost "Asset Cost"
    number a_accumulated_depr "Accumulated Depreciation"
    number a_accumulated_depr_f "Accumulated Depreciation (fiscal)"
    number uselifemonths "Usable Life - Months"
    number uselifemonths_f "Use Life - Months (fiscal)"
    number a_asset_remaining "Remaining Amt"
    number a_asset_remaining_f "Remaining Amt (fiscal)"
    amount a_asset_cost_delta "Delta Asset Cost"
    number a_accumulated_depr_delta "Accumulated Depreciation (delta)"
    number a_accumulated_depr_f_delta "Accumulated Depreciation - fiscal (delta)"
    identifier a_asset_addition_id FK "Asset Addition"
    identifier a_asset_disposed_id FK "Asset Disposed"
    identifier a_depreciation_entry_id FK "Depreciation Entry"
    identifier a_account_number_acct FK "A_Account_Number_Acct"
    identifier c_acctschema_id FK "Accounting Schema"
  }
  A_DEPRECIATION_METHOD {
    identifier a_depreciation_method_id PK "Depreciation Method"
    text depreciationtype "Depreciation Type"
    flag processed "Processed"
    text text "Description"
    text a_depreciation_method_uu "A_Depreciation_Method_UU"
  }
  A_DEPRECIATION_TABLE_HEADER {
    identifier a_depreciation_table_header_id PK "A_Depreciation_Table_Header_ID"
    code a_term "Period/Yearly"
    flag processed "Processed"
    code a_table_rate_type "Type"
    text a_depreciation_table_code "Depreciation Code"
    text a_depreciation_table_header_uu "A_Depreciation_Table_Header_UU"
  }
  A_DEPRECIATION_WORKFILE {
    identifier a_depreciation_workfile_id PK "A_Depreciation_Workfile_ID"
    number a_accumulated_depr "Accumulated Depreciation"
    amount a_asset_cost "Asset Cost"
    identifier a_asset_id FK "Asset"
    number a_asset_life_current_year "A_Asset_Life_Current_Year"
    number a_period_forecast "A_Period_Forecast"
    number a_prior_year_accumulated_depr "A_Prior_Year_Accumulated_Depr"
    code postingtype "Posting Type"
    flag isdepreciated "Depreciate"
    timestamp dateacct "Account Date"
    timestamp assetdepreciationdate "Asset Depreciation Date"
    number a_salvage_value "Asset Salvage Value"
    quantity a_qty_current "Current Qty"
    flag processing "Process Now"
    number a_period_posted "A_Period_Posted"
    number a_life_period "Life Periods"
    number a_asset_life_years "Life Years"
    amount a_base_amount "A_Base_Amount"
    number a_calc_accumulated_depr "A_Calc_Accumulated_Depr"
    number a_curr_dep_exp "A_Curr_Dep_Exp"
    number a_current_period "Current Period"
    text a_depreciation_workfile_uu "A_Depreciation_Workfile_UU"
    number a_accumulated_depr_f "Accumulated Depreciation (fiscal)"
    number a_asset_life_years_f "Life Years (fiscal)"
    number a_life_period_f "Life Period (fiscal)"
    number uselifeyears "Usable Life - Years"
    number uselifemonths "Usable Life - Months"
    number uselifeyears_f "Use Life - Years (fiscal)"
    number uselifemonths_f "Use Life - Months (fiscal)"
    number a_asset_remaining "Remaining Amt"
    number a_asset_remaining_f "Remaining Amt (fiscal)"
    code a_tip_finantare "Financing Type"
    number a_valoare_cofinantare "Own contribution"
    number a_valoare_tert "Third contribution"
    identifier a_fundingmode_id FK "Asset Funding Mode"
    flag processed "Processed"
    identifier c_acctschema_id FK "Accounting Schema"
  }
  A_FUNDINGMODE {
    identifier a_fundingmode_id PK "Asset Funding Mode"
    text value "Search Key"
    text a_fundingmode_uu "A_FundingMode_UU"
  }
  A_REGISTRATION {
    identifier a_registration_id PK "Registration"
    text help "Comment/Help"
    identifier a_asset_id FK "Asset"
    identifier m_product_id FK "Product"
    identifier c_bpartner_id FK "Business Partner"
    identifier ad_user_id FK "User/Contact"
    flag isregistered "Registered"
    flag isinproduction "In Production"
    flag isallowpublish "Allowed to be Published"
    text remote_host "Remote Host"
    text remote_addr "Remote Addr"
    flag processing "Process Now"
    timestamp assetservicedate "In Service Date"
    text note "Note"
    text a_registration_uu "A_Registration_UU"
  }
  A_REGISTRATIONATTRIBUTE {
    identifier a_registrationattribute_id PK "Registration Attribute"
    number seqno "Sequence"
    identifier ad_reference_id FK "Reference"
    text columnname "DB Column Name"
    identifier ad_reference_value_id "Reference Key"
    flag isselfservice "Self-Service"
    text a_registrationattribute_uu "A_RegistrationAttribute_UU"
  }
  A_REGISTRATIONVALUE {
    identifier a_registration_id PK, FK "Registration"
    identifier a_registrationattribute_id PK, FK "Registration Attribute"
    text a_registrationvalue_uu "A_RegistrationValue_UU"
  }
  A_ASSET |o--o{ A_ASSET : "Parent Asset"
  A_ASSET_CLASS |o--o{ A_ASSET : "Asset class"
  A_ASSET_GROUP ||--o{ A_ASSET : "Asset Group"
  A_ASSET_TYPE |o--o{ A_ASSET : "Asset Type"
  A_ASSET ||--o{ A_ASSET_ACCT : "Asset"
  A_ASSET_SPREAD |o--o{ A_ASSET_ACCT : "A_ASSET_SPREAD_ID"
  A_DEPRECIATION ||--o{ A_ASSET_ACCT : "Depreciation"
  A_DEPRECIATION_CONVENTION |o--o{ A_ASSET_ACCT : "Convention Type"
  A_DEPRECIATION_METHOD |o--o{ A_ASSET_ACCT : "Depreciation Method"
  A_DEPRECIATION_TABLE_HEADER |o--o{ A_ASSET_ACCT : "A_Depreciation_Table_Header_ID"
  A_ASSET ||--o{ A_ASSET_ADDITION : "Asset"
  A_ASSET ||--o{ A_ASSET_CHANGE : "Asset"
  A_ASSET_ADDITION |o--o{ A_ASSET_CHANGE : "Asset Addition"
  A_ASSET_RETIREMENT |o--o{ A_ASSET_CHANGE : "Asset Retirement"
  A_DEPRECIATION_TABLE_HEADER |o--o{ A_ASSET_CHANGE : "A_Depreciation_Table_Header_ID"
  A_ASSET_CHANGE ||--o{ A_ASSET_CHANGE_AMT : "A_ASSET_CHANGE_ID"
  A_ASSET ||--o{ A_ASSET_DELIVERY : "Asset"
  A_ASSET ||--o{ A_ASSET_DISPOSED : "Asset"
  A_ASSET_CLASS |o--o{ A_ASSET_GROUP : "Asset class"
  A_ASSET_TYPE |o--o{ A_ASSET_GROUP : "Asset Type"
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_ACCT : "Asset Group"
  A_DEPRECIATION ||--o{ A_ASSET_GROUP_ACCT : "Depreciation"
  A_DEPRECIATION_CONVENTION |o--o{ A_ASSET_GROUP_ACCT : "Convention Type"
  A_DEPRECIATION_METHOD |o--o{ A_ASSET_GROUP_ACCT : "Depreciation Method"
  A_DEPRECIATION_TABLE_HEADER |o--o{ A_ASSET_GROUP_ACCT : "A_Depreciation_Table_Header_ID"
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_TRL : "A_ASSET_GROUP_ID"
  A_ASSET ||--o{ A_ASSET_INFO_FIN : "Asset"
  A_ASSET ||--o{ A_ASSET_INFO_LIC : "Asset"
  A_ASSET ||--o{ A_ASSET_PRODUCT : "Asset"
  A_ASSET ||--o{ A_ASSET_RETIREMENT : "Asset"
  A_ASSET ||--o{ A_ASSET_REVAL : "Asset"
  A_ASSET |o--o{ A_ASSET_SPLIT : "To Asset ID"
  A_ASSET ||--o{ A_ASSET_TRANSFER : "Asset"
  A_ASSET ||--o{ A_DEPRECIATION_EXP : "Asset"
  A_ASSET_ADDITION |o--o{ A_DEPRECIATION_EXP : "Asset Addition"
  A_ASSET_DISPOSED |o--o{ A_DEPRECIATION_EXP : "Asset Disposed"
  A_ASSET ||--o{ A_DEPRECIATION_WORKFILE : "Asset"
  A_FUNDINGMODE |o--o{ A_DEPRECIATION_WORKFILE : "Asset Funding Mode"
  A_ASSET |o--o{ A_REGISTRATION : "Asset"
  A_REGISTRATION ||--o{ A_REGISTRATIONVALUE : "Registration"
  A_REGISTRATIONATTRIBUTE ||--o{ A_REGISTRATIONVALUE : "Registration Attribute"
```

12 more table(s) of this area are not drawn (the best connected are): [A_ASSET_USE](../../source/data-model/a/a_asset_use.md), [A_DEPRECIATION_BUILD](../../source/data-model/a/a_depreciation_build.md), [A_DEPRECIATION_ENTRY](../../source/data-model/a/a_depreciation_entry.md), [A_DEPRECIATION_FORECAST](../../source/data-model/a/a_depreciation_forecast.md), [A_FUNDINGMODE_ACCT](../../source/data-model/a/a_fundingmode_acct.md), [A_REGISTRATIONPRODUCT](../../source/data-model/a/a_registrationproduct.md), [A_ASSET_INFO_INS](../../source/data-model/a/a_asset_info_ins.md), [A_ASSET_INFO_OTH](../../source/data-model/a/a_asset_info_oth.md), [A_ASSET_INFO_TAX](../../source/data-model/a/a_asset_info_tax.md), [A_ASSET_REVAL_ENTRY](../../source/data-model/a/a_asset_reval_entry.md), [A_ASSET_REVAL_INDEX](../../source/data-model/a/a_asset_reval_index.md), [A_DEPRECIATION_TABLE_DETAIL](../../source/data-model/a/a_depreciation_table_detail.md).

**Coded columns** (their values and meanings are on the table page): [A_ASSET.a_asset_status](../../source/data-model/a/a_asset.md#codes), [A_ASSET.a_asset_action](../../source/data-model/a/a_asset.md#codes), [A_ASSET_ACCT.a_depreciation_manual_period](../../source/data-model/a/a_asset_acct.md#codes), [A_ASSET_ACCT.a_reval_cal_method](../../source/data-model/a/a_asset_acct.md#codes), [A_ASSET_ACCT.postingtype](../../source/data-model/a/a_asset_acct.md#codes), [A_ASSET_ADDITION.postingtype](../../source/data-model/a/a_asset_addition.md#codes), [A_ASSET_ADDITION.a_sourcetype](../../source/data-model/a/a_asset_addition.md#codes), [A_ASSET_ADDITION.a_capvsexp](../../source/data-model/a/a_asset_addition.md#codes), [A_ASSET_ADDITION.docstatus](../../source/data-model/a/a_asset_addition.md#codes), [A_ASSET_ADDITION.docaction](../../source/data-model/a/a_asset_addition.md#codes), [A_ASSET_CHANGE.changetype](../../source/data-model/a/a_asset_change.md#codes), [A_ASSET_CHANGE.a_depreciation_manual_period](../../source/data-model/a/a_asset_change.md#codes), [A_ASSET_CHANGE.postingtype](../../source/data-model/a/a_asset_change.md#codes), [A_ASSET_CHANGE.a_reval_cal_method](../../source/data-model/a/a_asset_change.md#codes), [A_ASSET_DISPOSED.a_disposed_reason](../../source/data-model/a/a_asset_disposed.md#codes), [A_ASSET_DISPOSED.a_disposed_method](../../source/data-model/a/a_asset_disposed.md#codes), [A_ASSET_DISPOSED.docaction](../../source/data-model/a/a_asset_disposed.md#codes), [A_ASSET_DISPOSED.docstatus](../../source/data-model/a/a_asset_disposed.md#codes), [A_ASSET_DISPOSED.a_activation_method](../../source/data-model/a/a_asset_disposed.md#codes), [A_ASSET_DISPOSED.a_asset_status](../../source/data-model/a/a_asset_disposed.md#codes), [A_ASSET_DISPOSED.postingtype](../../source/data-model/a/a_asset_disposed.md#codes), [A_ASSET_GROUP_ACCT.a_depreciation_manual_period](../../source/data-model/a/a_asset_group_acct.md#codes), [A_ASSET_GROUP_ACCT.a_reval_cal_method](../../source/data-model/a/a_asset_group_acct.md#codes), [A_ASSET_GROUP_ACCT.postingtype](../../source/data-model/a/a_asset_group_acct.md#codes), [A_ASSET_INFO_FIN.a_due_on](../../source/data-model/a/a_asset_info_fin.md#codes), [A_ASSET_INFO_FIN.a_finance_meth](../../source/data-model/a/a_asset_info_fin.md#codes), [A_ASSET_INFO_TAX.a_finance_meth](../../source/data-model/a/a_asset_info_tax.md#codes), [A_ASSET_REVAL.docstatus](../../source/data-model/a/a_asset_reval.md#codes), [A_ASSET_REVAL.postingtype](../../source/data-model/a/a_asset_reval.md#codes), [A_ASSET_REVAL.docaction](../../source/data-model/a/a_asset_reval.md#codes), [A_ASSET_REVAL_ENTRY.a_reval_cal_method](../../source/data-model/a/a_asset_reval_entry.md#codes), [A_ASSET_REVAL_ENTRY.a_reval_multiplier](../../source/data-model/a/a_asset_reval_entry.md#codes), [A_ASSET_REVAL_ENTRY.postingtype](../../source/data-model/a/a_asset_reval_entry.md#codes), [A_ASSET_REVAL_ENTRY.a_reval_effective_date](../../source/data-model/a/a_asset_reval_entry.md#codes), [A_ASSET_REVAL_ENTRY.a_rev_code](../../source/data-model/a/a_asset_reval_entry.md#codes), [A_ASSET_REVAL_INDEX.a_reval_multiplier](../../source/data-model/a/a_asset_reval_index.md#codes), [A_ASSET_REVAL_INDEX.a_reval_code](../../source/data-model/a/a_asset_reval_index.md#codes), [A_ASSET_SPLIT.a_split_type](../../source/data-model/a/a_asset_split.md#codes), [A_ASSET_SPLIT.postingtype](../../source/data-model/a/a_asset_split.md#codes), [A_ASSET_TRANSFER.postingtype](../../source/data-model/a/a_asset_transfer.md#codes), [A_ASSET_TRANSFER.docaction](../../source/data-model/a/a_asset_transfer.md#codes), [A_ASSET_TRANSFER.docstatus](../../source/data-model/a/a_asset_transfer.md#codes), [A_ASSET_TRANSFER.a_capvsexp](../../source/data-model/a/a_asset_transfer.md#codes), [A_ASSET_TYPE.isowned](../../source/data-model/a/a_asset_type.md#codes), [A_ASSET_TYPE.isinposession](../../source/data-model/a/a_asset_type.md#codes), [A_ASSET_TYPE.isdepreciable](../../source/data-model/a/a_asset_type.md#codes), [A_DEPRECIATION_BUILD.postingtype](../../source/data-model/a/a_depreciation_build.md#codes), [A_DEPRECIATION_ENTRY.a_entry_type](../../source/data-model/a/a_depreciation_entry.md#codes), [A_DEPRECIATION_ENTRY.postingtype](../../source/data-model/a/a_depreciation_entry.md#codes), [A_DEPRECIATION_ENTRY.docstatus](../../source/data-model/a/a_depreciation_entry.md#codes), [A_DEPRECIATION_ENTRY.docaction](../../source/data-model/a/a_depreciation_entry.md#codes), [A_DEPRECIATION_EXP.a_entry_type](../../source/data-model/a/a_depreciation_exp.md#codes), [A_DEPRECIATION_EXP.postingtype](../../source/data-model/a/a_depreciation_exp.md#codes), [A_DEPRECIATION_FORECAST.postingtype](../../source/data-model/a/a_depreciation_forecast.md#codes), [A_DEPRECIATION_TABLE_DETAIL.a_table_rate_type](../../source/data-model/a/a_depreciation_table_detail.md#codes), [A_DEPRECIATION_TABLE_HEADER.a_term](../../source/data-model/a/a_depreciation_table_header.md#codes), [A_DEPRECIATION_TABLE_HEADER.a_table_rate_type](../../source/data-model/a/a_depreciation_table_header.md#codes), [A_DEPRECIATION_WORKFILE.postingtype](../../source/data-model/a/a_depreciation_workfile.md#codes), [A_DEPRECIATION_WORKFILE.a_tip_finantare](../../source/data-model/a/a_depreciation_workfile.md#codes).

---
title: "ADEMPIERE.C_VALIDCOMBINATION"
order: 636
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.395af4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_VALIDCOMBINATION

<!-- ekos:manual id="source-adempiere.c_validcombination" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_VALIDCOMBINATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ALIAS` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 10 | `COMBINATION` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISFULLYQUALIFIED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 14 | `ACCOUNT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 15 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 16 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 17 | `AD_ORGTRX_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 18 | `C_LOCFROM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 19 | `C_LOCTO_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 20 | `C_SALESREGION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_SALESREGION.C_SALESREGION_ID](../../source/tables/adempiere.c_salesregion.md) |  |  |  |
| 21 | `C_PROJECT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PROJECT.C_PROJECT_ID](../../source/tables/adempiere.c_project.md) |  |  |  |
| 22 | `C_CAMPAIGN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CAMPAIGN.C_CAMPAIGN_ID](../../source/tables/adempiere.c_campaign.md) |  |  |  |
| 23 | `C_ACTIVITY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ACTIVITY.C_ACTIVITY_ID](../../source/tables/adempiere.c_activity.md) |  |  |  |
| 24 | `USER1_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 25 | `USER2_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 26 | `C_SUBACCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_SUBACCT.C_SUBACCT_ID](../../source/tables/adempiere.c_subacct.md) |  |  |  |
| 27 | `USERELEMENT1_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 28 | `USERELEMENT2_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 29 | `C_VALIDCOMBINATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_VC |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_VC |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_VC |
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CVALIDCOMBINATION |
| → references | [ADEMPIERE.C_ACTIVITY](../../source/tables/adempiere.c_activity.md) | C_ACTIVITY_ID → C_ACTIVITY_ID | CACTIVITY_CVALIDCOMBINATION |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_VC |
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | ACCOUNT_ID → C_ELEMENTVALUE_ID | CELEMENTVALUEACCOUNT_VC |
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | USER1_ID → C_ELEMENTVALUE_ID | CELEMENTVALUEUSER1_VC |
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | USER2_ID → C_ELEMENTVALUE_ID | CELEMENTVALUEUSER2_VC |
| → references | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_PROJECT_ID → C_PROJECT_ID | CPROJECT_VC |
| → references | [ADEMPIERE.C_SALESREGION](../../source/tables/adempiere.c_salesregion.md) | C_SALESREGION_ID → C_SALESREGION_ID | CSALESREGION_VC |
| → references | [ADEMPIERE.C_SUBACCT](../../source/tables/adempiere.c_subacct.md) | C_SUBACCT_ID → C_SUBACCT_ID | CSUBACCT_CVALIDCOMBINATION |
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_LOCFROM_ID → C_LOCATION_ID | MLOCATIONFROM_VC |
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_LOCTO_ID → C_LOCATION_ID | MLOCATIONTO_VC |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_VC |
| → references | [ADEMPIERE.C_CAMPAIGN](../../source/tables/adempiere.c_campaign.md) | C_CAMPAIGN_ID → C_CAMPAIGN_ID | SOCAMPAIGN_VC |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_ACCUMDEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | AACCUMDEPRECIATION_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_ASSET_ACCT → C_VALIDCOMBINATION_ID | AASSETVC_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_DEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | ADEPRECIATIONVC_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_DISPOSAL_GAIN_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALGAIN_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_DISPOSAL_LOSS_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALLOSS_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_DISPOSAL_REVENUE_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALREVENUE_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_REVAL_ADEP_OFFSET_CUR_ACCT → C_VALIDCOMBINATION_ID | AREVALADEPOFFSETCUR_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_REVAL_ADEP_OFFSET_PRIOR_ACCT → C_VALIDCOMBINATION_ID | AREVALADEPOFFSETPRIOR_AASSETAC |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_REVAL_COST_OFFSET_PRIOR_ACCT → C_VALIDCOMBINATION_ID | AREVALCOSTOFFSETPRIOR_AASSETAC |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_REVAL_COST_OFFSET_ACCT → C_VALIDCOMBINATION_ID | AREVALCOSTOFFSET_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md) | A_REVAL_DEPEXP_OFFSET_ACCT → C_VALIDCOMBINATION_ID | AREVALDEPEXPOFFSET_AASSETACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | A_ACCUMDEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | AACCUMDEPRECIATION_AASSETCHANG |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | A_ASSET_ACCT → C_VALIDCOMBINATION_ID | AASSETVC_AASSETCHANGE |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | A_DEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | ADEPRECIATION_AASSETCHANGE |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | A_DISPOSAL_LOSS_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALLOSS_AASSETCHANGE |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | A_DISPOSAL_REVENUE_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALREVENUE_AASSETCHANGE |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | C_VALIDCOMBINATION_ID → C_VALIDCOMBINATION_ID | CVALIDCOMBINATI_AASSETCHANGE |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_ACCUMDEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | AACCUMDEPRECIATION_AASSETGROUP |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_ASSET_ACCT → C_VALIDCOMBINATION_ID | AASSET_AASSETGROUPACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_DEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | ADEPRECIATIONVC_AASSETGROUPACC |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_DISPOSAL_GAIN_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALGAIN_AASSETGROUPACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_DISPOSAL_LOSS_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALLOSS_AASSETGROUPACCT |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_DISPOSAL_REVENUE_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALREVENUE_AASSETGROUPAC |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_REVAL_ADEP_OFFSET_CUR_ACCT → C_VALIDCOMBINATION_ID | AREVALADEPOFFSETCUR_AASSETGROU |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_REVAL_ADEP_OFFSET_PRIOR_ACCT → C_VALIDCOMBINATION_ID | AREVALADEPOFFSETPRIOR_AASSETGR |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_REVAL_COST_OFFSET_PRIOR_ACCT → C_VALIDCOMBINATION_ID | AREVALCOSTOFFSETPRIOR_AASSETGR |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_REVAL_COST_OFFSET_ACCT → C_VALIDCOMBINATION_ID | AREVALCOSTOFFSET_AASSETGROUPAC |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md) | A_REVAL_DEPEXP_OFFSET_ACCT → C_VALIDCOMBINATION_ID | AREVALDEPEXPOFFSET_AASSETGROUP |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_ACCUMDEPRECIATION_NEW_ACCT → C_VALIDCOMBINATION_ID | AACCUMDEPRECIATIONNEW_AASSETTR |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_ACCUMDEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | AACCUMDEPRECIATION_AASSETTRANS |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_ASSET_NEW_ACCT → C_VALIDCOMBINATION_ID | AASSETNEW_AASSETTRANSFER |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_ASSET_ACCT → C_VALIDCOMBINATION_ID | AASSETVC_AASSETTRANSFER |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_DEPRECIATION_NEW_ACCT → C_VALIDCOMBINATION_ID | ADEPRECIATIONNEW_AASSETTRANSFE |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_DEPRECIATION_ACCT → C_VALIDCOMBINATION_ID | ADEPRECIATION_AASSETTRANSFER |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_DISPOSAL_LOSS_NEW_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALLOSSNEW_AASSETTRANSFE |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_DISPOSAL_LOSS_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALLOSS_AASSETTRANSFER |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_DISPOSAL_REVENUE_NEW_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALREVENUENEW_AASSETTRAN |
| ← referenced by | [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md) | A_DISPOSAL_REVENUE_ACCT → C_VALIDCOMBINATION_ID | ADISPOSALREVENUE_AASSETTRANSFE |
| ← referenced by | [ADEMPIERE.A_DEPRECIATION_EXP](../../source/tables/adempiere.a_depreciation_exp.md) | A_ACCOUNT_NUMBER_ACCT → C_VALIDCOMBINATION_ID | AACCOUNTNUMBER_ADEPRECIATIONEX |
| ← referenced by | [ADEMPIERE.A_DEPRECIATION_EXP](../../source/tables/adempiere.a_depreciation_exp.md) | CR_ACCOUNT_ID → C_VALIDCOMBINATION_ID | CRACCOU_ADEPRECIATIONEXP |
| ← referenced by | [ADEMPIERE.A_DEPRECIATION_EXP](../../source/tables/adempiere.a_depreciation_exp.md) | DR_ACCOUNT_ID → C_VALIDCOMBINATION_ID | DRACCOU_ADEPRECIATIONEXP |
| ← referenced by | [ADEMPIERE.A_FUNDINGMODE_ACCT](../../source/tables/adempiere.a_fundingmode_acct.md) | A_FUNDINGMODE_ACCT → C_VALIDCOMBINATION_ID | AFUNDINGMODEVC_AFUNDINGMODEACC |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | CH_REVENUE_ACCT → C_VALIDCOMBINATION_ID | CHREVENUE_CACCTSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | C_RECEIVABLE_SERVICES_ACCT → C_VALIDCOMBINATION_ID | CRECEIVABLESERVICES_CACCTSCHEM |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_AVERAGECOSTVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PAVERAGECOSTVARIANCE_CACCTSCHE |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_BURDEN_ACCT → C_VALIDCOMBINATION_ID | PBURDEN_CACCTSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_COSTADJUSTMENT_ACCT → C_VALIDCOMBINATION_ID | PCOSTADJUSTMENT_CACCTSCHEMADEF |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_COSTOFPRODUCTION_ACCT → C_VALIDCOMBINATION_ID | PCOSTOFPRODUCTION_CACCTSCHEMAD |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_FLOORSTOCK_ACCT → C_VALIDCOMBINATION_ID | PFLOORSTOCK_CACCTSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_INVENTORYCLEARING_ACCT → C_VALIDCOMBINATION_ID | PINVENTORYCLEARING_CACCTSCHEMA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_LABOR_ACCT → C_VALIDCOMBINATION_ID | PLABOR_CACCTSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_LANDEDCOSTCLEARING_ACCT → C_VALIDCOMBINATION_ID | PLANDEDCOSTCLEARINGVC_CACCTSCH |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_METHODCHANGEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PMETHODCHANGEVARIANCE_CACCTSCH |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_MIXVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PMIXVARIANCE_CACCTSCHEMADEFAUL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_OUTSIDEPROCESSING_ACCT → C_VALIDCOMBINATION_ID | POUTSIDEPROCESSING_CACCTSCHEMA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_OVERHEAD_ACCT → C_VALIDCOMBINATION_ID | POVERHEAD_CACCTSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_RATEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PRATEVARIANCE_CACCTSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_SCRAP_ACCT → C_VALIDCOMBINATION_ID | PSCRAP_CACCTSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_USAGEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PUSAGEVARIANCE_CACCTSCHEMADEFA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_WIP_ACCT → C_VALIDCOMBINATION_ID | PWIP_CACCTSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_BASSET_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_BEXPENSE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_INTERESTEXP_ACCT → C_VALIDCOMBINATION_ID | VC_BINTERESTEXP_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_INTERESTREV_ACCT → C_VALIDCOMBINATION_ID | VC_BINTERESTREV_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_INTRANSIT_ACCT → C_VALIDCOMBINATION_ID | VC_BINTRANSIT_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_PAYMENTSELECT_ACCT → C_VALIDCOMBINATION_ID | VC_BPAYMENTSELECT_CSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_REVALUATIONGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_BREVALUATIONGAIN_CSCHEMADEF |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_REVALUATIONLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_BREVALUATIONLOSS_CSCHEMADEF |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_SETTLEMENTGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_BSETTLEMENTGAIN_CSCHEMADEFA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_SETTLEMENTLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_BSETTLEMENTLOSS_CSCHEMADEFA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_UNALLOCATEDCASH_ACCT → C_VALIDCOMBINATION_ID | VC_BUNALLOCATEDCASH_CSCHEMADEF |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | B_UNIDENTIFIED_ACCT → C_VALIDCOMBINATION_ID | VC_BUNIDENTIFIED_CSCHEMADEFAUL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | CB_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_CBASSET_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | CB_CASHTRANSFER_ACCT → C_VALIDCOMBINATION_ID | VC_CBCASHTRANSFER_CSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | CB_DIFFERENCES_ACCT → C_VALIDCOMBINATION_ID | VC_CBDIFFERENCES_CSCHEMADEFAUL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | CB_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_CBEXPENSE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | CB_RECEIPT_ACCT → C_VALIDCOMBINATION_ID | VC_CBRECEIPT_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | CH_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_CHEXPENSE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | C_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_CPREPAYMENT_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | C_RECEIVABLE_ACCT → C_VALIDCOMBINATION_ID | VC_CRECEIVABLE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | E_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_EEXPENSE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | E_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_EPREPAYMENT_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | NOTINVOICEDRECEIPTS_ACCT → C_VALIDCOMBINATION_ID | VC_NOTINVOICEDRECEIPTS_CSCHEMA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | NOTINVOICEDRECEIVABLES_ACCT → C_VALIDCOMBINATION_ID | VC_NOTINVOICEDREC_CSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | NOTINVOICEDREVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_NOTINVOICEDREVENUE_CSCHEMAD |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_PASSET_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | PAYDISCOUNT_EXP_ACCT → C_VALIDCOMBINATION_ID | VC_PAYDISCOUNTEXP_CSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | PAYDISCOUNT_REV_ACCT → C_VALIDCOMBINATION_ID | VC_PAYDISCOUNTREV_CSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_COGS_ACCT → C_VALIDCOMBINATION_ID | VC_PCOGS_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_PEXPENSE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_INVOICEPRICEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | VC_PINVOICEPV_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | PJ_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_PJASSET_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | PJ_WIP_ACCT → C_VALIDCOMBINATION_ID | VC_PJWIP_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_PURCHASEPRICEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | VC_PPURCHASEPV_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_REVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_PREVENUE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_TRADEDISCOUNTGRANT_ACCT → C_VALIDCOMBINATION_ID | VC_PTDISCOUNTGRANT_CSCHEMADEFA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | P_TRADEDISCOUNTREC_ACCT → C_VALIDCOMBINATION_ID | VC_PTDISCOUNTREC_CSCHEMADEFAUL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | REALIZEDGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_REALIZEDGAIN_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | REALIZEDLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_REALIZEDLOSS_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | T_CREDIT_ACCT → C_VALIDCOMBINATION_ID | VC_TCREDIT_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | T_DUE_ACCT → C_VALIDCOMBINATION_ID | VC_TDUE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | T_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_TEXPENSE_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | T_LIABILITY_ACCT → C_VALIDCOMBINATION_ID | VC_TLIABILITY_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | T_RECEIVABLES_ACCT → C_VALIDCOMBINATION_ID | VC_TREC_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | UNEARNEDREVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_UNEARNEDREVENUE_CSCHEMADEFA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | UNREALIZEDGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_UNREALIZEDGAIN_CSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | UNREALIZEDLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_UNREALIZEDLOSS_CSCHEMADEFAU |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | V_LIABILITY_SERVICES_ACCT → C_VALIDCOMBINATION_ID | VC_VLIABILITYSERVICES_CSCHEMAD |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | V_LIABILITY_ACCT → C_VALIDCOMBINATION_ID | VC_VLIABILITY_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | V_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_VPREPAYMENT_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | W_DIFFERENCES_ACCT → C_VALIDCOMBINATION_ID | VC_WDIFFERENCES_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | W_INVACTUALADJUST_ACCT → C_VALIDCOMBINATION_ID | VC_WINVACTUALADJUST_CSCHEMADEF |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | W_INVENTORY_ACCT → C_VALIDCOMBINATION_ID | VC_WINVENTORY_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | WITHHOLDING_ACCT → C_VALIDCOMBINATION_ID | VC_WITHHOLDING_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | W_REVALUATION_ACCT → C_VALIDCOMBINATION_ID | VC_WREVALUATION_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../../source/tables/adempiere.c_acctschema_default.md) | WRITEOFF_ACCT → C_VALIDCOMBINATION_ID | VC_WRITEOFF_CSCHEMADEFAULT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | COMMITMENTOFFSETSALES_ACCT → C_VALIDCOMBINATION_ID | COMMITMENTOFFSETSALES_CACCTSCH |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | COMMITMENTOFFSET_ACCT → C_VALIDCOMBINATION_ID | COMMITMENTOFFSET_CACCTSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | CURRENCYBALANCING_ACCT → C_VALIDCOMBINATION_ID | VC_CURRENCYBALANCING_CSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | INCOMESUMMARY_ACCT → C_VALIDCOMBINATION_ID | VC_INCOMESUMMARY_CSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | INTERCOMPANYDUEFROM_ACCT → C_VALIDCOMBINATION_ID | VC_INTERCOMPANYDUEFROM_CSCHEMA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | INTERCOMPANYDUETO_ACCT → C_VALIDCOMBINATION_ID | VC_INTERCOMPANYDUETO_CSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | PPVOFFSET_ACCT → C_VALIDCOMBINATION_ID | VC_PPVOFFSET_CSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | RETAINEDEARNING_ACCT → C_VALIDCOMBINATION_ID | VC_RETAINEDEARNING_CSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | SUSPENSEBALANCING_ACCT → C_VALIDCOMBINATION_ID | VC_SUSPENSEBALANCING_CSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_GL](../../source/tables/adempiere.c_acctschema_gl.md) | SUSPENSEERROR_ACCT → C_VALIDCOMBINATION_ID | VC_SUSPENSEERROR_CSCHEMAGL |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_BASSET_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_BEXPENSE_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_INTERESTEXP_ACCT → C_VALIDCOMBINATION_ID | VC_BINTERESTEXP_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_INTERESTREV_ACCT → C_VALIDCOMBINATION_ID | VC_BINTERESTREV_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_INTRANSIT_ACCT → C_VALIDCOMBINATION_ID | VC_BINTRANSIT_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_PAYMENTSELECT_ACCT → C_VALIDCOMBINATION_ID | VC_BPAYMENTSELECT_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_REVALUATIONGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_BREVALUATIONGAIN_CBANKACCOU |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_REVALUATIONLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_BREVALUATIONLOSS_CBANKACCOU |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_SETTLEMENTGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_BSETTLEMENTGAIN_CBANKACCOUN |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_SETTLEMENTLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_BSETTLEMENTLOSS_CBANKACCOUN |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_UNALLOCATEDCASH_ACCT → C_VALIDCOMBINATION_ID | VC_BUNALLOCATEDCASH_CBANKACCOU |
| ← referenced by | [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md) | B_UNIDENTIFIED_ACCT → C_VALIDCOMBINATION_ID | VC_BUNIDENTIFIED_CBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BP_CUSTOMER_ACCT](../../source/tables/adempiere.c_bp_customer_acct.md) | C_RECEIVABLE_SERVICES_ACCT → C_VALIDCOMBINATION_ID | CRECEIVABLESERVICES_CBPCUSTOME |
| ← referenced by | [ADEMPIERE.C_BP_CUSTOMER_ACCT](../../source/tables/adempiere.c_bp_customer_acct.md) | C_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_CPREPAYMENT_CBPCUSTOMER |
| ← referenced by | [ADEMPIERE.C_BP_CUSTOMER_ACCT](../../source/tables/adempiere.c_bp_customer_acct.md) | C_RECEIVABLE_ACCT → C_VALIDCOMBINATION_ID | VC_CRECEIVABLE_CBPCUSTOMER |
| ← referenced by | [ADEMPIERE.C_BP_EMPLOYEE_ACCT](../../source/tables/adempiere.c_bp_employee_acct.md) | E_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_EEXPENSE_CBPEMPLOYEE |
| ← referenced by | [ADEMPIERE.C_BP_EMPLOYEE_ACCT](../../source/tables/adempiere.c_bp_employee_acct.md) | E_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_EPREPAYMENT_CBPEMPLOYEE |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | C_RECEIVABLE_SERVICES_ACCT → C_VALIDCOMBINATION_ID | CRECEIVABLESERVICES_CBPGROUPAC |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | C_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_CPREPAYMENT_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | C_RECEIVABLE_ACCT → C_VALIDCOMBINATION_ID | VC_CRECEIVABLE_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | NOTINVOICEDRECEIPTS_ACCT → C_VALIDCOMBINATION_ID | VC_NOTINVOICEDRECEIPTS_CBPGROU |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | NOTINVOICEDRECEIVABLES_ACCT → C_VALIDCOMBINATION_ID | VC_NOTINVOICEDREC_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | NOTINVOICEDREVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_NOTINVOICEDREVENUE_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | PAYDISCOUNT_EXP_ACCT → C_VALIDCOMBINATION_ID | VC_PAYDISCOUNTEXP_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | PAYDISCOUNT_REV_ACCT → C_VALIDCOMBINATION_ID | VC_PAYDISCOUNTREV_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | UNEARNEDREVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_UNEARNEDREVENUE_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | V_LIABILITY_SERVICES_ACCT → C_VALIDCOMBINATION_ID | VC_VLIABILITYSERVICES_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | V_LIABILITY_ACCT → C_VALIDCOMBINATION_ID | VC_VLIABILITY_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | V_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_VPREPAYMENT_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md) | WRITEOFF_ACCT → C_VALIDCOMBINATION_ID | VC_WRITEOFF_CBPGROUP |
| ← referenced by | [ADEMPIERE.C_BP_VENDOR_ACCT](../../source/tables/adempiere.c_bp_vendor_acct.md) | V_LIABILITY_SERVICES_ACCT → C_VALIDCOMBINATION_ID | VC_VLIABILITYSERVICES_CBPVENDO |
| ← referenced by | [ADEMPIERE.C_BP_VENDOR_ACCT](../../source/tables/adempiere.c_bp_vendor_acct.md) | V_LIABILITY_ACCT → C_VALIDCOMBINATION_ID | VC_VLIABILITY_CBPVENDOR |
| ← referenced by | [ADEMPIERE.C_BP_VENDOR_ACCT](../../source/tables/adempiere.c_bp_vendor_acct.md) | V_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_VPREPAYMENT_CBPVENDOR |
| ← referenced by | [ADEMPIERE.C_CASHBOOK_ACCT](../../source/tables/adempiere.c_cashbook_acct.md) | CB_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_CBASSET_CCASHBOOK |
| ← referenced by | [ADEMPIERE.C_CASHBOOK_ACCT](../../source/tables/adempiere.c_cashbook_acct.md) | CB_CASHTRANSFER_ACCT → C_VALIDCOMBINATION_ID | VC_CBCASHTRANSFER_CCASHBOOK |
| ← referenced by | [ADEMPIERE.C_CASHBOOK_ACCT](../../source/tables/adempiere.c_cashbook_acct.md) | CB_DIFFERENCES_ACCT → C_VALIDCOMBINATION_ID | VC_CBDIFFERENCES_CCASHBOOK |
| ← referenced by | [ADEMPIERE.C_CASHBOOK_ACCT](../../source/tables/adempiere.c_cashbook_acct.md) | CB_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_CBEXPENSE_CCASHBOOK |
| ← referenced by | [ADEMPIERE.C_CASHBOOK_ACCT](../../source/tables/adempiere.c_cashbook_acct.md) | CB_RECEIPT_ACCT → C_VALIDCOMBINATION_ID | VC_CBRECEIPT_CCASHBOOK |
| ← referenced by | [ADEMPIERE.C_CHARGE_ACCT](../../source/tables/adempiere.c_charge_acct.md) | CH_REVENUE_ACCT → C_VALIDCOMBINATION_ID | CHREVENUE_CCHARGEACCT |
| ← referenced by | [ADEMPIERE.C_CHARGE_ACCT](../../source/tables/adempiere.c_charge_acct.md) | CH_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_CHEXPENSE_CCHARGE |
| ← referenced by | [ADEMPIERE.C_CURRENCY_ACCT](../../source/tables/adempiere.c_currency_acct.md) | REALIZEDGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_REALIZEDGAIN_CCURRENCY |
| ← referenced by | [ADEMPIERE.C_CURRENCY_ACCT](../../source/tables/adempiere.c_currency_acct.md) | REALIZEDLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_REALIZEDLOSS_CCURRENCY |
| ← referenced by | [ADEMPIERE.C_CURRENCY_ACCT](../../source/tables/adempiere.c_currency_acct.md) | UNREALIZEDGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_UNREALIZEDGAIN_CCURRENCY |
| ← referenced by | [ADEMPIERE.C_CURRENCY_ACCT](../../source/tables/adempiere.c_currency_acct.md) | UNREALIZEDLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_UNREALIZEDLOSS_CCURRENCY |
| ← referenced by | [ADEMPIERE.C_INTERORG_ACCT](../../source/tables/adempiere.c_interorg_acct.md) | INTERCOMPANYDUEFROM_ACCT → C_VALIDCOMBINATION_ID | VC_INTERCOMPANYDUEFROM_CINTERO |
| ← referenced by | [ADEMPIERE.C_INTERORG_ACCT](../../source/tables/adempiere.c_interorg_acct.md) | INTERCOMPANYDUETO_ACCT → C_VALIDCOMBINATION_ID | VC_INTERCOMPANYDUETO_CINTERORG |
| ← referenced by | [ADEMPIERE.C_PROJECT_ACCT](../../source/tables/adempiere.c_project_acct.md) | PJ_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_PJASSET_CPROJECT |
| ← referenced by | [ADEMPIERE.C_PROJECT_ACCT](../../source/tables/adempiere.c_project_acct.md) | PJ_WIP_ACCT → C_VALIDCOMBINATION_ID | VC_PJWIP_CPROJECT |
| ← referenced by | [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../source/tables/adempiere.c_revenuerecognition_plan.md) | P_REVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_PREVENUE_CREVENUERECOGNITIO |
| ← referenced by | [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../source/tables/adempiere.c_revenuerecognition_plan.md) | UNEARNEDREVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_UNEARNEDREVENUE_CREVENUEREC |
| ← referenced by | [ADEMPIERE.C_TAX_ACCT](../../source/tables/adempiere.c_tax_acct.md) | T_CREDIT_ACCT → C_VALIDCOMBINATION_ID | VC_TCREDIT_CTAX |
| ← referenced by | [ADEMPIERE.C_TAX_ACCT](../../source/tables/adempiere.c_tax_acct.md) | T_DUE_ACCT → C_VALIDCOMBINATION_ID | VC_TDUE_CTAX |
| ← referenced by | [ADEMPIERE.C_TAX_ACCT](../../source/tables/adempiere.c_tax_acct.md) | T_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_TEXPENSE_CTAX |
| ← referenced by | [ADEMPIERE.C_TAX_ACCT](../../source/tables/adempiere.c_tax_acct.md) | T_LIABILITY_ACCT → C_VALIDCOMBINATION_ID | VC_TLIABILITY_CTAX |
| ← referenced by | [ADEMPIERE.C_TAX_ACCT](../../source/tables/adempiere.c_tax_acct.md) | T_RECEIVABLES_ACCT → C_VALIDCOMBINATION_ID | VC_TREC_CTAX |
| ← referenced by | [ADEMPIERE.C_WITHHOLDING_ACCT](../../source/tables/adempiere.c_withholding_acct.md) | WITHHOLDING_ACCT → C_VALIDCOMBINATION_ID | VC_WITHHOLDING_CWITHHOLDING |
| ← referenced by | [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md) | ALIAS_VALIDCOMBINATION_ID → C_VALIDCOMBINATION_ID | ALIASVALIDCOMBINATION_GLJOURNA |
| ← referenced by | [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md) | C_VALIDCOMBINATION_ID → C_VALIDCOMBINATION_ID | CVC_GLJOURNALLINE |
| ← referenced by | [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md) | HR_ATTRIBUTE_ACCT → C_VALIDCOMBINATION_ID | HRATTRIBUTE_HRATTRIBUTE |
| ← referenced by | [ADEMPIERE.HR_CONCEPT_ACCT](../../source/tables/adempiere.hr_concept_acct.md) | HR_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | HREXPENSE_HRCONCEPTACCT |
| ← referenced by | [ADEMPIERE.HR_CONCEPT_ACCT](../../source/tables/adempiere.hr_concept_acct.md) | HR_REVENUE_ACCT → C_VALIDCOMBINATION_ID | HRREVENUE_HRCONCEPTACCT |
| ← referenced by | [ADEMPIERE.HR_CONCEPT_ACCT](../../source/tables/adempiere.hr_concept_acct.md) | USER2_ID → C_VALIDCOMBINATION_ID | USE_HRCONCEPTACCT |
| ← referenced by | [ADEMPIERE.HR_CONCEPT_CATEGORY](../../source/tables/adempiere.hr_concept_category.md) | HR_CONCEPT_ACCT → C_VALIDCOMBINATION_ID | HRCONCEPT_HRCONCEPTCATEGORY |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_AVERAGECOSTVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PAVERAGECOSTVARIANCE_MPRODUCTA |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_BURDEN_ACCT → C_VALIDCOMBINATION_ID | PBURDEN_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_COSTADJUSTMENT_ACCT → C_VALIDCOMBINATION_ID | PCOSTADJUSTMENT_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_COSTOFPRODUCTION_ACCT → C_VALIDCOMBINATION_ID | PCOSTOFPRODUCTION_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_FLOORSTOCK_ACCT → C_VALIDCOMBINATION_ID | PFLOORSTOCK_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_INVENTORYCLEARING_ACCT → C_VALIDCOMBINATION_ID | PINVENTORYCLEARING_MPRODUCTACC |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_LABOR_ACCT → C_VALIDCOMBINATION_ID | PLABOR_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_LANDEDCOSTCLEARING_ACCT → C_VALIDCOMBINATION_ID | PLANDEDCOSTCLEARINGVC_MPRODACC |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_METHODCHANGEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PMETHODCHANGEVARIANCE_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_MIXVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PMIXVARIANCE_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_OUTSIDEPROCESSING_ACCT → C_VALIDCOMBINATION_ID | POUTSIDEPROCESSING_MPRODUCTACC |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_OVERHEAD_ACCT → C_VALIDCOMBINATION_ID | POVERHEAD_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_RATEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PRATEVARIANCE_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_SCRAP_ACCT → C_VALIDCOMBINATION_ID | PSCRAP_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_USAGEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PUSAGEVARIANCE_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_WIP_ACCT → C_VALIDCOMBINATION_ID | PWIP_MPRODUCTACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_PASSET_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_COGS_ACCT → C_VALIDCOMBINATION_ID | VC_PCOGS_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_PEXPENSE_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_INVOICEPRICEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | VC_PINVOICEPV_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_PURCHASEPRICEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | VC_PPURCHASEPV_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_REVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_PREVENUE_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_TRADEDISCOUNTGRANT_ACCT → C_VALIDCOMBINATION_ID | VC_PTDISCOUNTGRANT_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_ACCT](../../source/tables/adempiere.m_product_acct.md) | P_TRADEDISCOUNTREC_ACCT → C_VALIDCOMBINATION_ID | VC_PTDISCOUNTREC_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_AVERAGECOSTVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PAVERAGECOSTVARIANCE_MPRODUCTC |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_BURDEN_ACCT → C_VALIDCOMBINATION_ID | PBURDEN_MPRODUCTCATEGORYACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_COSTADJUSTMENT_ACCT → C_VALIDCOMBINATION_ID | PCOSTADJUSTMENT_MPRODUCTCATEGO |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_COSTOFPRODUCTION_ACCT → C_VALIDCOMBINATION_ID | PCOSTOFPRODUCTION_MPRODUCTCATE |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_FLOORSTOCK_ACCT → C_VALIDCOMBINATION_ID | PFLOORSTOCK_MPRODUCTCATEGORYAC |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_INVENTORYCLEARING_ACCT → C_VALIDCOMBINATION_ID | PINVENTORYCLEARING_MPRODUCTCAT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_LABOR_ACCT → C_VALIDCOMBINATION_ID | PLABOR_MPRODUCTCATEGORYACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_LANDEDCOSTCLEARING_ACCT → C_VALIDCOMBINATION_ID | PLANDEDCOSTCLEARINGVC_MPRCATAC |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_METHODCHANGEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PMETHODCHANGEVARIANCE_MPRODCAT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_MIXVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PMIXVARIANCE_MPRODUCTCATEGORYA |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_OUTSIDEPROCESSING_ACCT → C_VALIDCOMBINATION_ID | POUTSIDEPROCESSING_MPRODUCTCAT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_OVERHEAD_ACCT → C_VALIDCOMBINATION_ID | POVERHEAD_MPRODUCTCATEGORYACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_RATEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PRATEVARIANCE_MPRODUCTCATEGORY |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_SCRAP_ACCT → C_VALIDCOMBINATION_ID | PSCRAP_MPRODUCTCATEGORYACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_USAGEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | PUSAGEVARIANCE_MPRODUCTCATEGOR |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_WIP_ACCT → C_VALIDCOMBINATION_ID | PWIP_MPRODUCTCATEGORYACCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_PASSET_MPRODUCTCATEGORY |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_COGS_ACCT → C_VALIDCOMBINATION_ID | VC_PCOGS_MPRODUCTCATEGORY |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_PEXPENSE_MPRODUCTCATEGORY |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_INVOICEPRICEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | VC_PINVOICEPV_MPRODUCTCATEGORY |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_PURCHASEPRICEVARIANCE_ACCT → C_VALIDCOMBINATION_ID | VC_PPURCHASEPV_MPRODUCTCATEGOR |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_REVENUE_ACCT → C_VALIDCOMBINATION_ID | VC_PREVENUE_MPRODUCTCATEGORY |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_TRADEDISCOUNTGRANT_ACCT → C_VALIDCOMBINATION_ID | VC_PTDISCOUNTGRANT_MPRODUCTCAT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../../source/tables/adempiere.m_product_category_acct.md) | P_TRADEDISCOUNTREC_ACCT → C_VALIDCOMBINATION_ID | VC_PTDISCOUNTREC_MPRODUCTCATEG |
| ← referenced by | [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/tables/adempiere.m_warehouse_acct.md) | W_DIFFERENCES_ACCT → C_VALIDCOMBINATION_ID | VC_WDIFFERENCES_MWAREHOUSE |
| ← referenced by | [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/tables/adempiere.m_warehouse_acct.md) | W_INVACTUALADJUST_ACCT → C_VALIDCOMBINATION_ID | VC_WINVACTUALADJUST_MWAREHOUSE |
| ← referenced by | [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/tables/adempiere.m_warehouse_acct.md) | W_INVENTORY_ACCT → C_VALIDCOMBINATION_ID | VC_WINVENTORY_MWAREHOUSE |
| ← referenced by | [ADEMPIERE.M_WAREHOUSE_ACCT](../../source/tables/adempiere.m_warehouse_acct.md) | W_REVALUATION_ACCT → C_VALIDCOMBINATION_ID | VC_WREVALUATION_MWAREHOUSE |
| ← referenced by | [ADEMPIERE.TEST](../../source/tables/adempiere.test.md) | ACCOUNT_ACCT → C_VALIDCOMBINATION_ID | VC_ACCOUNT_TEST |

```mermaid
erDiagram
  ADEMPIERE_C_VALIDCOMBINATION {
    NUMBER C_VALIDCOMBINATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 ALIAS
    VARCHAR2 COMBINATION
    VARCHAR2 DESCRIPTION
    CHAR ISFULLYQUALIFIED
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER USERELEMENT1_ID
    NUMBER USERELEMENT2_ID
    VARCHAR2 C_VALIDCOMBINATION_UU
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_C_ACTIVITY {
    NUMBER C_ACTIVITY_ID PK
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_C_SALESREGION {
    NUMBER C_SALESREGION_ID PK
    NUMBER SALESREP_ID FK
  }
  ADEMPIERE_C_SUBACCT {
    NUMBER C_SUBACCT_ID PK
    NUMBER C_ELEMENTVALUE_ID FK
  }
  ADEMPIERE_C_LOCATION {
    NUMBER C_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER C_CITY_ID FK
    NUMBER C_ADDRESSVALIDATION_ID FK
  }
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER S_EXPENSETYPE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    NUMBER M_PARTTYPE_ID FK
  }
  ADEMPIERE_C_CAMPAIGN {
    NUMBER C_CAMPAIGN_ID PK
    NUMBER C_CHANNEL_ID FK
  }
  ADEMPIERE_A_ASSET_ACCT {
    NUMBER A_ASSET_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_DEPRECIATION_ID FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_ASSET_ACCT_ID PK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER A_DEPRECIATION_METHOD_ID FK
    NUMBER A_DEPRECIATION_CONV_ID FK
    NUMBER A_ASSET_SPREAD_ID FK
    NUMBER A_DISPOSAL_GAIN_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_CUR_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
    NUMBER A_REVAL_DEPEXP_OFFSET_ACCT FK
    NUMBER A_DEPRECIATION_METHOD_F_ID FK
    NUMBER A_DEPRECIATION_F_ID FK
    NUMBER A_DEPRECIATION_CONV_F_ID FK
  }
  ADEMPIERE_A_ASSET_CHANGE {
    NUMBER A_ASSET_CHANGE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER A_ASSET_RETIREMENT_ID FK
    NUMBER A_ASSET_ADDITION_ID FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
  }
  ADEMPIERE_A_ASSET_GROUP_ACCT {
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_DEPRECIATION_ID FK
    NUMBER A_ASSET_GROUP_ACCT_ID PK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER A_REVAL_DEPEXP_OFFSET_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_COST_OFFSET_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_PRIOR_ACCT FK
    NUMBER A_REVAL_ADEP_OFFSET_CUR_ACCT FK
    NUMBER A_DISPOSAL_GAIN_ACCT FK
    NUMBER A_DEPRECIATION_METHOD_ID FK
    NUMBER A_DEPRECIATION_CONV_F_ID FK
    NUMBER A_DEPRECIATION_CONV_ID FK
    NUMBER A_DEPRECIATION_METHOD_F_ID FK
    NUMBER A_DEPRECIATION_F_ID FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
  }
  ADEMPIERE_A_ASSET_TRANSFER {
    NUMBER A_ASSET_TRANSFER_ID PK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_ACCUMDEPRECIATION_NEW_ACCT FK
    NUMBER A_DEPRECIATION_NEW_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_NEW_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_NEW_ACCT FK
    NUMBER A_ASSET_NEW_ACCT FK
  }
  ADEMPIERE_A_DEPRECIATION_EXP {
    NUMBER A_DEPRECIATION_EXP_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER DR_ACCOUNT_ID FK
    NUMBER CR_ACCOUNT_ID FK
    NUMBER A_ASSET_ADDITION_ID FK
    NUMBER A_ASSET_DISPOSED_ID FK
    NUMBER A_DEPRECIATION_ENTRY_ID FK
    NUMBER A_ACCOUNT_NUMBER_ACCT FK
    NUMBER C_ACCTSCHEMA_ID FK
  }
  ADEMPIERE_A_FUNDINGMODE_ACCT {
    NUMBER A_FUNDINGMODE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_FUNDINGMODE_ACCT FK
  }
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER W_INVENTORY_ACCT FK
    NUMBER W_INVACTUALADJUST_ACCT FK
    NUMBER W_DIFFERENCES_ACCT FK
    NUMBER W_REVALUATION_ACCT FK
    NUMBER P_REVENUE_ACCT FK
    NUMBER P_EXPENSE_ACCT FK
    NUMBER P_ASSET_ACCT FK
    NUMBER P_PURCHASEPRICEVARIANCE_ACCT FK
    NUMBER P_INVOICEPRICEVARIANCE_ACCT FK
    NUMBER P_TRADEDISCOUNTREC_ACCT FK
    NUMBER P_TRADEDISCOUNTGRANT_ACCT FK
    NUMBER P_COGS_ACCT FK
    NUMBER C_RECEIVABLE_ACCT FK
    NUMBER C_PREPAYMENT_ACCT FK
    NUMBER V_LIABILITY_ACCT FK
    NUMBER V_LIABILITY_SERVICES_ACCT FK
    NUMBER V_PREPAYMENT_ACCT FK
    NUMBER PAYDISCOUNT_EXP_ACCT FK
    NUMBER WRITEOFF_ACCT FK
    NUMBER PAYDISCOUNT_REV_ACCT FK
    NUMBER UNREALIZEDGAIN_ACCT FK
    NUMBER UNREALIZEDLOSS_ACCT FK
    NUMBER REALIZEDGAIN_ACCT FK
    NUMBER REALIZEDLOSS_ACCT FK
    NUMBER WITHHOLDING_ACCT FK
    NUMBER E_PREPAYMENT_ACCT FK
    NUMBER E_EXPENSE_ACCT FK
    NUMBER PJ_ASSET_ACCT FK
    NUMBER PJ_WIP_ACCT FK
    NUMBER T_EXPENSE_ACCT FK
    NUMBER T_LIABILITY_ACCT FK
    NUMBER T_RECEIVABLES_ACCT FK
    NUMBER T_DUE_ACCT FK
    NUMBER T_CREDIT_ACCT FK
    NUMBER B_INTRANSIT_ACCT FK
    NUMBER B_ASSET_ACCT FK
    NUMBER B_EXPENSE_ACCT FK
    NUMBER B_INTERESTREV_ACCT FK
    NUMBER B_INTERESTEXP_ACCT FK
    NUMBER B_UNIDENTIFIED_ACCT FK
    NUMBER B_UNALLOCATEDCASH_ACCT FK
    NUMBER B_PAYMENTSELECT_ACCT FK
    NUMBER B_SETTLEMENTGAIN_ACCT FK
    NUMBER B_SETTLEMENTLOSS_ACCT FK
    NUMBER B_REVALUATIONGAIN_ACCT FK
    NUMBER B_REVALUATIONLOSS_ACCT FK
    NUMBER CH_EXPENSE_ACCT FK
    NUMBER CH_REVENUE_ACCT FK
    NUMBER UNEARNEDREVENUE_ACCT FK
    NUMBER NOTINVOICEDRECEIVABLES_ACCT FK
    NUMBER NOTINVOICEDREVENUE_ACCT FK
    NUMBER NOTINVOICEDRECEIPTS_ACCT FK
    NUMBER CB_ASSET_ACCT FK
    NUMBER CB_CASHTRANSFER_ACCT FK
    NUMBER CB_DIFFERENCES_ACCT FK
    NUMBER CB_EXPENSE_ACCT FK
    NUMBER CB_RECEIPT_ACCT FK
    NUMBER C_RECEIVABLE_SERVICES_ACCT FK
    NUMBER P_INVENTORYCLEARING_ACCT FK
    NUMBER P_COSTADJUSTMENT_ACCT FK
    NUMBER P_WIP_ACCT FK
    NUMBER P_METHODCHANGEVARIANCE_ACCT FK
    NUMBER P_USAGEVARIANCE_ACCT FK
    NUMBER P_RATEVARIANCE_ACCT FK
    NUMBER P_MIXVARIANCE_ACCT FK
    NUMBER P_FLOORSTOCK_ACCT FK
    NUMBER P_COSTOFPRODUCTION_ACCT FK
    NUMBER P_LABOR_ACCT FK
    NUMBER P_BURDEN_ACCT FK
    NUMBER P_OUTSIDEPROCESSING_ACCT FK
    NUMBER P_OVERHEAD_ACCT FK
    NUMBER P_SCRAP_ACCT FK
    NUMBER P_AVERAGECOSTVARIANCE_ACCT FK
    NUMBER P_LANDEDCOSTCLEARING_ACCT FK
  }
  ADEMPIERE_C_ACCTSCHEMA_GL {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER SUSPENSEBALANCING_ACCT FK
    NUMBER SUSPENSEERROR_ACCT FK
    NUMBER CURRENCYBALANCING_ACCT FK
    NUMBER RETAINEDEARNING_ACCT FK
    NUMBER INCOMESUMMARY_ACCT FK
    NUMBER INTERCOMPANYDUETO_ACCT FK
    NUMBER INTERCOMPANYDUEFROM_ACCT FK
    NUMBER PPVOFFSET_ACCT FK
    NUMBER COMMITMENTOFFSET_ACCT FK
    NUMBER COMMITMENTOFFSETSALES_ACCT FK
  }
  ADEMPIERE_C_BANKACCOUNT_ACCT {
    NUMBER C_BANKACCOUNT_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER B_INTRANSIT_ACCT FK
    NUMBER B_ASSET_ACCT FK
    NUMBER B_EXPENSE_ACCT FK
    NUMBER B_INTERESTREV_ACCT FK
    NUMBER B_INTERESTEXP_ACCT FK
    NUMBER B_UNIDENTIFIED_ACCT FK
    NUMBER B_UNALLOCATEDCASH_ACCT FK
    NUMBER B_PAYMENTSELECT_ACCT FK
    NUMBER B_SETTLEMENTGAIN_ACCT FK
    NUMBER B_SETTLEMENTLOSS_ACCT FK
    NUMBER B_REVALUATIONGAIN_ACCT FK
    NUMBER B_REVALUATIONLOSS_ACCT FK
  }
  ADEMPIERE_C_BP_CUSTOMER_ACCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER C_RECEIVABLE_ACCT FK
    NUMBER C_PREPAYMENT_ACCT FK
    NUMBER C_RECEIVABLE_SERVICES_ACCT FK
  }
  ADEMPIERE_C_BP_EMPLOYEE_ACCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER E_EXPENSE_ACCT FK
    NUMBER E_PREPAYMENT_ACCT FK
  }
  ADEMPIERE_C_BP_GROUP_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER C_BP_GROUP_ID PK,FK
    NUMBER C_RECEIVABLE_ACCT FK
    NUMBER C_PREPAYMENT_ACCT FK
    NUMBER V_LIABILITY_ACCT FK
    NUMBER V_LIABILITY_SERVICES_ACCT FK
    NUMBER V_PREPAYMENT_ACCT FK
    NUMBER PAYDISCOUNT_EXP_ACCT FK
    NUMBER PAYDISCOUNT_REV_ACCT FK
    NUMBER WRITEOFF_ACCT FK
    NUMBER NOTINVOICEDRECEIPTS_ACCT FK
    NUMBER UNEARNEDREVENUE_ACCT FK
    NUMBER NOTINVOICEDREVENUE_ACCT FK
    NUMBER NOTINVOICEDRECEIVABLES_ACCT FK
    NUMBER C_RECEIVABLE_SERVICES_ACCT FK
  }
  ADEMPIERE_C_BP_VENDOR_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER V_LIABILITY_ACCT FK
    NUMBER V_LIABILITY_SERVICES_ACCT FK
    NUMBER V_PREPAYMENT_ACCT FK
  }
  ADEMPIERE_C_CASHBOOK_ACCT {
    NUMBER C_CASHBOOK_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER CB_ASSET_ACCT FK
    NUMBER CB_CASHTRANSFER_ACCT FK
    NUMBER CB_DIFFERENCES_ACCT FK
    NUMBER CB_EXPENSE_ACCT FK
    NUMBER CB_RECEIPT_ACCT FK
  }
  ADEMPIERE_C_CHARGE_ACCT {
    NUMBER C_CHARGE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER CH_EXPENSE_ACCT FK
    NUMBER CH_REVENUE_ACCT FK
  }
  ADEMPIERE_C_CURRENCY_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER C_CURRENCY_ID PK,FK
    NUMBER UNREALIZEDGAIN_ACCT FK
    NUMBER UNREALIZEDLOSS_ACCT FK
    NUMBER REALIZEDGAIN_ACCT FK
    NUMBER REALIZEDLOSS_ACCT FK
  }
  ADEMPIERE_C_INTERORG_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER AD_ORGTO_ID PK,FK
    NUMBER INTERCOMPANYDUETO_ACCT FK
    NUMBER INTERCOMPANYDUEFROM_ACCT FK
  }
  ADEMPIERE_C_PROJECT_ACCT {
    NUMBER C_PROJECT_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER PJ_ASSET_ACCT FK
    NUMBER PJ_WIP_ACCT FK
  }
  ADEMPIERE_C_REVENUERECOGNITION_PLAN {
    NUMBER C_REVENUERECOGNITION_PLAN_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER UNEARNEDREVENUE_ACCT FK
    NUMBER P_REVENUE_ACCT FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_TAX_ACCT {
    NUMBER C_TAX_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER T_DUE_ACCT FK
    NUMBER T_LIABILITY_ACCT FK
    NUMBER T_CREDIT_ACCT FK
    NUMBER T_RECEIVABLES_ACCT FK
    NUMBER T_EXPENSE_ACCT FK
  }
  ADEMPIERE_C_WITHHOLDING_ACCT {
    NUMBER C_WITHHOLDING_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER WITHHOLDING_ACCT FK
  }
  ADEMPIERE_GL_JOURNALLINE {
    NUMBER GL_JOURNALLINE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER GL_JOURNAL_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER ALIAS_VALIDCOMBINATION_ID FK
  }
  ADEMPIERE_HR_ATTRIBUTE {
    NUMBER AD_RULE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_ATTRIBUTE_ACCT FK
    NUMBER HR_ATTRIBUTE_ID PK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_CONCEPT_ACCT {
    NUMBER C_BP_GROUP_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER HR_CONCEPT_ACCT_ID PK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_REVENUE_ACCT FK
    NUMBER HR_EXPENSE_ACCT FK
    NUMBER C_ACCTSCHEMA_ID FK
  }
  ADEMPIERE_HR_CONCEPT_CATEGORY {
    NUMBER HR_CONCEPT_ACCT FK
    NUMBER HR_CONCEPT_CATEGORY_ID PK
  }
  ADEMPIERE_M_PRODUCT_ACCT {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER P_REVENUE_ACCT FK
    NUMBER P_EXPENSE_ACCT FK
    NUMBER P_ASSET_ACCT FK
    NUMBER P_PURCHASEPRICEVARIANCE_ACCT FK
    NUMBER P_INVOICEPRICEVARIANCE_ACCT FK
    NUMBER P_COGS_ACCT FK
    NUMBER P_TRADEDISCOUNTREC_ACCT FK
    NUMBER P_TRADEDISCOUNTGRANT_ACCT FK
    NUMBER P_INVENTORYCLEARING_ACCT FK
    NUMBER P_COSTADJUSTMENT_ACCT FK
    NUMBER P_WIP_ACCT FK
    NUMBER P_METHODCHANGEVARIANCE_ACCT FK
    NUMBER P_USAGEVARIANCE_ACCT FK
    NUMBER P_RATEVARIANCE_ACCT FK
    NUMBER P_MIXVARIANCE_ACCT FK
    NUMBER P_FLOORSTOCK_ACCT FK
    NUMBER P_COSTOFPRODUCTION_ACCT FK
    NUMBER P_LABOR_ACCT FK
    NUMBER P_BURDEN_ACCT FK
    NUMBER P_OUTSIDEPROCESSING_ACCT FK
    NUMBER P_OVERHEAD_ACCT FK
    NUMBER P_SCRAP_ACCT FK
    NUMBER P_AVERAGECOSTVARIANCE_ACCT FK
    NUMBER P_LANDEDCOSTCLEARING_ACCT FK
  }
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT {
    NUMBER M_PRODUCT_CATEGORY_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER P_REVENUE_ACCT FK
    NUMBER P_EXPENSE_ACCT FK
    NUMBER P_ASSET_ACCT FK
    NUMBER P_COGS_ACCT FK
    NUMBER P_PURCHASEPRICEVARIANCE_ACCT FK
    NUMBER P_INVOICEPRICEVARIANCE_ACCT FK
    NUMBER P_TRADEDISCOUNTREC_ACCT FK
    NUMBER P_TRADEDISCOUNTGRANT_ACCT FK
    NUMBER P_INVENTORYCLEARING_ACCT FK
    NUMBER P_COSTADJUSTMENT_ACCT FK
    NUMBER P_FLOORSTOCK_ACCT FK
    NUMBER P_WIP_ACCT FK
    NUMBER P_METHODCHANGEVARIANCE_ACCT FK
    NUMBER P_USAGEVARIANCE_ACCT FK
    NUMBER P_RATEVARIANCE_ACCT FK
    NUMBER P_MIXVARIANCE_ACCT FK
    NUMBER P_COSTOFPRODUCTION_ACCT FK
    NUMBER P_LABOR_ACCT FK
    NUMBER P_BURDEN_ACCT FK
    NUMBER P_OUTSIDEPROCESSING_ACCT FK
    NUMBER P_OVERHEAD_ACCT FK
    NUMBER P_SCRAP_ACCT FK
    NUMBER P_AVERAGECOSTVARIANCE_ACCT FK
    NUMBER P_LANDEDCOSTCLEARING_ACCT FK
  }
  ADEMPIERE_M_WAREHOUSE_ACCT {
    NUMBER M_WAREHOUSE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER W_INVENTORY_ACCT FK
    NUMBER W_INVACTUALADJUST_ACCT FK
    NUMBER W_DIFFERENCES_ACCT FK
    NUMBER W_REVALUATION_ACCT FK
  }
  ADEMPIERE_TEST {
    NUMBER TEST_ID PK
    NUMBER ACCOUNT_ACCT FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_ACTIVITY : "C_ACTIVITY_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_SALESREGION : "C_SALESREGION_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_SUBACCT : "C_SUBACCT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_AD_ORG : "AD_ORGONLY_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_ORG : "AD_ORGBP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_ACTIVITY : "C_ACTIVITY_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_SUBACCT }o--|| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUE_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_ACCUMDEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_ASSET_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_DEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_GAIN_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_LOSS_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_REVENUE_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_ADEP_OFFSET_CUR_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_ADEP_OFFSET_PRIOR_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_COST_OFFSET_PRIOR_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_COST_OFFSET_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_DEPEXP_OFFSET_ACCT"
  ADEMPIERE_A_ASSET_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_ACCUMDEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_ASSET_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_LOSS_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_REVENUE_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_VALIDCOMBINATION_ID"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_ACCUMDEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_ASSET_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_DEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_GAIN_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_LOSS_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_REVENUE_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_ADEP_OFFSET_CUR_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_ADEP_OFFSET_PRIOR_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_COST_OFFSET_PRIOR_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_COST_OFFSET_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_REVAL_DEPEXP_OFFSET_ACCT"
  ADEMPIERE_A_ASSET_GROUP_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_A_ASSET_TRANSFER }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_ACCUMDEPRECIATION_NEW_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_ACCUMDEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_ASSET_NEW_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_ASSET_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_DEPRECIATION_NEW_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_LOSS_NEW_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_LOSS_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_REVENUE_NEW_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_REVENUE_ACCT"
  ADEMPIERE_A_ASSET_TRANSFER }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_A_DEPRECIATION_EXP }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_ACCOUNT_NUMBER_ACCT"
  ADEMPIERE_A_DEPRECIATION_EXP }o--o| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_A_DEPRECIATION_EXP }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CR_ACCOUNT_ID"
  ADEMPIERE_A_DEPRECIATION_EXP }o--o| ADEMPIERE_C_VALIDCOMBINATION : "DR_ACCOUNT_ID"
  ADEMPIERE_A_FUNDINGMODE_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_FUNDINGMODE_ACCT"
  ADEMPIERE_A_FUNDINGMODE_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CH_REVENUE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_SERVICES_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_AVERAGECOSTVARIANCE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_BURDEN_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTADJUSTMENT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTOFPRODUCTION_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_FLOORSTOCK_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_INVENTORYCLEARING_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LABOR_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LANDEDCOSTCLEARING_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_METHODCHANGEVARIANCE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_MIXVARIANCE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OUTSIDEPROCESSING_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OVERHEAD_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_RATEVARIANCE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_SCRAP_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_USAGEVARIANCE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_WIP_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_ASSET_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_EXPENSE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_INTERESTEXP_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_INTERESTREV_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_INTRANSIT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_PAYMENTSELECT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_REVALUATIONGAIN_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_REVALUATIONLOSS_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_SETTLEMENTGAIN_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_SETTLEMENTLOSS_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_UNALLOCATEDCASH_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_UNIDENTIFIED_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_ASSET_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_CASHTRANSFER_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_DIFFERENCES_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_EXPENSE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_RECEIPT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "CH_EXPENSE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "C_PREPAYMENT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "E_EXPENSE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "E_PREPAYMENT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "NOTINVOICEDRECEIPTS_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "NOTINVOICEDRECEIVABLES_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "NOTINVOICEDREVENUE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_ASSET_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PAYDISCOUNT_EXP_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PAYDISCOUNT_REV_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_COGS_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_EXPENSE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_INVOICEPRICEVARIANCE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PJ_ASSET_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PJ_WIP_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_PURCHASEPRICEVARIANCE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_REVENUE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTGRANT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTREC_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "REALIZEDGAIN_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "REALIZEDLOSS_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_CREDIT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_DUE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_EXPENSE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "T_LIABILITY_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "T_RECEIVABLES_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "UNEARNEDREVENUE_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "UNREALIZEDGAIN_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "UNREALIZEDLOSS_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_SERVICES_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "V_PREPAYMENT_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "W_DIFFERENCES_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_INVACTUALADJUST_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_INVENTORY_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "WITHHOLDING_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_REVALUATION_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_DEFAULT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "WRITEOFF_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--|| ADEMPIERE_C_VALIDCOMBINATION : "COMMITMENTOFFSETSALES_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--|| ADEMPIERE_C_VALIDCOMBINATION : "COMMITMENTOFFSET_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CURRENCYBALANCING_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--o| ADEMPIERE_C_VALIDCOMBINATION : "INCOMESUMMARY_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUEFROM_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUETO_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PPVOFFSET_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--o| ADEMPIERE_C_VALIDCOMBINATION : "RETAINEDEARNING_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--o| ADEMPIERE_C_VALIDCOMBINATION : "SUSPENSEBALANCING_ACCT"
  ADEMPIERE_C_ACCTSCHEMA_GL }o--o| ADEMPIERE_C_VALIDCOMBINATION : "SUSPENSEERROR_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_ASSET_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_EXPENSE_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_INTERESTEXP_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_INTERESTREV_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_INTRANSIT_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_PAYMENTSELECT_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_REVALUATIONGAIN_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_REVALUATIONLOSS_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_SETTLEMENTGAIN_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_SETTLEMENTLOSS_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "B_UNALLOCATEDCASH_ACCT"
  ADEMPIERE_C_BANKACCOUNT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "B_UNIDENTIFIED_ACCT"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_SERVICES_ACCT"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_ACCT"
  ADEMPIERE_C_BP_EMPLOYEE_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_BP_EMPLOYEE_ACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_EMPLOYEE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "E_EXPENSE_ACCT"
  ADEMPIERE_C_BP_EMPLOYEE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "E_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_BP_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_SERVICES_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "C_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "NOTINVOICEDRECEIPTS_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "NOTINVOICEDRECEIVABLES_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "NOTINVOICEDREVENUE_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PAYDISCOUNT_EXP_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PAYDISCOUNT_REV_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "UNEARNEDREVENUE_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_SERVICES_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "V_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_GROUP_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "WRITEOFF_ACCT"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_SERVICES_ACCT"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_ACCT"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_PREPAYMENT_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_ASSET_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_CASHTRANSFER_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_DIFFERENCES_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_EXPENSE_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_RECEIPT_ACCT"
  ADEMPIERE_C_CHARGE_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_CHARGE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CH_REVENUE_ACCT"
  ADEMPIERE_C_CHARGE_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "CH_EXPENSE_ACCT"
  ADEMPIERE_C_CURRENCY_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "REALIZEDGAIN_ACCT"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "REALIZEDLOSS_ACCT"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "UNREALIZEDGAIN_ACCT"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "UNREALIZEDLOSS_ACCT"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORGTO_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUEFROM_ACCT"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUETO_ACCT"
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PJ_ASSET_ACCT"
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PJ_WIP_ACCT"
  ADEMPIERE_C_REVENUERECOGNITION_PLAN }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_REVENUERECOGNITION_PLAN }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_REVENUE_ACCT"
  ADEMPIERE_C_REVENUERECOGNITION_PLAN }o--|| ADEMPIERE_C_VALIDCOMBINATION : "UNEARNEDREVENUE_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_CREDIT_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_DUE_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_EXPENSE_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "T_LIABILITY_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "T_RECEIVABLES_ACCT"
  ADEMPIERE_C_WITHHOLDING_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_WITHHOLDING_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "WITHHOLDING_ACCT"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "ALIAS_VALIDCOMBINATION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_ACTIVITY : "C_ACTIVITY_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_SALESREGION : "C_SALESREGION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_SUBACCT : "C_SUBACCT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_VALIDCOMBINATION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "HR_ATTRIBUTE_ACCT"
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "HR_EXPENSE_ACCT"
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "HR_REVENUE_ACCT"
  ADEMPIERE_HR_CONCEPT_ACCT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_HR_CONCEPT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "USER2_ID"
  ADEMPIERE_HR_CONCEPT_CATEGORY }o--o| ADEMPIERE_C_VALIDCOMBINATION : "HR_CONCEPT_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_AVERAGECOSTVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_BURDEN_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTADJUSTMENT_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTOFPRODUCTION_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_FLOORSTOCK_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_INVENTORYCLEARING_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LABOR_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LANDEDCOSTCLEARING_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_METHODCHANGEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_MIXVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OUTSIDEPROCESSING_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OVERHEAD_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_RATEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_SCRAP_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_USAGEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_WIP_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_ASSET_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_COGS_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_EXPENSE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_INVOICEPRICEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_PURCHASEPRICEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_REVENUE_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTGRANT_ACCT"
  ADEMPIERE_M_PRODUCT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTREC_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_AVERAGECOSTVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_BURDEN_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTADJUSTMENT_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_COSTOFPRODUCTION_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_FLOORSTOCK_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_INVENTORYCLEARING_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LABOR_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_LANDEDCOSTCLEARING_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_METHODCHANGEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_MIXVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OUTSIDEPROCESSING_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_OVERHEAD_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_RATEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_SCRAP_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_USAGEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "P_WIP_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_ASSET_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_COGS_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_EXPENSE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_INVOICEPRICEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_PURCHASEPRICEVARIANCE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_REVENUE_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTGRANT_ACCT"
  ADEMPIERE_M_PRODUCT_CATEGORY_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "P_TRADEDISCOUNTREC_ACCT"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "W_DIFFERENCES_ACCT"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_INVACTUALADJUST_ACCT"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_INVENTORY_ACCT"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_REVALUATION_ACCT"
  ADEMPIERE_TEST }o--o| ADEMPIERE_C_VALIDCOMBINATION : "ACCOUNT_ACCT"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_VALIDCOMBINATION` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 157 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_VALIDCOMBINATION](../../target/silver/tables/adempiere__c_validcombination.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_VALIDCOMBINATION_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_VALIDCOMBINATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_VALIDCOMBINATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_VALIDCOMBINATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_VALIDCOMBINATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_VALIDCOMBINATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_VALIDCOMBINATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_VALIDCOMBINATION.UPDATEDBY` |  |  |
| `ALIAS` | `ADEMPIERE__C_VALIDCOMBINATION.ALIAS` |  |  |
| `COMBINATION` | `ADEMPIERE__C_VALIDCOMBINATION.COMBINATION` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_VALIDCOMBINATION.DESCRIPTION` |  |  |
| `ISFULLYQUALIFIED` | `ADEMPIERE__C_VALIDCOMBINATION.ISFULLYQUALIFIED` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_ACCTSCHEMA_ID` |  |  |
| `ACCOUNT_ID` | `ADEMPIERE__C_VALIDCOMBINATION.ACCOUNT_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_VALIDCOMBINATION.M_PRODUCT_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_BPARTNER_ID` |  |  |
| `AD_ORGTRX_ID` | `ADEMPIERE__C_VALIDCOMBINATION.AD_ORGTRX_ID` |  |  |
| `C_LOCFROM_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_LOCFROM_ID` |  |  |
| `C_LOCTO_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_LOCTO_ID` |  |  |
| `C_SALESREGION_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_SALESREGION_ID` |  |  |
| `C_PROJECT_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_PROJECT_ID` |  |  |
| `C_CAMPAIGN_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_CAMPAIGN_ID` |  |  |
| `C_ACTIVITY_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_ACTIVITY_ID` |  |  |
| `USER1_ID` | `ADEMPIERE__C_VALIDCOMBINATION.USER1_ID` |  |  |
| `USER2_ID` | `ADEMPIERE__C_VALIDCOMBINATION.USER2_ID` |  |  |
| `C_SUBACCT_ID` | `ADEMPIERE__C_VALIDCOMBINATION.C_SUBACCT_ID` |  |  |
| `USERELEMENT1_ID` | `ADEMPIERE__C_VALIDCOMBINATION.USERELEMENT1_ID` |  |  |
| `USERELEMENT2_ID` | `ADEMPIERE__C_VALIDCOMBINATION.USERELEMENT2_ID` |  |  |
| `C_VALIDCOMBINATION_UU` | `ADEMPIERE__C_VALIDCOMBINATION.C_VALIDCOMBINATION_UU` |  |  |

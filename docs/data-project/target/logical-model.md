---
title: "Target logical data model"
order: 39
ekos_generated: true
doc_id: DM-TGT-LOG
purpose: "Silver and gold entities, attributes and relationships, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.b0b751
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Target logical data model

Silver and gold entities with their attributes and relationships, independent of the engine: a logical type instead of the engine's. Engine types and materialization are on the [physical model](../target/physical-model.md).

## Logical types

| Logical type | Rule |
|---|---|
| identifier | a key column (primary key, `relationships` test) or a numeric column named `…_id` |
| flag | a boolean column |
| code | a column with an `accepted_values` test or a source enum |
| timestamp / date | an engine type with a time, or a date type |
| amount / quantity | a numeric column named for an amount (`amount`, `price`, `cost`, `total`, `balance`) or a quantity (`qty`, `quantity`, `count`) |
| number | any other numeric column |
| text | a character column |

## Cardinality

`||` the parent is required (the key column has a `not_null` test), `|o` it may be missing; `o{` any number of children, `o|` at most one (the key is the child's whole primary key).

## Silver

```mermaid
erDiagram
  ADEMPIERE__AD_CLIENT {
    identifier AD_CLIENT_ID PK
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    text SMTPHOST
    text REQUESTEMAIL
    text REQUESTUSER
    text REQUESTUSERPW
    text REQUESTFOLDER
    identifier AD_LANGUAGE FK
    flag ISMULTILINGUALDOCUMENT
    flag ISSMTPAUTHORIZATION
    flag ISUSEBETAFUNCTIONS
    text LDAPQUERY
    text MODELVALIDATIONCLASSES
    code AUTOARCHIVE
    code MMPOLICY
    text EMAILTEST
    text ISSERVEREMAIL
    text DOCUMENTDIR
    flag ISPOSTIMMEDIATE
    text ISCOSTIMMEDIATE
    text STOREATTACHMENTSONFILESYSTEM
    text WINDOWSATTACHMENTPATH
    text UNIXATTACHMENTPATH
    text STOREARCHIVEONFILESYSTEM
    text WINDOWSARCHIVEPATH
    text UNIXARCHIVEPATH
    flag ISUSEASP
    identifier AD_REPLICATIONSTRATEGY_ID FK
    text AD_CLIENT_UU
    identifier AD_PASSWORDRULE_ID FK
    flag ISSECURESMTP
    number SMTPPORT
    text LOGINPREFIX
    code AUTHENTICATIONTYPE
  }
  ADEMPIERE__AD_COLUMN {
    identifier AD_COLUMN_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    timestamp UPDATED
    number CREATEDBY
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    text HELP
    number VERSION
    identifier ENTITYTYPE FK
    text COLUMNNAME
    identifier AD_TABLE_ID FK
    identifier AD_REFERENCE_ID FK
    identifier AD_REFERENCE_VALUE_ID FK
    identifier AD_VAL_RULE_ID FK
    number FIELDLENGTH "Only for VARCHAR and CHAR"
    text DEFAULTVALUE
    flag ISKEY
    flag ISPARENT
    flag ISMANDATORY
    flag ISUPDATEABLE
    text READONLYLOGIC
    flag ISIDENTIFIER
    number SEQNO
    flag ISTRANSLATED
    flag ISENCRYPTED
    text CALLOUT
    text VFORMAT
    text VALUEMIN
    text VALUEMAX
    flag ISSELECTIONCOLUMN
    identifier AD_ELEMENT_ID FK
    identifier AD_PROCESS_ID FK "Process to start when pressing Button"
    flag ISSYNCDATABASE
    flag ISALWAYSUPDATEABLE
    text MANDATORYLOGIC
    text INFOFACTORYCLASS
    flag ISAUTOCOMPLETE
    flag ISALLOWLOGGING
    text FORMATPATTERN
    text AD_COLUMN_UU
    flag ISALLOWCOPY
    number SEQNOSELECTION
    flag ISSECURE
    identifier AD_CHART_ID FK
    text FKCONSTRAINTNAME
    code FKCONSTRAINTTYPE
    code ISTOOLBARBUTTON
    identifier PA_DASHBOARDCONTENT_ID FK
    text PLACEHOLDER
    flag ISHTML
    text COLUMNSQL
    identifier AD_VAL_RULE_LOOKUP_ID FK
    identifier AD_INFOWINDOW_ID FK
    text ALWAYSUPDATABLELOGIC
    identifier FKCONSTRAINTMSG_ID FK
    code PARTITIONINGMETHOD
    flag ISPARTITIONKEY
    number SEQNOPARTITION
    text RANGEPARTITIONINTERVAL
  }
  ADEMPIERE__AD_ENTITYTYPE {
    identifier ENTITYTYPE PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    identifier AD_ENTITYTYPE_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    text HELP
    text VERSION
    text MODELPACKAGE
    text CLASSPATH
    flag PROCESSING
    text AD_ENTITYTYPE_UU
  }
  ADEMPIERE__AD_LANGUAGE {
    identifier AD_LANGUAGE PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text LANGUAGEISO
    text COUNTRYCODE
    flag ISBASELANGUAGE
    flag ISSYSTEMLANGUAGE
    flag PROCESSING
    identifier AD_LANGUAGE_ID
    flag ISDECIMALPOINT
    text DATEPATTERN
    text TIMEPATTERN
    text AD_LANGUAGE_UU
    flag ISLOGINLOCALE
    identifier AD_PRINTPAPER_ID FK
    text PRINTNAME
  }
  ADEMPIERE__AD_ORG {
    identifier AD_ORG_ID PK
    identifier AD_CLIENT_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    flag ISSUMMARY
    identifier AD_REPLICATIONSTRATEGY_ID FK
    text AD_ORG_UU
  }
  ADEMPIERE__AD_PRINTFORMAT {
    identifier AD_PRINTFORMAT_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    flag ISTABLEBASED
    flag ISFORM
    identifier AD_TABLE_ID FK "AD_Table_ID Definition"
    identifier AD_PRINTPAPER_ID FK
    identifier AD_PRINTCOLOR_ID FK
    identifier AD_PRINTFONT_ID FK
    flag ISSTANDARDHEADERFOOTER
    number HEADERMARGIN
    number FOOTERMARGIN
    text CREATECOPY
    identifier AD_REPORTVIEW_ID FK
    identifier AD_PRINTTABLEFORMAT_ID FK
    text PRINTERNAME
    flag ISDEFAULT
    identifier JASPERPROCESS_ID FK
    text CLASSNAME
    text ARGS
    text AD_PRINTFORMAT_UU
    identifier AD_WINDOW_ID FK
    flag ISBREAKPAGEPERRECORD
    identifier AD_PRINTHEADERFOOTER_ID FK
    text FILENAMEPATTERN
  }
  ADEMPIERE__AD_PROCESS {
    identifier AD_PROCESS_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    text HELP
    code ACCESSLEVEL
    identifier ENTITYTYPE FK
    text PROCEDURENAME
    flag ISREPORT
    flag ISDIRECTPRINT
    identifier AD_REPORTVIEW_ID FK
    text CLASSNAME
    quantity STATISTIC_COUNT
    number STATISTIC_SECONDS
    identifier AD_PRINTFORMAT_ID FK
    text WORKFLOWVALUE
    identifier AD_WORKFLOW_ID FK
    flag ISBETAFUNCTIONALITY
    text ISSERVERPROCESS
    code SHOWHELP
    text JASPERREPORT
    identifier AD_FORM_ID FK
    text COPYFROMPROCESS
    text AD_PROCESS_UU
    identifier AD_CTXHELP_ID FK
    code EXECUTIONTYPE
    code ALLOWMULTIPLEEXECUTION
    text FILENAMEPATTERN
  }
  ADEMPIERE__AD_REFERENCE {
    identifier AD_REFERENCE_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    text HELP
    code VALIDATIONTYPE "I = Independent"
    text VFORMAT
    identifier ENTITYTYPE FK
    flag ISORDERBYVALUE
    text AD_REFERENCE_UU
    identifier AD_ELEMENT_ID FK
    code SHOWINACTIVE
  }
  ADEMPIERE__AD_ROLE {
    identifier AD_ROLE_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    text NAME
    number UPDATEDBY
    text DESCRIPTION
    code USERLEVEL
    identifier C_CURRENCY_ID FK
    number AMTAPPROVAL
    identifier AD_TREE_MENU_ID FK
    flag ISMANUAL
    flag ISSHOWACCT
    flag ISPERSONALLOCK
    flag ISPERSONALACCESS
    flag ISCANEXPORT
    flag ISCANREPORT
    identifier SUPERVISOR_ID FK
    flag ISCANAPPROVEOWNDOC
    flag ISACCESSALLORGS
    flag ISCHANGELOG
    code PREFERENCETYPE
    flag OVERWRITEPRICELIMIT
    flag ISUSEUSERORGACCESS
    identifier AD_TREE_ORG_ID FK
    number CONFIRMQUERYRECORDS
    number MAXQUERYRECORDS
    text CONNECTIONPROFILE
    flag ALLOW_INFO_ACCOUNT
    flag ALLOW_INFO_ASSET
    flag ALLOW_INFO_BPARTNER
    text ALLOW_INFO_CASHJOURNAL
    flag ALLOW_INFO_INOUT
    flag ALLOW_INFO_INVOICE
    flag ALLOW_INFO_ORDER
    flag ALLOW_INFO_PAYMENT
    flag ALLOW_INFO_PRODUCT
    flag ALLOW_INFO_RESOURCE
    flag ALLOW_INFO_SCHEDULE
    quantity USERDISCOUNT
    flag ALLOW_INFO_MRP
    flag ALLOW_INFO_CRP
    flag ISDISCOUNTUPTOLIMITPRICE
    flag ISDISCOUNTALLOWEDONTOTAL
    number AMTAPPROVALACCUM
    number DAYSAPPROVALACCUM
    text AD_ROLE_UU
    flag ISMENUAUTOEXPAND
    flag ISMASTERROLE
    flag ISACCESSADVANCED
    code ROLETYPE
    flag ISCLIENTADMINISTRATOR
    text PREDEFINEDCONTEXTVARIABLES
  }
  ADEMPIERE__AD_TABLE {
    identifier AD_TABLE_ID PK "AD_Table_ID Definition"
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    text HELP
    text TABLENAME
    flag ISVIEW
    code ACCESSLEVEL
    identifier ENTITYTYPE FK
    identifier AD_WINDOW_ID FK
    identifier AD_VAL_RULE_ID FK
    number LOADSEQ
    flag ISSECURITYENABLED
    flag ISDELETEABLE
    flag ISHIGHVOLUME
    text IMPORTTABLE
    flag ISCHANGELOG
    code REPLICATIONTYPE
    identifier PO_WINDOW_ID FK
    text COPYCOLUMNSFROMTABLE
    flag ISCENTRALLYMAINTAINED
    text AD_TABLE_UU
    flag PROCESSING
    text DATABASEVIEWDROP
    text COPYCOMPONENTSFROMVIEW
    text CREATEWINDOWFROMTABLE
    flag ISSHOWINDRILLOPTIONS
    flag ISPARTITION
    text CREATEPARTITION
  }
  ADEMPIERE__AD_TREE {
    identifier AD_TREE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    flag ISACTIVE
    text NAME
    text DESCRIPTION
    code TREETYPE
    flag ISALLNODES
    flag PROCESSING
    flag ISDEFAULT
    text AD_TREE_UU
    flag ISTREEDRIVENBYVALUE
    identifier AD_TABLE_ID FK
    flag ISLOADALLNODESIMMEDIATELY
    flag ISVALUEDISPLAYED
    identifier PARENT_COLUMN_ID FK
  }
  ADEMPIERE__AD_USER {
    identifier AD_USER_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    text PASSWORD
    text EMAIL
    identifier SUPERVISOR_ID
    identifier C_BPARTNER_ID FK
    flag PROCESSING
    text EMAILUSER
    text EMAILUSERPW
    identifier C_BPARTNER_LOCATION_ID FK
    identifier C_GREETING_ID FK
    text TITLE
    text COMMENTS
    text PHONE
    text PHONE2
    text FAX
    timestamp LASTCONTACT
    text LASTRESULT
    timestamp BIRTHDAY
    identifier AD_ORGTRX_ID FK
    text EMAILVERIFY
    timestamp EMAILVERIFYDATE
    code NOTIFICATIONTYPE
    flag ISFULLBPACCESS
    identifier C_JOB_ID FK
    text LDAPUSER
    text CONNECTIONPROFILE
    text VALUE
    text USERPIN
    flag ISINPAYROLL
    text AD_USER_UU
    flag ISMENUAUTOEXPAND
    text SALT
    flag ISLOCKED
    timestamp DATEACCOUNTLOCKED
    quantity FAILEDLOGINCOUNT
    timestamp DATEPASSWORDCHANGED
    timestamp DATELASTLOGIN
    flag ISNOPASSWORDRESET
    flag ISEXPIRED
    text SECURITYQUESTION
    text ANSWER
    flag ISSALESLEAD
    identifier C_LOCATION_ID FK
    code LEADSOURCE
    code LEADSTATUS
    text LEADSOURCEDESCRIPTION
    text LEADSTATUSDESCRIPTION
    identifier C_CAMPAIGN_ID FK
    identifier SALESREP_ID
    text BPNAME
    identifier BP_LOCATION_ID FK
    flag ISADDMAILTEXTAUTOMATICALLY
    identifier R_DEFAULTMAILTEXT_ID FK
    identifier AD_IMAGE_ID FK
    flag ISNOEXPIRE
    flag ISSUPPORTUSER
    flag ISBILLTO
    flag ISSHIPTO
    flag ISVENDORLEAD
    code AUTHENTICATIONTYPE
  }
  ADEMPIERE__AD_WF_NODE {
    identifier AD_WF_NODE_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    identifier AD_WORKFLOW_ID FK
    flag ISCENTRALLYMAINTAINED
    code ACTION
    identifier AD_WINDOW_ID FK
    identifier WORKFLOW_ID FK
    identifier AD_TASK_ID FK
    identifier AD_PROCESS_ID FK
    identifier AD_FORM_ID FK
    identifier ENTITYTYPE FK
    number XPOSITION
    number YPOSITION
    identifier AD_WF_BLOCK_ID FK
    code SUBFLOWEXECUTION
    code STARTMODE
    code FINISHMODE
    number LIMIT
    number PRIORITY
    number DURATION
    amount COST
    number WORKINGTIME
    number WAITINGTIME
    identifier AD_WF_RESPONSIBLE_ID FK
    identifier AD_IMAGE_ID FK
    code JOINELEMENT
    code SPLITELEMENT
    number WAITTIME
    identifier AD_COLUMN_ID FK
    text ATTRIBUTENAME
    text ATTRIBUTEVALUE
    code DOCACTION
    text VALUE
    code DYNPRIORITYUNIT
    number DYNPRIORITYCHANGE
    code EMAILRECIPIENT
    text EMAIL
    identifier R_MAILTEXT_ID FK
    timestamp VALIDTO
    flag ISMILESTONE
    flag ISSUBCONTRACTING
    number UNITSCYCLES
    number MOVINGTIME
    number OVERLAPUNITS
    identifier C_BPARTNER_ID FK
    number QUEUINGTIME
    identifier S_RESOURCE_ID FK
    number SETUPTIME
    timestamp VALIDFROM
    number YIELD
    text AD_WF_NODE_UU
    text HELP
    identifier AD_CTXHELP_ID FK
    identifier AD_INFOWINDOW_ID FK
    flag ISATTACHEDDOCUMENTTOEMAIL
  }
  ADEMPIERE__AD_WINDOW {
    identifier AD_WINDOW_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    text HELP
    code WINDOWTYPE
    flag ISSOTRX
    identifier ENTITYTYPE FK
    flag PROCESSING
    identifier AD_IMAGE_ID FK
    identifier AD_COLOR_ID FK
    flag ISDEFAULT
    number WINHEIGHT
    number WINWIDTH
    flag ISBETAFUNCTIONALITY
    text AD_WINDOW_UU
    text TITLELOGIC
    text PREDEFINEDCONTEXTVARIABLES
  }
  ADEMPIERE__A_ASSET {
    identifier A_ASSET_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    text HELP
    identifier A_ASSET_GROUP_ID FK
    identifier M_PRODUCT_ID FK
    text SERNO
    text LOT
    text VERSIONNO
    timestamp GUARANTEEDATE "Guarantee Valid Unyil"
    timestamp ASSETSERVICEDATE "Date Last Serviced"
    flag ISOWNED
    timestamp ASSETDEPRECIATIONDATE "Date Last Depreciated"
    number USELIFEYEARS
    number USELIFEMONTHS
    number LIFEUSEUNITS
    number USEUNITS
    flag ISDISPOSED
    timestamp ASSETDISPOSALDATE
    flag ISINPOSESSION
    text LOCATIONCOMMENT
    identifier M_LOCATOR_ID FK
    identifier C_BPARTNER_ID FK
    identifier C_BPARTNER_LOCATION_ID FK
    identifier C_LOCATION_ID FK
    flag PROCESSING
    flag ISDEPRECIATED
    flag ISFULLYDEPRECIATED
    identifier AD_USER_ID FK
    identifier M_ATTRIBUTESETINSTANCE_ID FK
    quantity QTY
    identifier C_PROJECT_ID FK
    identifier C_BPARTNERSR_ID FK
    identifier M_INOUTLINE_ID FK
    timestamp LASTMAINTENENCEDATE
    timestamp NEXTMAINTENENCEDATE
    number LASTMAINTENANCEUSEUNIT
    number NEXTMAINTENANCEUSEUNIT
    timestamp LEASETERMINATIONDATE
    identifier LEASE_BPARTNER_ID FK
    text LASTMAINTENANCENOTE
    timestamp LASTMAINTENANCEDATE
    number LASTMAINTENANCEUNIT
    number NEXTMAINTENENCEUNIT
    timestamp A_ASSET_CREATEDATE
    timestamp A_ASSET_REVALDATE
    identifier A_PARENT_ASSET_ID
    quantity A_QTY_CURRENT
    quantity A_QTY_ORIGINAL
    text A_ASSET_UU
    identifier A_ASSET_CLASS_ID FK
    code A_ASSET_STATUS
    code A_ASSET_ACTION
    flag PROCESSED
    timestamp ASSETACTIVATIONDATE
    text INVENTORYNO
    identifier A_ASSET_TYPE_ID FK
    text A_ASSETTYPE
    identifier C_ACTIVITY_ID FK
    text MANUFACTURER
    number MANUFACTUREDYEAR
  }
  ADEMPIERE__C_ACCTSCHEMA {
    identifier C_ACCTSCHEMA_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    code GAAP
    flag ISACCRUAL
    code COSTINGMETHOD
    identifier C_CURRENCY_ID FK
    flag AUTOPERIODCONTROL
    identifier C_PERIOD_ID FK
    number PERIOD_OPENHISTORY
    number PERIOD_OPENFUTURE
    text SEPARATOR
    flag HASALIAS
    flag HASCOMBINATION
    flag ISTRADEDISCOUNTPOSTED
    flag ISDISCOUNTCORRECTSTAX
    identifier M_COSTTYPE_ID FK
    code COSTINGLEVEL
    flag ISADJUSTCOGS
    identifier AD_ORGONLY_ID FK
    flag ISPOSTSERVICES
    flag ISEXPLICITCOSTADJUSTMENT
    code COMMITMENTTYPE
    flag PROCESSING
    code TAXCORRECTIONTYPE
    flag ISALLOWNEGATIVEPOSTING
    flag ISPOSTIFCLEARINGEQUAL
    text C_ACCTSCHEMA_UU
  }
  ADEMPIERE__C_ACCTSCHEMA_DEFAULT {
    identifier C_ACCTSCHEMA_ID PK,FK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    identifier W_INVENTORY_ACCT FK
    identifier W_INVACTUALADJUST_ACCT FK
    identifier W_DIFFERENCES_ACCT FK
    identifier W_REVALUATION_ACCT FK
    identifier P_REVENUE_ACCT FK
    identifier P_EXPENSE_ACCT FK
    identifier P_ASSET_ACCT FK
    identifier P_PURCHASEPRICEVARIANCE_ACCT FK
    identifier P_INVOICEPRICEVARIANCE_ACCT FK
    identifier P_TRADEDISCOUNTREC_ACCT FK
    identifier P_TRADEDISCOUNTGRANT_ACCT FK
    identifier P_COGS_ACCT FK
    identifier C_RECEIVABLE_ACCT FK
    identifier C_PREPAYMENT_ACCT FK
    identifier V_LIABILITY_ACCT FK
    identifier V_LIABILITY_SERVICES_ACCT FK
    identifier V_PREPAYMENT_ACCT FK
    identifier PAYDISCOUNT_EXP_ACCT FK
    identifier WRITEOFF_ACCT FK
    identifier PAYDISCOUNT_REV_ACCT FK
    identifier UNREALIZEDGAIN_ACCT FK
    identifier UNREALIZEDLOSS_ACCT FK
    identifier REALIZEDGAIN_ACCT FK
    identifier REALIZEDLOSS_ACCT FK
    identifier WITHHOLDING_ACCT FK
    identifier E_PREPAYMENT_ACCT FK
    identifier E_EXPENSE_ACCT FK
    identifier PJ_ASSET_ACCT FK
    identifier PJ_WIP_ACCT FK
    identifier T_EXPENSE_ACCT FK
    identifier T_LIABILITY_ACCT FK
    identifier T_RECEIVABLES_ACCT FK
    identifier T_DUE_ACCT FK
    identifier T_CREDIT_ACCT FK
    identifier B_INTRANSIT_ACCT FK
    identifier B_ASSET_ACCT FK
    identifier B_EXPENSE_ACCT FK
    identifier B_INTERESTREV_ACCT FK
    identifier B_INTERESTEXP_ACCT FK
    identifier B_UNIDENTIFIED_ACCT FK
    identifier B_UNALLOCATEDCASH_ACCT FK
    identifier B_PAYMENTSELECT_ACCT FK
    identifier B_SETTLEMENTGAIN_ACCT FK
    identifier B_SETTLEMENTLOSS_ACCT FK
    identifier B_REVALUATIONGAIN_ACCT FK
    identifier B_REVALUATIONLOSS_ACCT FK
    identifier CH_EXPENSE_ACCT FK
    identifier CH_REVENUE_ACCT FK
    identifier UNEARNEDREVENUE_ACCT FK
    identifier NOTINVOICEDRECEIVABLES_ACCT FK
    identifier NOTINVOICEDREVENUE_ACCT FK
    identifier NOTINVOICEDRECEIPTS_ACCT FK
    identifier CB_ASSET_ACCT FK
    identifier CB_CASHTRANSFER_ACCT FK
    identifier CB_DIFFERENCES_ACCT FK
    identifier CB_EXPENSE_ACCT FK
    identifier CB_RECEIPT_ACCT FK
    flag PROCESSING
    identifier C_RECEIVABLE_SERVICES_ACCT FK
    identifier P_INVENTORYCLEARING_ACCT FK
    identifier P_COSTADJUSTMENT_ACCT FK
    identifier P_WIP_ACCT FK
    identifier P_METHODCHANGEVARIANCE_ACCT FK
    identifier P_USAGEVARIANCE_ACCT FK
    identifier P_RATEVARIANCE_ACCT FK
    identifier P_MIXVARIANCE_ACCT FK
    identifier P_FLOORSTOCK_ACCT FK
    identifier P_COSTOFPRODUCTION_ACCT FK
    identifier P_LABOR_ACCT FK
    identifier P_BURDEN_ACCT FK
    identifier P_OUTSIDEPROCESSING_ACCT FK
    identifier P_OVERHEAD_ACCT FK
    identifier P_SCRAP_ACCT FK
    identifier P_AVERAGECOSTVARIANCE_ACCT FK
    text C_ACCTSCHEMA_DEFAULT_UU
    identifier P_LANDEDCOSTCLEARING_ACCT FK
  }
  ADEMPIERE__C_ACTIVITY {
    identifier C_ACTIVITY_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    flag ISSUMMARY
    text HELP
    text C_ACTIVITY_UU
  }
  ADEMPIERE__C_BPARTNER {
    identifier C_BPARTNER_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text NAME2
    text DESCRIPTION
    flag ISSUMMARY
    identifier C_BP_GROUP_ID FK
    flag ISONETIME
    flag ISPROSPECT
    flag ISVENDOR
    flag ISCUSTOMER
    flag ISEMPLOYEE
    flag ISSALESREP
    text REFERENCENO "Own Custoner or Vendor Number at the Business Partner"
    text DUNS
    text URL
    identifier AD_LANGUAGE FK
    text TAXID
    flag ISTAXEXEMPT
    identifier C_INVOICESCHEDULE_ID FK
    text RATING "Payment, Delivery Performance, Strategic Partner"
    number SALESVOLUME
    number NUMBEREMPLOYEES
    text NAICS
    timestamp FIRSTSALE
    amount ACQUSITIONCOST
    number POTENTIALLIFETIMEVALUE
    number ACTUALLIFETIMEVALUE
    number SHAREOFCUSTOMER
    code PAYMENTRULE "Check, BACS, Letter of Credit"
    number SO_CREDITLIMIT
    number SO_CREDITUSED
    identifier C_PAYMENTTERM_ID FK
    identifier M_PRICELIST_ID FK
    identifier M_DISCOUNTSCHEMA_ID FK
    identifier C_DUNNING_ID FK
    flag ISDISCOUNTPRINTED
    text SO_DESCRIPTION
    text POREFERENCE
    code PAYMENTRULEPO
    identifier PO_PRICELIST_ID FK
    identifier PO_DISCOUNTSCHEMA_ID FK
    identifier PO_PAYMENTTERM_ID FK
    number DOCUMENTCOPIES
    identifier C_GREETING_ID FK
    code INVOICERULE
    code DELIVERYRULE
    code FREIGHTCOSTRULE
    code DELIVERYVIARULE
    identifier SALESREP_ID FK
    flag SENDEMAIL
    identifier BPARTNER_PARENT_ID
    identifier INVOICE_PRINTFORMAT_ID FK
    code SOCREDITSTATUS
    number SHELFLIFEMINPCT
    identifier AD_ORGBP_ID FK
    quantity FLATDISCOUNT
    amount TOTALOPENBALANCE
    timestamp DUNNINGGRACE
    identifier C_TAXGROUP_ID FK
    identifier LOGO_ID FK
    flag ISPOTAXEXEMPT
    flag ISMANUFACTURER
    text C_BPARTNER_UU
    text CUSTOMERPROFILEID
    identifier DEFAULT1099BOX_ID FK
    flag IS1099VENDOR
  }
  ADEMPIERE__C_BPARTNER_LOCATION {
    identifier C_BPARTNER_LOCATION_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    flag ISBILLTO
    flag ISSHIPTO
    flag ISPAYFROM
    flag ISREMITTO
    text PHONE
    text PHONE2
    text FAX
    text ISDN
    identifier C_SALESREGION_ID FK
    identifier C_BPARTNER_ID FK
    identifier C_LOCATION_ID FK
    text C_BPARTNER_LOCATION_UU
    text CUSTOMERADDRESSID
    flag ISPRESERVECUSTOMNAME
  }
  ADEMPIERE__C_CAMPAIGN {
    identifier C_CAMPAIGN_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    identifier C_CHANNEL_ID FK
    timestamp STARTDATE
    timestamp ENDDATE
    amount COSTS
    flag ISSUMMARY
    text C_CAMPAIGN_UU
  }
  ADEMPIERE__C_CHARGE {
    identifier C_CHARGE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text DESCRIPTION
    number CHARGEAMT
    flag ISSAMETAX
    flag ISSAMECURRENCY
    identifier C_TAXCATEGORY_ID FK
    flag ISTAXINCLUDED
    identifier C_BPARTNER_ID FK
    identifier C_CHARGETYPE_ID FK
    text C_CHARGE_UU
  }
  ADEMPIERE__C_CURRENCY {
    identifier C_CURRENCY_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text ISO_CODE
    text CURSYMBOL
    text DESCRIPTION
    number STDPRECISION
    amount COSTINGPRECISION
    flag ISEURO
    flag ISEMUMEMBER
    timestamp EMUENTRYDATE
    number EMURATE
    number ROUNDOFFFACTOR
    text C_CURRENCY_UU
  }
  ADEMPIERE__C_DOCTYPE {
    identifier C_DOCTYPE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text NAME
    text PRINTNAME
    text DESCRIPTION
    code DOCBASETYPE
    flag ISSOTRX
    code DOCSUBTYPESO
    flag HASPROFORMA
    identifier C_DOCTYPEPROFORMA_ID
    identifier C_DOCTYPESHIPMENT_ID
    identifier C_DOCTYPEINVOICE_ID
    flag ISDOCNOCONTROLLED
    identifier DOCNOSEQUENCE_ID FK
    identifier GL_CATEGORY_ID FK
    flag HASCHARGES
    text DOCUMENTNOTE
    flag ISDEFAULT
    number DOCUMENTCOPIES
    identifier AD_PRINTFORMAT_ID FK
    flag ISDEFAULTCOUNTERDOC
    flag ISSHIPCONFIRM
    flag ISPICKQACONFIRM
    flag ISINTRANSIT
    flag ISSPLITWHENDIFFERENCE
    identifier C_DOCTYPEDIFFERENCE_ID
    flag ISCREATECOUNTER
    flag ISINDEXED
    flag ISOVERWRITESEQONCOMPLETE
    identifier DEFINITESEQUENCE_ID FK
    flag ISOVERWRITEDATEONCOMPLETE
    flag ISPREPARESPLITDOCUMENT
    text C_DOCTYPE_UU
    flag ISCHARGEORPRODUCTMANDATORY
    code DOCSUBTYPEINV
    flag ISNOPRICELISTCHECK
    flag ISAUTOGENERATEINOUT
    flag ISAUTOGENERATEINVOICE
  }
  ADEMPIERE__C_ELEMENTVALUE {
    identifier C_ELEMENTVALUE_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    code ACCOUNTTYPE
    code ACCOUNTSIGN
    flag ISDOCCONTROLLED
    identifier C_ELEMENT_ID FK
    flag ISSUMMARY
    timestamp VALIDFROM
    timestamp VALIDTO
    flag POSTACTUAL
    flag POSTBUDGET
    flag POSTENCUMBRANCE
    flag POSTSTATISTICAL
    flag ISBANKACCOUNT
    identifier C_BANKACCOUNT_ID FK
    flag ISFOREIGNCURRENCY
    identifier C_CURRENCY_ID FK
    text C_ELEMENTVALUE_UU
    flag ISDETAILBPARTNER
    flag ISDETAILPRODUCT
    code BPARTNERTYPE
  }
  ADEMPIERE__C_INVOICE {
    identifier C_INVOICE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    flag ISSOTRX
    text DOCUMENTNO
    code DOCSTATUS
    code DOCACTION
    flag PROCESSING
    flag PROCESSED
    flag POSTED
    identifier C_DOCTYPE_ID FK
    identifier C_DOCTYPETARGET_ID FK
    identifier C_ORDER_ID FK "Will only be filled if 1:1 Relationship"
    text DESCRIPTION
    flag ISAPPROVED
    flag ISTRANSFERRED
    flag ISPRINTED
    identifier SALESREP_ID FK
    timestamp DATEINVOICED
    timestamp DATEPRINTED
    timestamp DATEACCT
    identifier C_BPARTNER_ID FK
    identifier C_BPARTNER_LOCATION_ID FK
    text POREFERENCE
    flag ISDISCOUNTPRINTED
    timestamp DATEORDERED
    identifier C_CURRENCY_ID FK
    code PAYMENTRULE
    identifier C_PAYMENTTERM_ID FK
    identifier C_CHARGE_ID FK
    number CHARGEAMT
    amount TOTALLINES
    amount GRANDTOTAL
    identifier M_PRICELIST_ID FK
    flag ISTAXINCLUDED
    identifier C_CAMPAIGN_ID FK
    identifier C_PROJECT_ID FK
    identifier C_ACTIVITY_ID FK
    flag ISPAID
    identifier C_PAYMENT_ID FK "Temporary"
    identifier C_CASHLINE_ID FK "Temporary"
    flag CREATEFROM
    flag GENERATETO
    flag SENDEMAIL
    identifier AD_USER_ID FK
    text COPYFROM
    flag ISSELFSERVICE
    identifier AD_ORGTRX_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    identifier C_CONVERSIONTYPE_ID FK
    flag ISPAYSCHEDULEVALID
    identifier REF_INVOICE_ID
    flag ISINDISPUTE
    code INVOICECOLLECTIONTYPE
    identifier M_RMA_ID FK
    timestamp DUNNINGGRACE
    identifier C_DUNNINGLEVEL_ID FK
    identifier REVERSAL_ID
    number PROCESSEDON
    identifier C_CASHPLANLINE_ID FK
    text C_INVOICE_UU
    flag ISFIXEDASSETINVOICE
    identifier RELATEDINVOICE_ID
    flag ISOVERRIDECURRENCYRATE
    number CURRENCYRATE
    text CREATELINESFROM
  }
  ADEMPIERE__C_INVOICELINE {
    identifier C_INVOICELINE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    identifier C_INVOICE_ID FK
    identifier C_ORDERLINE_ID FK
    identifier M_INOUTLINE_ID FK
    number LINE
    text DESCRIPTION
    identifier M_PRODUCT_ID FK
    quantity QTYINVOICED
    amount PRICELIST
    amount PRICEACTUAL
    amount PRICELIMIT
    number LINENETAMT
    identifier C_CHARGE_ID FK
    identifier C_UOM_ID FK
    identifier C_TAX_ID FK
    identifier S_RESOURCEASSIGNMENT_ID FK
    identifier A_ASSET_ID FK
    number TAXAMT
    identifier M_ATTRIBUTESETINSTANCE_ID FK
    flag ISDESCRIPTION
    flag ISPRINTED
    amount LINETOTALAMT
    identifier REF_INVOICELINE_ID
    flag PROCESSED
    quantity QTYENTERED
    amount PRICEENTERED
    identifier C_PROJECT_ID FK
    identifier C_PROJECTPHASE_ID FK
    identifier C_PROJECTTASK_ID FK
    timestamp RRSTARTDATE
    number RRAMT
    identifier C_CAMPAIGN_ID FK
    identifier C_ACTIVITY_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    identifier AD_ORGTRX_ID FK
    identifier M_RMALINE_ID FK
    flag A_CREATEASSET
    flag A_PROCESSED
    code A_CAPVSEXP
    identifier A_ASSET_GROUP_ID FK
    text C_INVOICELINE_UU
    flag ISFIXEDASSETINVOICE
    identifier C_1099BOX_ID FK
  }
  ADEMPIERE__C_LOCATION {
    identifier C_LOCATION_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text ADDRESS1
    text ADDRESS2
    text CITY
    text POSTAL
    text POSTAL_ADD
    identifier C_COUNTRY_ID FK
    identifier C_REGION_ID FK
    identifier C_CITY_ID FK
    text REGIONNAME
    text ADDRESS3
    text ADDRESS4
    text C_LOCATION_UU
    text VALIDATEADDRESS
    text RESULT
    flag ISVALID
    identifier C_ADDRESSVALIDATION_ID FK
    text ADDRESS5
    text COMMENTS
  }
  ADEMPIERE__C_ORDER {
    identifier C_ORDER_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    flag ISSOTRX
    text DOCUMENTNO
    code DOCSTATUS "AD_Reference_ID=131"
    code DOCACTION "AD_Reference_ID=135"
    flag PROCESSING
    flag PROCESSED
    identifier C_DOCTYPE_ID FK
    identifier C_DOCTYPETARGET_ID FK
    text DESCRIPTION
    flag ISAPPROVED
    flag ISCREDITAPPROVED
    flag ISDELIVERED
    flag ISINVOICED
    flag ISPRINTED
    flag ISTRANSFERRED
    flag ISSELECTED "Manual Invoice generation"
    identifier SALESREP_ID FK
    timestamp DATEORDERED
    timestamp DATEPROMISED
    timestamp DATEPRINTED
    timestamp DATEACCT
    identifier C_BPARTNER_ID FK
    identifier C_BPARTNER_LOCATION_ID FK
    text POREFERENCE
    flag ISDISCOUNTPRINTED
    identifier C_CURRENCY_ID FK
    code PAYMENTRULE "AD_Reference_ID=195"
    identifier C_PAYMENTTERM_ID FK
    code INVOICERULE
    code DELIVERYRULE
    code FREIGHTCOSTRULE
    number FREIGHTAMT
    code DELIVERYVIARULE
    identifier M_SHIPPER_ID FK
    identifier C_CHARGE_ID FK
    number CHARGEAMT
    code PRIORITYRULE
    amount TOTALLINES
    amount GRANDTOTAL
    identifier M_WAREHOUSE_ID FK
    identifier M_PRICELIST_ID FK
    flag ISTAXINCLUDED
    identifier C_CAMPAIGN_ID FK
    identifier C_PROJECT_ID FK
    identifier C_ACTIVITY_ID FK
    flag POSTED
    identifier C_PAYMENT_ID FK "Temporary"
    identifier C_CASHLINE_ID FK "Temporary"
    flag SENDEMAIL
    identifier AD_USER_ID FK
    text COPYFROM
    flag ISSELFSERVICE
    identifier AD_ORGTRX_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    identifier C_CONVERSIONTYPE_ID FK
    identifier BILL_BPARTNER_ID FK
    identifier BILL_LOCATION_ID FK
    identifier BILL_USER_ID FK
    identifier PAY_BPARTNER_ID FK
    identifier PAY_LOCATION_ID FK
    identifier REF_ORDER_ID
    flag ISDROPSHIP
    number VOLUME
    number WEIGHT
    text ORDERTYPE
    identifier C_POS_ID FK
    amount AMOUNTTENDERED
    amount AMOUNTREFUNDED
    identifier LINK_ORDER_ID
    identifier M_FREIGHTCATEGORY_ID FK
    identifier DROPSHIP_BPARTNER_ID FK
    identifier DROPSHIP_LOCATION_ID FK
    identifier DROPSHIP_USER_ID FK
    text PROMOTIONCODE
    identifier C_ORDERSOURCE_ID FK
    number PROCESSEDON
    flag ISPAYSCHEDULEVALID
    identifier C_CASHPLANLINE_ID FK
    text C_ORDER_UU
    text SHIPPINGRATEINQUIRY
    flag ISPRIVILEDGEDRATE
    identifier C_OPPORTUNITY_ID FK
    identifier QUOTATIONORDER_ID
  }
  ADEMPIERE__C_ORDERLINE {
    identifier C_ORDERLINE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    identifier C_ORDER_ID FK
    number LINE
    identifier C_BPARTNER_ID FK
    identifier C_BPARTNER_LOCATION_ID FK
    timestamp DATEORDERED
    timestamp DATEPROMISED
    timestamp DATEDELIVERED
    timestamp DATEINVOICED
    text DESCRIPTION
    identifier M_PRODUCT_ID FK
    identifier M_WAREHOUSE_ID FK
    identifier C_UOM_ID FK
    quantity QTYORDERED
    quantity QTYRESERVED
    quantity QTYDELIVERED
    quantity QTYINVOICED
    identifier M_SHIPPER_ID FK
    identifier C_CURRENCY_ID FK
    amount PRICELIST
    amount PRICEACTUAL
    amount PRICELIMIT
    number LINENETAMT
    quantity DISCOUNT
    number FREIGHTAMT
    identifier C_CHARGE_ID FK
    identifier C_TAX_ID FK
    identifier S_RESOURCEASSIGNMENT_ID FK
    identifier REF_ORDERLINE_ID
    identifier M_ATTRIBUTESETINSTANCE_ID FK
    flag ISDESCRIPTION
    flag PROCESSED
    quantity QTYENTERED
    amount PRICEENTERED
    identifier C_PROJECT_ID FK
    amount PRICECOST
    quantity QTYLOSTSALES
    identifier C_PROJECTPHASE_ID FK
    identifier C_PROJECTTASK_ID FK
    timestamp RRSTARTDATE
    number RRAMT
    identifier C_CAMPAIGN_ID FK
    identifier C_ACTIVITY_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    identifier AD_ORGTRX_ID FK
    identifier LINK_ORDERLINE_ID
    identifier PP_COST_COLLECTOR_ID FK
    identifier M_PROMOTION_ID FK
    text C_ORDERLINE_UU
    text CREATESHIPMENT
    text CREATEPRODUCTION
  }
  ADEMPIERE__C_PAYMENT {
    identifier C_PAYMENT_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text DOCUMENTNO
    timestamp DATETRX
    flag ISRECEIPT
    identifier C_DOCTYPE_ID FK
    code TRXTYPE "S=Sales"
    identifier C_BANKACCOUNT_ID FK
    identifier C_BPARTNER_ID FK
    identifier C_INVOICE_ID FK
    identifier C_BP_BANKACCOUNT_ID FK
    identifier C_PAYMENTBATCH_ID FK
    code TENDERTYPE
    code CREDITCARDTYPE
    text CREDITCARDNUMBER
    text CREDITCARDVV "Verification Value"
    number CREDITCARDEXPMM
    number CREDITCARDEXPYY
    text MICR
    text ROUTINGNO
    text ACCOUNTNO
    text CHECKNO
    text A_NAME
    text A_STREET
    text A_CITY
    text A_STATE
    text A_ZIP
    text A_IDENT_DL
    text A_IDENT_SSN
    text A_EMAIL
    text VOICEAUTHCODE
    text ORIG_TRXID
    text PONUM
    identifier C_CURRENCY_ID FK
    number PAYAMT
    quantity DISCOUNTAMT "Copied into Allocation"
    number WRITEOFFAMT
    number TAXAMT "Only used for CreditCard Trx"
    flag ISAPPROVED
    text R_PNREF
    text R_RESULT
    text R_RESPMSG
    text R_AUTHCODE
    code R_AVSADDR
    code R_AVSZIP
    text R_INFO
    flag PROCESSING
    text OPROCESSING
    code DOCSTATUS
    code DOCACTION
    flag ISRECONCILED
    flag ISALLOCATED
    flag ISONLINE
    flag PROCESSED
    flag POSTED
    flag ISOVERUNDERPAYMENT
    number OVERUNDERAMT
    text A_COUNTRY
    identifier C_PROJECT_ID FK
    flag ISSELFSERVICE
    number CHARGEAMT
    identifier C_CHARGE_ID FK
    flag ISDELAYEDCAPTURE
    text R_AUTHCODE_DC
    flag R_CVV2MATCH
    text R_PNREF_DC
    text SWIPE
    identifier AD_ORGTRX_ID FK
    identifier C_CAMPAIGN_ID FK
    identifier C_ACTIVITY_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    identifier C_CONVERSIONTYPE_ID FK
    text DESCRIPTION
    timestamp DATEACCT
    identifier C_ORDER_ID FK
    flag ISPREPAYMENT
    identifier REF_PAYMENT_ID
    identifier REVERSAL_ID
    identifier C_CASHBOOK_ID FK
    number PROCESSEDON
    text C_PAYMENT_UU
    identifier C_POSTENDERTYPE_ID FK
    identifier C_PAYMENTPROCESSOR_ID FK
    text CUSTOMERPAYMENTPROFILEID
    text CUSTOMERPROFILEID
    text CUSTOMERADDRESSID
    flag ISVOIDED
    text R_VOIDMSG
    identifier C_DEPOSITBATCH_ID FK
    text IBAN
    text SWIFTCODE
    number CURRENCYRATE
    number CONVERTEDAMT
    flag ISOVERRIDECURRENCYRATE
    identifier C_BANKTRANSFER_ID FK
  }
  ADEMPIERE__C_PROJECT {
    identifier C_PROJECT_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    text NOTE
    flag ISSUMMARY
    identifier AD_USER_ID FK
    identifier C_BPARTNER_ID FK
    identifier C_BPARTNER_LOCATION_ID FK
    text POREFERENCE
    identifier C_PAYMENTTERM_ID FK
    identifier C_CURRENCY_ID FK
    identifier M_PRICELIST_VERSION_ID FK
    identifier C_CAMPAIGN_ID FK
    flag ISCOMMITMENT
    number PLANNEDAMT
    quantity PLANNEDQTY
    number PLANNEDMARGINAMT
    number COMMITTEDAMT "Business Partner Commitment"
    timestamp DATECONTRACT
    timestamp DATEFINISH
    flag GENERATETO
    flag PROCESSED
    identifier SALESREP_ID FK
    text COPYFROM
    identifier C_PROJECTTYPE_ID FK
    quantity COMMITTEDQTY
    number INVOICEDAMT
    quantity INVOICEDQTY
    amount PROJECTBALANCEAMT
    identifier C_PHASE_ID FK
    flag ISCOMMITCEILING
    identifier M_WAREHOUSE_ID FK
    code PROJECTCATEGORY
    flag PROCESSING
    identifier C_BPARTNERSR_ID FK
    code PROJINVOICERULE
    code PROJECTLINELEVEL
    text C_PROJECT_UU
    identifier AD_ORGTRX_ID FK
    identifier C_ACTIVITY_ID FK
  }
  ADEMPIERE__C_UOM {
    identifier C_UOM_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    timestamp UPDATED
    number CREATEDBY
    number UPDATEDBY
    text X12DE355 "EDI X12 Data Element 355 (Unit or Basis for Measurement)"
    text UOMSYMBOL
    text NAME
    text DESCRIPTION
    number STDPRECISION
    amount COSTINGPRECISION
    flag ISDEFAULT
    code UOMTYPE
    text C_UOM_UU
    text UNCEFACT
  }
  ADEMPIERE__C_VALIDCOMBINATION {
    identifier C_VALIDCOMBINATION_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text ALIAS
    text COMBINATION
    text DESCRIPTION
    flag ISFULLYQUALIFIED
    identifier C_ACCTSCHEMA_ID FK
    identifier ACCOUNT_ID FK
    identifier M_PRODUCT_ID FK
    identifier C_BPARTNER_ID FK
    identifier AD_ORGTRX_ID FK
    identifier C_LOCFROM_ID FK
    identifier C_LOCTO_ID FK
    identifier C_SALESREGION_ID FK
    identifier C_PROJECT_ID FK
    identifier C_CAMPAIGN_ID FK
    identifier C_ACTIVITY_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    identifier C_SUBACCT_ID FK
    identifier USERELEMENT1_ID
    identifier USERELEMENT2_ID
    text C_VALIDCOMBINATION_UU
  }
  ADEMPIERE__M_ATTRIBUTESETINSTANCE {
    identifier M_ATTRIBUTESETINSTANCE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    identifier M_ATTRIBUTESET_ID FK
    text SERNO
    text LOT
    timestamp GUARANTEEDATE
    text DESCRIPTION
    identifier M_LOT_ID FK
    text M_ATTRIBUTESETINSTANCE_UU
  }
  ADEMPIERE__M_INOUT {
    identifier M_INOUT_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    flag ISSOTRX
    text DOCUMENTNO
    code DOCACTION
    code DOCSTATUS
    flag POSTED
    flag PROCESSING
    flag PROCESSED
    identifier C_DOCTYPE_ID FK
    text DESCRIPTION
    identifier C_ORDER_ID FK
    timestamp DATEORDERED
    flag ISPRINTED
    code MOVEMENTTYPE
    timestamp MOVEMENTDATE
    timestamp DATEACCT
    identifier C_BPARTNER_ID FK
    identifier C_BPARTNER_LOCATION_ID FK
    identifier M_WAREHOUSE_ID FK
    text POREFERENCE
    code DELIVERYRULE
    code FREIGHTCOSTRULE
    number FREIGHTAMT
    code DELIVERYVIARULE
    identifier M_SHIPPER_ID FK
    identifier C_CHARGE_ID FK
    number CHARGEAMT
    code PRIORITYRULE
    timestamp DATEPRINTED
    identifier C_INVOICE_ID FK
    flag CREATEFROM
    flag GENERATETO
    flag SENDEMAIL
    identifier AD_USER_ID FK
    identifier SALESREP_ID FK
    number NOPACKAGES
    timestamp PICKDATE
    timestamp SHIPDATE
    text TRACKINGNO
    identifier AD_ORGTRX_ID FK
    identifier C_PROJECT_ID FK
    identifier C_CAMPAIGN_ID FK
    identifier C_ACTIVITY_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    timestamp DATERECEIVED
    flag ISINTRANSIT
    identifier REF_INOUT_ID
    text CREATECONFIRM
    text CREATEPACKAGE
    flag ISAPPROVED
    flag ISINDISPUTE
    number VOLUME
    number WEIGHT
    identifier M_RMA_ID FK
    identifier REVERSAL_ID
    flag ISDROPSHIP
    identifier DROPSHIP_BPARTNER_ID FK
    identifier DROPSHIP_LOCATION_ID FK
    identifier DROPSHIP_USER_ID FK
    number PROCESSEDON
    text M_INOUT_UU
    code FREIGHTCHARGES
    text SHIPPERACCOUNT
    code INSURANCE
    code FOB
    flag ISALTERNATERETURNADDRESS
    identifier RETURNBPARTNER_ID FK
    identifier RETURNLOCATION_ID FK
    identifier RETURNUSER_ID FK
    text CREATELINESFROM
  }
  ADEMPIERE__M_INOUTLINE {
    identifier M_INOUTLINE_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    number LINE
    text DESCRIPTION
    identifier M_INOUT_ID FK
    identifier C_ORDERLINE_ID FK
    identifier M_LOCATOR_ID FK
    identifier M_PRODUCT_ID FK
    identifier C_UOM_ID FK
    quantity MOVEMENTQTY
    flag ISINVOICED
    identifier M_ATTRIBUTESETINSTANCE_ID FK
    flag ISDESCRIPTION
    quantity CONFIRMEDQTY
    quantity PICKEDQTY
    quantity SCRAPPEDQTY
    quantity TARGETQTY
    identifier REF_INOUTLINE_ID
    flag PROCESSED
    quantity QTYENTERED
    identifier C_CHARGE_ID FK
    identifier C_PROJECT_ID FK
    identifier C_PROJECTPHASE_ID FK
    identifier C_PROJECTTASK_ID FK
    identifier C_CAMPAIGN_ID FK
    identifier C_ACTIVITY_ID FK
    identifier USER1_ID FK
    identifier USER2_ID FK
    identifier AD_ORGTRX_ID FK
    identifier M_RMALINE_ID FK
    identifier REVERSALLINE_ID
    text M_INOUTLINE_UU
    quantity QTYOVERRECEIPT
    flag ISAUTOPRODUCE
  }
  ADEMPIERE__M_PRODUCT {
    identifier M_PRODUCT_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    text DOCUMENTNOTE "Order/Invoice/.. additional note"
    text HELP
    text UPC
    text SKU
    identifier C_UOM_ID FK
    identifier SALESREP_ID FK
    flag ISSUMMARY
    flag ISSTOCKED
    flag ISPURCHASED
    flag ISSOLD
    flag ISBOM
    flag ISINVOICEPRINTDETAILS
    flag ISPICKLISTPRINTDETAILS
    flag ISVERIFIED
    identifier C_REVENUERECOGNITION_ID FK
    identifier M_PRODUCT_CATEGORY_ID FK
    text CLASSIFICATION "ABC Classification"
    number VOLUME
    number WEIGHT
    number SHELFWIDTH
    number SHELFHEIGHT
    number SHELFDEPTH
    number UNITSPERPALLET
    identifier C_TAXCATEGORY_ID FK
    identifier S_RESOURCE_ID FK
    flag DISCONTINUED
    timestamp DISCONTINUEDBY
    flag PROCESSING
    identifier S_EXPENSETYPE_ID FK
    code PRODUCTTYPE
    text IMAGEURL
    text DESCRIPTIONURL
    number GUARANTEEDAYS
    identifier R_MAILTEXT_ID FK
    text VERSIONNO
    identifier M_ATTRIBUTESET_ID FK
    identifier M_ATTRIBUTESETINSTANCE_ID FK
    text DOWNLOADURL
    identifier M_FREIGHTCATEGORY_ID FK
    identifier M_LOCATOR_ID FK
    number GUARANTEEDAYSMIN
    flag ISWEBSTOREFEATURED
    flag ISSELFSERVICE
    identifier C_SUBSCRIPTIONTYPE_ID FK
    flag ISDROPSHIP
    flag ISEXCLUDEAUTODELIVERY
    text GROUP1
    text GROUP2
    flag ISTOFORMULE
    number LOWLEVEL
    number UNITSPERPACK
    timestamp DISCONTINUEDAT
    text COPYFROM
    text M_PRODUCT_UU
    identifier M_PARTTYPE_ID FK
    flag ISKANBAN
    flag ISMANUFACTURED
    flag ISPHANTOM
    flag ISOWNBOX
    text CUSTOMSTARIFFNUMBER
    flag ISAUTOPRODUCE
  }
  ADEMPIERE__M_WAREHOUSE {
    identifier M_WAREHOUSE_ID PK
    identifier AD_CLIENT_ID FK
    identifier AD_ORG_ID FK
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text VALUE
    text NAME
    text DESCRIPTION
    identifier C_LOCATION_ID FK
    text SEPARATOR
    identifier M_WAREHOUSESOURCE_ID
    text REPLENISHMENTCLASS
    flag ISINTRANSIT
    flag ISDISALLOWNEGATIVEINV
    text M_WAREHOUSE_UU
    identifier M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE__R_REQUEST {
    identifier R_REQUEST_ID PK
    identifier AD_CLIENT_ID
    identifier AD_ORG_ID
    flag ISACTIVE
    timestamp CREATED
    number CREATEDBY
    timestamp UPDATED
    number UPDATEDBY
    text DOCUMENTNO
    identifier R_REQUESTTYPE_ID FK
    identifier R_GROUP_ID FK
    identifier R_CATEGORY_ID FK
    identifier R_STATUS_ID FK
    identifier R_RESOLUTION_ID FK
    identifier R_REQUESTRELATED_ID
    code PRIORITY
    code PRIORITYUSER
    code DUETYPE
    text SUMMARY
    code CONFIDENTIALTYPE
    flag ISESCALATED
    flag ISSELFSERVICE "Was entered and/or can be edited by user via Self Service"
    identifier SALESREP_ID FK
    identifier AD_ROLE_ID FK
    timestamp DATELASTACTION
    timestamp DATELASTALERT
    text LASTRESULT
    flag PROCESSED
    flag ISINVOICED
    identifier C_BPARTNER_ID FK
    identifier AD_USER_ID FK
    identifier C_CAMPAIGN_ID FK
    identifier C_ORDER_ID FK
    identifier C_INVOICE_ID FK
    identifier C_PAYMENT_ID FK
    identifier M_PRODUCT_ID FK
    identifier C_PROJECT_ID FK
    identifier A_ASSET_ID FK
    identifier M_INOUT_ID FK
    identifier M_RMA_ID FK
    identifier AD_TABLE_ID FK
    identifier RECORD_ID
    number REQUESTAMT
    identifier R_MAILTEXT_ID FK
    text RESULT
    code CONFIDENTIALTYPEENTRY
    identifier R_STANDARDRESPONSE_ID FK
    code NEXTACTION
    timestamp DATENEXTACTION
    timestamp STARTTIME
    timestamp ENDTIME
    quantity QTYSPENT
    quantity QTYINVOICED
    identifier M_PRODUCTSPENT_ID FK
    identifier C_ACTIVITY_ID FK
    timestamp STARTDATE
    timestamp CLOSEDATE
    identifier C_INVOICEREQUEST_ID FK
    identifier M_CHANGEREQUEST_ID FK
    code TASKSTATUS
    quantity QTYPLAN
    timestamp DATECOMPLETEPLAN
    timestamp DATESTARTPLAN
    identifier M_FIXCHANGENOTICE_ID FK
    text R_REQUEST_UU
    text RECORD_UU
  }
  ADEMPIERE__AD_LANGUAGE |o--o{ ADEMPIERE__AD_CLIENT : "AD_LANGUAGE"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_COLUMN : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_COLUMN : "AD_ORG_ID"
  ADEMPIERE__AD_ENTITYTYPE ||--o{ ADEMPIERE__AD_COLUMN : "ENTITYTYPE"
  ADEMPIERE__AD_TABLE ||--o{ ADEMPIERE__AD_COLUMN : "AD_TABLE_ID"
  ADEMPIERE__AD_REFERENCE ||--o{ ADEMPIERE__AD_COLUMN : "AD_REFERENCE_ID"
  ADEMPIERE__AD_REFERENCE |o--o{ ADEMPIERE__AD_COLUMN : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE__AD_PROCESS |o--o{ ADEMPIERE__AD_COLUMN : "AD_PROCESS_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_LANGUAGE : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_LANGUAGE : "AD_ORG_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_ORG : "AD_CLIENT_ID"
  ADEMPIERE__AD_TABLE ||--o{ ADEMPIERE__AD_PRINTFORMAT : "AD_TABLE_ID"
  ADEMPIERE__AD_PROCESS |o--o{ ADEMPIERE__AD_PRINTFORMAT : "JASPERPROCESS_ID"
  ADEMPIERE__AD_WINDOW |o--o{ ADEMPIERE__AD_PRINTFORMAT : "AD_WINDOW_ID"
  ADEMPIERE__AD_ENTITYTYPE ||--o{ ADEMPIERE__AD_PROCESS : "ENTITYTYPE"
  ADEMPIERE__AD_PRINTFORMAT |o--o{ ADEMPIERE__AD_PROCESS : "AD_PRINTFORMAT_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_REFERENCE : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_REFERENCE : "AD_ORG_ID"
  ADEMPIERE__AD_ENTITYTYPE ||--o{ ADEMPIERE__AD_REFERENCE : "ENTITYTYPE"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_ROLE : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_ROLE : "AD_ORG_ID"
  ADEMPIERE__C_CURRENCY |o--o{ ADEMPIERE__AD_ROLE : "C_CURRENCY_ID"
  ADEMPIERE__AD_TREE |o--o{ ADEMPIERE__AD_ROLE : "AD_TREE_MENU_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__AD_ROLE : "SUPERVISOR_ID"
  ADEMPIERE__AD_TREE |o--o{ ADEMPIERE__AD_ROLE : "AD_TREE_ORG_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_TABLE : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_TABLE : "AD_ORG_ID"
  ADEMPIERE__AD_ENTITYTYPE ||--o{ ADEMPIERE__AD_TABLE : "ENTITYTYPE"
  ADEMPIERE__AD_WINDOW |o--o{ ADEMPIERE__AD_TABLE : "AD_WINDOW_ID"
  ADEMPIERE__AD_WINDOW |o--o{ ADEMPIERE__AD_TABLE : "PO_WINDOW_ID"
  ADEMPIERE__AD_TABLE |o--o{ ADEMPIERE__AD_TREE : "AD_TABLE_ID"
  ADEMPIERE__AD_COLUMN |o--o{ ADEMPIERE__AD_TREE : "PARENT_COLUMN_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_USER : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_USER : "AD_ORG_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__AD_USER : "C_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__AD_USER : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__AD_USER : "AD_ORGTRX_ID"
  ADEMPIERE__C_LOCATION |o--o{ ADEMPIERE__AD_USER : "C_LOCATION_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__AD_USER : "C_CAMPAIGN_ID"
  ADEMPIERE__C_LOCATION |o--o{ ADEMPIERE__AD_USER : "BP_LOCATION_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_WF_NODE : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_WF_NODE : "AD_ORG_ID"
  ADEMPIERE__AD_WINDOW |o--o{ ADEMPIERE__AD_WF_NODE : "AD_WINDOW_ID"
  ADEMPIERE__AD_PROCESS |o--o{ ADEMPIERE__AD_WF_NODE : "AD_PROCESS_ID"
  ADEMPIERE__AD_ENTITYTYPE ||--o{ ADEMPIERE__AD_WF_NODE : "ENTITYTYPE"
  ADEMPIERE__AD_COLUMN |o--o{ ADEMPIERE__AD_WF_NODE : "AD_COLUMN_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__AD_WF_NODE : "C_BPARTNER_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__AD_WINDOW : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__AD_WINDOW : "AD_ORG_ID"
  ADEMPIERE__AD_ENTITYTYPE ||--o{ ADEMPIERE__AD_WINDOW : "ENTITYTYPE"
  ADEMPIERE__M_PRODUCT ||--o{ ADEMPIERE__A_ASSET : "M_PRODUCT_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__A_ASSET : "C_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__A_ASSET : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE__C_LOCATION |o--o{ ADEMPIERE__A_ASSET : "C_LOCATION_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__A_ASSET : "AD_USER_ID"
  ADEMPIERE__M_ATTRIBUTESETINSTANCE |o--o{ ADEMPIERE__A_ASSET : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__A_ASSET : "C_PROJECT_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__A_ASSET : "C_BPARTNERSR_ID"
  ADEMPIERE__M_INOUTLINE |o--o{ ADEMPIERE__A_ASSET : "M_INOUTLINE_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__A_ASSET : "LEASE_BPARTNER_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__A_ASSET : "C_ACTIVITY_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_ACCTSCHEMA : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_ACCTSCHEMA : "AD_ORG_ID"
  ADEMPIERE__C_CURRENCY ||--o{ ADEMPIERE__C_ACCTSCHEMA : "C_CURRENCY_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_ACCTSCHEMA : "AD_ORGONLY_ID"
  ADEMPIERE__C_ACCTSCHEMA ||--o| ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "C_ACCTSCHEMA_ID"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "W_INVENTORY_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "W_INVACTUALADJUST_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "W_DIFFERENCES_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "W_REVALUATION_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_REVENUE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_EXPENSE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_ASSET_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_PURCHASEPRICEVARIANCE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_INVOICEPRICEVARIANCE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_TRADEDISCOUNTREC_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_TRADEDISCOUNTGRANT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_COGS_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "C_RECEIVABLE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "C_PREPAYMENT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "V_LIABILITY_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "V_LIABILITY_SERVICES_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "V_PREPAYMENT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "PAYDISCOUNT_EXP_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "WRITEOFF_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "PAYDISCOUNT_REV_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "UNREALIZEDGAIN_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "UNREALIZEDLOSS_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "REALIZEDGAIN_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "REALIZEDLOSS_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "WITHHOLDING_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "E_PREPAYMENT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "E_EXPENSE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "PJ_ASSET_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "PJ_WIP_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "T_EXPENSE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "T_LIABILITY_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "T_RECEIVABLES_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "T_DUE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "T_CREDIT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_INTRANSIT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_ASSET_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_EXPENSE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_INTERESTREV_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_INTERESTEXP_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_UNIDENTIFIED_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_UNALLOCATEDCASH_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_PAYMENTSELECT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_SETTLEMENTGAIN_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_SETTLEMENTLOSS_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_REVALUATIONGAIN_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "B_REVALUATIONLOSS_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "CH_EXPENSE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "CH_REVENUE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "UNEARNEDREVENUE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "NOTINVOICEDRECEIVABLES_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "NOTINVOICEDREVENUE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "NOTINVOICEDRECEIPTS_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "CB_ASSET_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "CB_CASHTRANSFER_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "CB_DIFFERENCES_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "CB_EXPENSE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "CB_RECEIPT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "C_RECEIVABLE_SERVICES_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_INVENTORYCLEARING_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION ||--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_COSTADJUSTMENT_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_WIP_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_METHODCHANGEVARIANCE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_USAGEVARIANCE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_RATEVARIANCE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_MIXVARIANCE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_FLOORSTOCK_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_COSTOFPRODUCTION_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_LABOR_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_BURDEN_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_OUTSIDEPROCESSING_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_OVERHEAD_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_SCRAP_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_AVERAGECOSTVARIANCE_ACCT"
  ADEMPIERE__C_VALIDCOMBINATION |o--o{ ADEMPIERE__C_ACCTSCHEMA_DEFAULT : "P_LANDEDCOSTCLEARING_ACCT"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_BPARTNER : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_BPARTNER : "AD_ORG_ID"
  ADEMPIERE__AD_LANGUAGE |o--o{ ADEMPIERE__C_BPARTNER : "AD_LANGUAGE"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_BPARTNER : "SALESREP_ID"
  ADEMPIERE__AD_PRINTFORMAT |o--o{ ADEMPIERE__C_BPARTNER : "INVOICE_PRINTFORMAT_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_BPARTNER : "AD_ORGBP_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_BPARTNER_LOCATION : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_BPARTNER_LOCATION : "AD_ORG_ID"
  ADEMPIERE__C_BPARTNER ||--o{ ADEMPIERE__C_BPARTNER_LOCATION : "C_BPARTNER_ID"
  ADEMPIERE__C_LOCATION |o--o{ ADEMPIERE__C_BPARTNER_LOCATION : "C_LOCATION_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_CHARGE : "C_BPARTNER_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_CURRENCY : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_CURRENCY : "AD_ORG_ID"
  ADEMPIERE__AD_PRINTFORMAT |o--o{ ADEMPIERE__C_DOCTYPE : "AD_PRINTFORMAT_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_ELEMENTVALUE : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_ELEMENTVALUE : "AD_ORG_ID"
  ADEMPIERE__C_CURRENCY |o--o{ ADEMPIERE__C_ELEMENTVALUE : "C_CURRENCY_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_INVOICE : "AD_ORG_ID"
  ADEMPIERE__C_DOCTYPE ||--o{ ADEMPIERE__C_INVOICE : "C_DOCTYPE_ID"
  ADEMPIERE__C_DOCTYPE ||--o{ ADEMPIERE__C_INVOICE : "C_DOCTYPETARGET_ID"
  ADEMPIERE__C_ORDER |o--o{ ADEMPIERE__C_INVOICE : "C_ORDER_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_INVOICE : "SALESREP_ID"
  ADEMPIERE__C_BPARTNER ||--o{ ADEMPIERE__C_INVOICE : "C_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION ||--o{ ADEMPIERE__C_INVOICE : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE__C_CURRENCY ||--o{ ADEMPIERE__C_INVOICE : "C_CURRENCY_ID"
  ADEMPIERE__C_CHARGE |o--o{ ADEMPIERE__C_INVOICE : "C_CHARGE_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__C_INVOICE : "C_CAMPAIGN_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__C_INVOICE : "C_PROJECT_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__C_INVOICE : "C_ACTIVITY_ID"
  ADEMPIERE__C_PAYMENT |o--o{ ADEMPIERE__C_INVOICE : "C_PAYMENT_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_INVOICE : "AD_USER_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_INVOICE : "AD_ORGTRX_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_INVOICE : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_INVOICE : "USER2_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_INVOICELINE : "AD_ORG_ID"
  ADEMPIERE__C_INVOICE ||--o{ ADEMPIERE__C_INVOICELINE : "C_INVOICE_ID"
  ADEMPIERE__C_ORDERLINE |o--o{ ADEMPIERE__C_INVOICELINE : "C_ORDERLINE_ID"
  ADEMPIERE__M_INOUTLINE |o--o{ ADEMPIERE__C_INVOICELINE : "M_INOUTLINE_ID"
  ADEMPIERE__M_PRODUCT |o--o{ ADEMPIERE__C_INVOICELINE : "M_PRODUCT_ID"
  ADEMPIERE__C_CHARGE |o--o{ ADEMPIERE__C_INVOICELINE : "C_CHARGE_ID"
  ADEMPIERE__C_UOM |o--o{ ADEMPIERE__C_INVOICELINE : "C_UOM_ID"
  ADEMPIERE__A_ASSET |o--o{ ADEMPIERE__C_INVOICELINE : "A_ASSET_ID"
  ADEMPIERE__M_ATTRIBUTESETINSTANCE |o--o{ ADEMPIERE__C_INVOICELINE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__C_INVOICELINE : "C_PROJECT_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__C_INVOICELINE : "C_CAMPAIGN_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__C_INVOICELINE : "C_ACTIVITY_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_INVOICELINE : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_INVOICELINE : "USER2_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_INVOICELINE : "AD_ORGTRX_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_LOCATION : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_LOCATION : "AD_ORG_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_ORDER : "AD_ORG_ID"
  ADEMPIERE__C_DOCTYPE ||--o{ ADEMPIERE__C_ORDER : "C_DOCTYPE_ID"
  ADEMPIERE__C_DOCTYPE ||--o{ ADEMPIERE__C_ORDER : "C_DOCTYPETARGET_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_ORDER : "SALESREP_ID"
  ADEMPIERE__C_BPARTNER ||--o{ ADEMPIERE__C_ORDER : "C_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION ||--o{ ADEMPIERE__C_ORDER : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE__C_CURRENCY ||--o{ ADEMPIERE__C_ORDER : "C_CURRENCY_ID"
  ADEMPIERE__C_CHARGE |o--o{ ADEMPIERE__C_ORDER : "C_CHARGE_ID"
  ADEMPIERE__M_WAREHOUSE ||--o{ ADEMPIERE__C_ORDER : "M_WAREHOUSE_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__C_ORDER : "C_CAMPAIGN_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__C_ORDER : "C_PROJECT_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__C_ORDER : "C_ACTIVITY_ID"
  ADEMPIERE__C_PAYMENT |o--o{ ADEMPIERE__C_ORDER : "C_PAYMENT_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_ORDER : "AD_USER_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_ORDER : "AD_ORGTRX_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_ORDER : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_ORDER : "USER2_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_ORDER : "BILL_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__C_ORDER : "BILL_LOCATION_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_ORDER : "BILL_USER_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_ORDER : "PAY_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__C_ORDER : "PAY_LOCATION_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_ORDER : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__C_ORDER : "DROPSHIP_LOCATION_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_ORDER : "DROPSHIP_USER_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_ORDERLINE : "AD_ORG_ID"
  ADEMPIERE__C_ORDER ||--o{ ADEMPIERE__C_ORDERLINE : "C_ORDER_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_ORDERLINE : "C_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__C_ORDERLINE : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE__M_PRODUCT |o--o{ ADEMPIERE__C_ORDERLINE : "M_PRODUCT_ID"
  ADEMPIERE__M_WAREHOUSE ||--o{ ADEMPIERE__C_ORDERLINE : "M_WAREHOUSE_ID"
  ADEMPIERE__C_UOM ||--o{ ADEMPIERE__C_ORDERLINE : "C_UOM_ID"
  ADEMPIERE__C_CURRENCY ||--o{ ADEMPIERE__C_ORDERLINE : "C_CURRENCY_ID"
  ADEMPIERE__C_CHARGE |o--o{ ADEMPIERE__C_ORDERLINE : "C_CHARGE_ID"
  ADEMPIERE__M_ATTRIBUTESETINSTANCE |o--o{ ADEMPIERE__C_ORDERLINE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__C_ORDERLINE : "C_PROJECT_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__C_ORDERLINE : "C_CAMPAIGN_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__C_ORDERLINE : "C_ACTIVITY_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_ORDERLINE : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_ORDERLINE : "USER2_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_ORDERLINE : "AD_ORGTRX_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_PAYMENT : "AD_ORG_ID"
  ADEMPIERE__C_DOCTYPE ||--o{ ADEMPIERE__C_PAYMENT : "C_DOCTYPE_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_PAYMENT : "C_BPARTNER_ID"
  ADEMPIERE__C_INVOICE |o--o{ ADEMPIERE__C_PAYMENT : "C_INVOICE_ID"
  ADEMPIERE__C_CURRENCY ||--o{ ADEMPIERE__C_PAYMENT : "C_CURRENCY_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__C_PAYMENT : "C_PROJECT_ID"
  ADEMPIERE__C_CHARGE |o--o{ ADEMPIERE__C_PAYMENT : "C_CHARGE_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_PAYMENT : "AD_ORGTRX_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__C_PAYMENT : "C_CAMPAIGN_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__C_PAYMENT : "C_ACTIVITY_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_PAYMENT : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_PAYMENT : "USER2_ID"
  ADEMPIERE__C_ORDER |o--o{ ADEMPIERE__C_PAYMENT : "C_ORDER_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_PROJECT : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_PROJECT : "AD_ORG_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_PROJECT : "AD_USER_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_PROJECT : "C_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__C_PROJECT : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE__C_CURRENCY ||--o{ ADEMPIERE__C_PROJECT : "C_CURRENCY_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__C_PROJECT : "C_CAMPAIGN_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__C_PROJECT : "SALESREP_ID"
  ADEMPIERE__M_WAREHOUSE |o--o{ ADEMPIERE__C_PROJECT : "M_WAREHOUSE_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_PROJECT : "C_BPARTNERSR_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_PROJECT : "AD_ORGTRX_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__C_PROJECT : "C_ACTIVITY_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_UOM : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_UOM : "AD_ORG_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__C_VALIDCOMBINATION : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__C_VALIDCOMBINATION : "AD_ORG_ID"
  ADEMPIERE__C_ACCTSCHEMA ||--o{ ADEMPIERE__C_VALIDCOMBINATION : "C_ACCTSCHEMA_ID"
  ADEMPIERE__C_ELEMENTVALUE ||--o{ ADEMPIERE__C_VALIDCOMBINATION : "ACCOUNT_ID"
  ADEMPIERE__M_PRODUCT |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "M_PRODUCT_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "C_BPARTNER_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "AD_ORGTRX_ID"
  ADEMPIERE__C_LOCATION |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "C_LOCFROM_ID"
  ADEMPIERE__C_LOCATION |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "C_LOCTO_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "C_PROJECT_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "C_CAMPAIGN_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "C_ACTIVITY_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__C_VALIDCOMBINATION : "USER2_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__M_INOUT : "AD_ORG_ID"
  ADEMPIERE__C_DOCTYPE ||--o{ ADEMPIERE__M_INOUT : "C_DOCTYPE_ID"
  ADEMPIERE__C_ORDER |o--o{ ADEMPIERE__M_INOUT : "C_ORDER_ID"
  ADEMPIERE__C_BPARTNER ||--o{ ADEMPIERE__M_INOUT : "C_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION ||--o{ ADEMPIERE__M_INOUT : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE__M_WAREHOUSE ||--o{ ADEMPIERE__M_INOUT : "M_WAREHOUSE_ID"
  ADEMPIERE__C_CHARGE |o--o{ ADEMPIERE__M_INOUT : "C_CHARGE_ID"
  ADEMPIERE__C_INVOICE |o--o{ ADEMPIERE__M_INOUT : "C_INVOICE_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__M_INOUT : "AD_USER_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__M_INOUT : "SALESREP_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__M_INOUT : "AD_ORGTRX_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__M_INOUT : "C_PROJECT_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__M_INOUT : "C_CAMPAIGN_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__M_INOUT : "C_ACTIVITY_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__M_INOUT : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__M_INOUT : "USER2_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__M_INOUT : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__M_INOUT : "DROPSHIP_LOCATION_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__M_INOUT : "DROPSHIP_USER_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__M_INOUT : "RETURNBPARTNER_ID"
  ADEMPIERE__C_BPARTNER_LOCATION |o--o{ ADEMPIERE__M_INOUT : "RETURNLOCATION_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__M_INOUT : "RETURNUSER_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__M_INOUTLINE : "AD_ORG_ID"
  ADEMPIERE__M_INOUT ||--o{ ADEMPIERE__M_INOUTLINE : "M_INOUT_ID"
  ADEMPIERE__C_ORDERLINE |o--o{ ADEMPIERE__M_INOUTLINE : "C_ORDERLINE_ID"
  ADEMPIERE__M_PRODUCT |o--o{ ADEMPIERE__M_INOUTLINE : "M_PRODUCT_ID"
  ADEMPIERE__C_UOM ||--o{ ADEMPIERE__M_INOUTLINE : "C_UOM_ID"
  ADEMPIERE__M_ATTRIBUTESETINSTANCE |o--o{ ADEMPIERE__M_INOUTLINE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE__C_CHARGE |o--o{ ADEMPIERE__M_INOUTLINE : "C_CHARGE_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__M_INOUTLINE : "C_PROJECT_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__M_INOUTLINE : "C_CAMPAIGN_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__M_INOUTLINE : "C_ACTIVITY_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__M_INOUTLINE : "USER1_ID"
  ADEMPIERE__C_ELEMENTVALUE |o--o{ ADEMPIERE__M_INOUTLINE : "USER2_ID"
  ADEMPIERE__AD_ORG |o--o{ ADEMPIERE__M_INOUTLINE : "AD_ORGTRX_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__M_PRODUCT : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__M_PRODUCT : "AD_ORG_ID"
  ADEMPIERE__C_UOM ||--o{ ADEMPIERE__M_PRODUCT : "C_UOM_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__M_PRODUCT : "SALESREP_ID"
  ADEMPIERE__M_ATTRIBUTESETINSTANCE |o--o{ ADEMPIERE__M_PRODUCT : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE__AD_CLIENT ||--o{ ADEMPIERE__M_WAREHOUSE : "AD_CLIENT_ID"
  ADEMPIERE__AD_ORG ||--o{ ADEMPIERE__M_WAREHOUSE : "AD_ORG_ID"
  ADEMPIERE__C_LOCATION ||--o{ ADEMPIERE__M_WAREHOUSE : "C_LOCATION_ID"
  ADEMPIERE__AD_USER ||--o{ ADEMPIERE__R_REQUEST : "SALESREP_ID"
  ADEMPIERE__AD_ROLE |o--o{ ADEMPIERE__R_REQUEST : "AD_ROLE_ID"
  ADEMPIERE__C_BPARTNER |o--o{ ADEMPIERE__R_REQUEST : "C_BPARTNER_ID"
  ADEMPIERE__AD_USER |o--o{ ADEMPIERE__R_REQUEST : "AD_USER_ID"
  ADEMPIERE__C_CAMPAIGN |o--o{ ADEMPIERE__R_REQUEST : "C_CAMPAIGN_ID"
  ADEMPIERE__C_ORDER |o--o{ ADEMPIERE__R_REQUEST : "C_ORDER_ID"
  ADEMPIERE__C_INVOICE |o--o{ ADEMPIERE__R_REQUEST : "C_INVOICE_ID"
  ADEMPIERE__C_PAYMENT |o--o{ ADEMPIERE__R_REQUEST : "C_PAYMENT_ID"
  ADEMPIERE__M_PRODUCT |o--o{ ADEMPIERE__R_REQUEST : "M_PRODUCT_ID"
  ADEMPIERE__C_PROJECT |o--o{ ADEMPIERE__R_REQUEST : "C_PROJECT_ID"
  ADEMPIERE__A_ASSET |o--o{ ADEMPIERE__R_REQUEST : "A_ASSET_ID"
  ADEMPIERE__M_INOUT |o--o{ ADEMPIERE__R_REQUEST : "M_INOUT_ID"
  ADEMPIERE__AD_TABLE |o--o{ ADEMPIERE__R_REQUEST : "AD_TABLE_ID"
  ADEMPIERE__M_PRODUCT |o--o{ ADEMPIERE__R_REQUEST : "M_PRODUCTSPENT_ID"
  ADEMPIERE__C_ACTIVITY |o--o{ ADEMPIERE__R_REQUEST : "C_ACTIVITY_ID"
  ADEMPIERE__C_INVOICE |o--o{ ADEMPIERE__R_REQUEST : "C_INVOICEREQUEST_ID"
```

809 more model(s) are not drawn (the best connected are).

## Gold

```mermaid
erDiagram
  gold__category_region_sales {
    timestamp month PK "month of c_order.dateordered via c_orderline.c_order_id — `C_ORDER.DATEORDERED` "
    text product_category PK "m_product_category.name via c_orderline.m_product_id, m_product.m_product_catego"
    text region PK "c_region.name via c_orderline.c_bpartner_location_id, c_location.c_region_id — c"
    number sales "sum of c_orderline.linenetamt — sum over `C_ORDERLINE.LINENETAMT`"
  }
  gold__invoices_by_month {
    identifier month PK "month of c_invoice.dateinvoiced — `C_INVOICE.DATEINVOICED` truncated to the mont"
    amount invoiced "sum of c_invoice.grandtotal — sum over `C_INVOICE.GRANDTOTAL`"
    other invoices "count of c_invoice — count of the rows of `C_INVOICE`"
  }
  gold__orders_per_customer {
    timestamp month PK "month of C_ORDER.CREATED — `C_ORDER.CREATED` truncated to the month"
    text customer PK "c_bpartner.name via c_order.c_bpartner_id — column `C_BPARTNER.NAME`, joined via"
    other count_of_c_order_id "count of c_order — count of the rows of `C_ORDER`"
  }
  gold__sales_by_month {
    timestamp month PK "month of c_order.dateordered — `C_ORDER.DATEORDERED` truncated to the month"
    text customer PK "c_bpartner.name via c_order.c_bpartner_id — column `C_BPARTNER.NAME`, joined via"
    amount total "sum of c_order.grandtotal — sum over `C_ORDER.GRANDTOTAL`"
    other orders "count of c_order — count of the rows of `C_ORDER`"
  }
```

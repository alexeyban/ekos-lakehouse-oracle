---
title: "Area C"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8aeef8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area C

198 table(s), 197 in scope.

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ACCTSCHEMA ||--o{ C_VALIDCOMBINATION : ""
  C_ACTIVITY ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ACTIVITY ||--o{ C_CASHPLANLINE : ""
  C_ACTIVITY ||--o{ C_INVOICE : ""
  C_ACTIVITY ||--o{ C_INVOICEBATCHLINE : ""
  C_ACTIVITY ||--o{ C_INVOICELINE : ""
  C_ACTIVITY ||--o{ C_ORDER : ""
  C_ACTIVITY ||--o{ C_ORDERLINE : ""
  C_ACTIVITY ||--o{ C_PAYMENT : ""
  C_ACTIVITY ||--o{ C_PAYMENTTRANSACTION : ""
  C_ACTIVITY ||--o{ C_PROJECT : ""
  C_ACTIVITY ||--o{ C_VALIDCOMBINATION : ""
  C_BANKACCOUNT ||--o{ C_BANKTRANSFER : ""
  C_BANKACCOUNT ||--o{ C_CASHLINE : ""
  C_BANKACCOUNT ||--o{ C_ELEMENTVALUE : ""
  C_BANKACCOUNT ||--o{ C_PAYMENT : ""
  C_BANKACCOUNT ||--o{ C_PAYMENTTRANSACTION : ""
  C_BANKTRANSFER ||--o{ C_ALLOCATIONLINE : ""
  C_BANKTRANSFER ||--o{ C_PAYMENT : ""
  C_BPARTNER ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_BPARTNER ||--o{ C_ALLOCATIONLINE : ""
  C_BPARTNER ||--o{ C_BANKSTATEMENTLINE : ""
  C_BPARTNER ||--o{ C_BANKTRANSFER : ""
  C_BPARTNER ||--o{ C_BPARTNER : ""
  C_BPARTNER ||--o{ C_BPARTNER_LOCATION : ""
  C_BPARTNER ||--o{ C_CASHPLANLINE : ""
  C_BPARTNER ||--o{ C_CHARGE : ""
  C_BPARTNER ||--o{ C_INVOICE : ""
  C_BPARTNER ||--o{ C_INVOICEBATCHLINE : ""
  C_BPARTNER ||--o{ C_ORDER : ""
  C_BPARTNER ||--o{ C_ORDERLINE : ""
  C_BPARTNER ||--o{ C_PAYMENT : ""
  C_BPARTNER ||--o{ C_PAYMENTTRANSACTION : ""
  C_BPARTNER ||--o{ C_PROJECT : ""
  C_BPARTNER ||--o{ C_VALIDCOMBINATION : ""
  C_BPARTNER_LOCATION ||--o{ C_INVOICE : ""
  C_BPARTNER_LOCATION ||--o{ C_INVOICEBATCHLINE : ""
  C_BPARTNER_LOCATION ||--o{ C_ORDER : ""
  C_BPARTNER_LOCATION ||--o{ C_ORDERLINE : ""
  C_BPARTNER_LOCATION ||--o{ C_PROJECT : ""
  C_CAMPAIGN ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_CAMPAIGN ||--o{ C_CASHPLANLINE : ""
  C_CAMPAIGN ||--o{ C_INVOICE : ""
  C_CAMPAIGN ||--o{ C_INVOICELINE : ""
  C_CAMPAIGN ||--o{ C_ORDER : ""
  C_CAMPAIGN ||--o{ C_ORDERLINE : ""
  C_CAMPAIGN ||--o{ C_PAYMENT : ""
  C_CAMPAIGN ||--o{ C_PAYMENTTRANSACTION : ""
  C_CAMPAIGN ||--o{ C_PROJECT : ""
  C_CAMPAIGN ||--o{ C_VALIDCOMBINATION : ""
  C_CASHLINE ||--o{ C_ALLOCATIONLINE : ""
  C_CASHLINE ||--o{ C_INVOICE : ""
  C_CASHLINE ||--o{ C_ORDER : ""
  C_CASHPLANLINE ||--o{ C_INVOICE : ""
  C_CASHPLANLINE ||--o{ C_ORDER : ""
  C_CHARGE ||--o{ C_ALLOCATIONLINE : ""
  C_CHARGE ||--o{ C_BANKSTATEMENTLINE : ""
  C_CHARGE ||--o{ C_BANKTRANSFER : ""
  C_CHARGE ||--o{ C_CASHLINE : ""
  C_CHARGE ||--o{ C_CASHPLANLINE : ""
  C_CHARGE ||--o{ C_INVOICE : ""
  C_CHARGE ||--o{ C_INVOICEBATCHLINE : ""
  C_CHARGE ||--o{ C_INVOICELINE : ""
  C_CHARGE ||--o{ C_ORDER : ""
  C_CHARGE ||--o{ C_ORDERLINE : ""
  C_CHARGE ||--o{ C_PAYMENT : ""
  C_CHARGE ||--o{ C_PAYMENTTRANSACTION : ""
  C_COUNTRY ||--o{ C_COUNTRY : ""
  C_COUNTRY ||--o{ C_LOCATION : ""
  C_COUNTRY ||--o{ C_TAX : ""
  C_CURRENCY ||--o{ C_ACCTSCHEMA : ""
  C_CURRENCY ||--o{ C_BANKACCOUNT : ""
  C_CURRENCY ||--o{ C_BANKSTATEMENTLINE : ""
  C_CURRENCY ||--o{ C_BANKTRANSFER : ""
  C_CURRENCY ||--o{ C_CASHLINE : ""
  C_CURRENCY ||--o{ C_COUNTRY : ""
  C_CURRENCY ||--o{ C_ELEMENTVALUE : ""
  C_CURRENCY ||--o{ C_INVOICE : ""
  C_CURRENCY ||--o{ C_ORDER : ""
  C_CURRENCY ||--o{ C_ORDERLINE : ""
  C_CURRENCY ||--o{ C_PAYMENT : ""
  C_CURRENCY ||--o{ C_PAYMENTTRANSACTION : ""
  C_CURRENCY ||--o{ C_PROJECT : ""
  C_DOCTYPE ||--o{ C_DOCTYPE : ""
  C_DOCTYPE ||--o{ C_INVOICE : ""
  C_DOCTYPE ||--o{ C_INVOICEBATCHLINE : ""
  C_DOCTYPE ||--o{ C_ORDER : ""
  C_DOCTYPE ||--o{ C_PAYMENT : ""
  C_ELEMENTVALUE ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_ELEMENTVALUE ||--o{ C_CASHPLANLINE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICEBATCHLINE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICELINE : ""
  C_ELEMENTVALUE ||--o{ C_ORDER : ""
  C_ELEMENTVALUE ||--o{ C_ORDERLINE : ""
  C_ELEMENTVALUE ||--o{ C_PAYMENT : ""
  C_ELEMENTVALUE ||--o{ C_PAYMENTTRANSACTION : ""
  C_ELEMENTVALUE ||--o{ C_VALIDCOMBINATION : ""
  C_INVOICE ||--o{ C_ALLOCATIONLINE : ""
  C_INVOICE ||--o{ C_BANKSTATEMENTLINE : ""
  C_INVOICE ||--o{ C_CASHLINE : ""
  C_INVOICE ||--o{ C_INVOICE : ""
  C_INVOICE ||--o{ C_INVOICEBATCHLINE : ""
  C_INVOICE ||--o{ C_INVOICELINE : ""
  C_INVOICE ||--o{ C_PAYMENT : ""
  C_INVOICE ||--o{ C_PAYMENTTRANSACTION : ""
  C_INVOICELINE ||--o{ C_INVOICEBATCHLINE : ""
  C_INVOICELINE ||--o{ C_INVOICELINE : ""
  C_LOCATION ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_LOCATION ||--o{ C_BPARTNER_LOCATION : ""
  C_LOCATION ||--o{ C_VALIDCOMBINATION : ""
  C_ORDER ||--o{ C_ALLOCATIONLINE : ""
  C_ORDER ||--o{ C_INVOICE : ""
  C_ORDER ||--o{ C_ORDER : ""
  C_ORDER ||--o{ C_ORDERLINE : ""
  C_ORDER ||--o{ C_PAYMENT : ""
  C_ORDER ||--o{ C_PAYMENTTRANSACTION : ""
  C_ORDER ||--o{ C_PROJECTPHASE : ""
  C_ORDERLINE ||--o{ C_INVOICELINE : ""
  C_ORDERLINE ||--o{ C_ORDERLINE : ""
  C_PAYMENT ||--o{ C_ALLOCATIONLINE : ""
  C_PAYMENT ||--o{ C_BANKSTATEMENTLINE : ""
  C_PAYMENT ||--o{ C_CASHLINE : ""
  C_PAYMENT ||--o{ C_INVOICE : ""
  C_PAYMENT ||--o{ C_ORDER : ""
  C_PAYMENT ||--o{ C_PAYMENT : ""
  C_PAYMENT ||--o{ C_PAYMENTTRANSACTION : ""
  C_PAYMENTTERM ||--o{ C_BPARTNER : ""
  C_PAYMENTTERM ||--o{ C_INVOICE : ""
  C_PAYMENTTERM ||--o{ C_ORDER : ""
  C_PAYMENTTERM ||--o{ C_PROJECT : ""
  C_PAYMENTTRANSACTION ||--o{ C_PAYMENTTRANSACTION : ""
  C_PROJECT ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_PROJECT ||--o{ C_CASHPLANLINE : ""
  C_PROJECT ||--o{ C_INVOICE : ""
  C_PROJECT ||--o{ C_INVOICEBATCHLINE : ""
  C_PROJECT ||--o{ C_INVOICELINE : ""
  C_PROJECT ||--o{ C_ORDER : ""
  C_PROJECT ||--o{ C_ORDERLINE : ""
  C_PROJECT ||--o{ C_PAYMENT : ""
  C_PROJECT ||--o{ C_PAYMENTTRANSACTION : ""
  C_PROJECT ||--o{ C_PROJECTPHASE : ""
  C_PROJECT ||--o{ C_VALIDCOMBINATION : ""
  C_PROJECTPHASE ||--o{ C_CASHPLANLINE : ""
  C_PROJECTPHASE ||--o{ C_INVOICELINE : ""
  C_PROJECTPHASE ||--o{ C_ORDERLINE : ""
  C_TAX ||--o{ C_INVOICEBATCHLINE : ""
  C_TAX ||--o{ C_INVOICELINE : ""
  C_TAX ||--o{ C_ORDERLINE : ""
  C_TAX ||--o{ C_TAX : ""
```

The diagram shows the 30 most connected tables; 167 more are listed below.

| table | class | scope | rows | description |
|---|---|---|---|---|
| [C_1099BOX](../../../source/data-model/c/c_1099box.md) | business | in |  |  |
| [C_ACCTPROCESSOR](../../../source/data-model/c/c_acctprocessor.md) | business | in |  |  |
| `C_ACCTPROCESSORLOG` | log | out |  |  |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | business | in |  |  |
| [C_ACCTSCHEMA_DEFAULT](../../../source/data-model/c/c_acctschema_default.md) | business | in |  |  |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | business | in |  |  |
| [C_ACCTSCHEMA_GL](../../../source/data-model/c/c_acctschema_gl.md) | business | in |  |  |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | business | in |  |  |
| [C_ACTIVITY_TRL](../../../source/data-model/c/c_activity_trl.md) | translation | in |  |  |
| [C_ADDRESSTRANSACTION](../../../source/data-model/c/c_addresstransaction.md) | business | in |  |  |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | business | in |  |  |
| [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) | business | in |  |  |
| [C_ALLOCATIONHDR](../../../source/data-model/c/c_allocationhdr.md) | business | in |  |  |
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | business | in |  |  |
| [C_BANK](../../../source/data-model/c/c_bank.md) | business | in |  |  |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | business | in |  |  |
| [C_BANKACCOUNTDOC](../../../source/data-model/c/c_bankaccountdoc.md) | business | in |  |  |
| [C_BANKACCOUNT_ACCT](../../../source/data-model/c/c_bankaccount_acct.md) | business | in |  |  |
| [C_BANKACCOUNT_PROCESSOR](../../../source/data-model/c/c_bankaccount_processor.md) | business | in |  |  |
| [C_BANKSTATEMENT](../../../source/data-model/c/c_bankstatement.md) | business | in |  |  |
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | business | in |  |  |
| [C_BANKSTATEMENTLOADER](../../../source/data-model/c/c_bankstatementloader.md) | business | in |  |  |
| [C_BANKSTATEMENTMATCHER](../../../source/data-model/c/c_bankstatementmatcher.md) | business | in |  |  |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | business | in |  |  |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | business | in |  |  |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | business | in |  |  |
| [C_BPARTNER_PRODUCT](../../../source/data-model/c/c_bpartner_product.md) | business | in |  |  |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | business | in |  |  |
| [C_BP_CUSTOMER_ACCT](../../../source/data-model/c/c_bp_customer_acct.md) | business | in |  |  |
| [C_BP_EDI](../../../source/data-model/c/c_bp_edi.md) | business | in |  |  |
| [C_BP_EMPLOYEE_ACCT](../../../source/data-model/c/c_bp_employee_acct.md) | business | in |  |  |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | business | in |  |  |
| [C_BP_GROUP_ACCT](../../../source/data-model/c/c_bp_group_acct.md) | business | in |  |  |
| [C_BP_RELATION](../../../source/data-model/c/c_bp_relation.md) | business | in |  |  |
| [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) | business | in |  |  |
| [C_BP_VENDOR_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) | business | in |  |  |
| [C_BP_WITHHOLDING](../../../source/data-model/c/c_bp_withholding.md) | business | in |  |  |
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | business | in |  |  |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | business | in |  |  |
| [C_CAMPAIGN_TRL](../../../source/data-model/c/c_campaign_trl.md) | translation | in |  |  |
| [C_CASH](../../../source/data-model/c/c_cash.md) | business | in |  |  |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | business | in |  |  |
| [C_CASHBOOK_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | business | in |  |  |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | business | in |  |  |
| [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | business | in |  |  |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | business | in |  |  |
| [C_CHANNEL](../../../source/data-model/c/c_channel.md) | business | in |  |  |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | business | in |  |  |
| [C_CHARGETYPE](../../../source/data-model/c/c_chargetype.md) | business | in |  |  |
| [C_CHARGETYPE_DOCTYPE](../../../source/data-model/c/c_chargetype_doctype.md) | business | in |  |  |
| [C_CHARGE_ACCT](../../../source/data-model/c/c_charge_acct.md) | business | in |  |  |
| [C_CHARGE_TRL](../../../source/data-model/c/c_charge_trl.md) | translation | in |  |  |
| [C_CITY](../../../source/data-model/c/c_city.md) | business | in |  |  |
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | business | in |  |  |
| [C_COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) | business | in |  |  |
| [C_COMMISSIONDETAIL](../../../source/data-model/c/c_commissiondetail.md) | business | in |  |  |
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | business | in |  |  |
| [C_COMMISSIONRUN](../../../source/data-model/c/c_commissionrun.md) | business | in |  |  |
| [C_CONTACTACTIVITY](../../../source/data-model/c/c_contactactivity.md) | business | in |  |  |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | business | in |  |  |
| [C_CONVERSION_RATE](../../../source/data-model/c/c_conversion_rate.md) | business | in |  |  |
| [C_COSTCENTER](../../../source/data-model/c/c_costcenter.md) | unclassified | in |  |  |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | business | in |  |  |
| [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) | business | in |  |  |
| [C_COUNTRYGROUPCOUNTRY](../../../source/data-model/c/c_countrygroupcountry.md) | business | in |  |  |
| [C_COUNTRYGROUP_TRL](../../../source/data-model/c/c_countrygroup_trl.md) | translation | in |  |  |
| [C_COUNTRY_TRL](../../../source/data-model/c/c_country_trl.md) | translation | in |  |  |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | business | in |  |  |
| [C_CURRENCY_ACCT](../../../source/data-model/c/c_currency_acct.md) | business | in |  |  |
| [C_CURRENCY_TRL](../../../source/data-model/c/c_currency_trl.md) | translation | in |  |  |
| [C_CYCLE](../../../source/data-model/c/c_cycle.md) | business | in |  |  |
| [C_CYCLEPHASE](../../../source/data-model/c/c_cyclephase.md) | business | in |  |  |
| [C_CYCLESTEP](../../../source/data-model/c/c_cyclestep.md) | business | in |  |  |
| [C_DEPARTMENT](../../../source/data-model/c/c_department.md) | unclassified | in |  |  |
| [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) | business | in |  |  |
| [C_DEPOSITBATCHLINE](../../../source/data-model/c/c_depositbatchline.md) | business | in |  |  |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | business | in |  |  |
| [C_DOCBASEGROUPLINE](../../../source/data-model/c/c_docbasegroupline.md) | business | in |  |  |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | business | in |  |  |
| [C_DOCTYPECOUNTER](../../../source/data-model/c/c_doctypecounter.md) | business | in |  |  |
| [C_DOCTYPE_TRL](../../../source/data-model/c/c_doctype_trl.md) | translation | in |  |  |
| [C_DUNNING](../../../source/data-model/c/c_dunning.md) | business | in |  |  |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | business | in |  |  |
| [C_DUNNINGLEVEL_TRL](../../../source/data-model/c/c_dunninglevel_trl.md) | translation | in |  |  |
| [C_DUNNINGRUN](../../../source/data-model/c/c_dunningrun.md) | business | in |  |  |
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | business | in |  |  |
| [C_DUNNINGRUNLINE](../../../source/data-model/c/c_dunningrunline.md) | business | in |  |  |
| [C_ELEMENT](../../../source/data-model/c/c_element.md) | business | in |  |  |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | business | in |  |  |
| [C_ELEMENTVALUE_TRL](../../../source/data-model/c/c_elementvalue_trl.md) | translation | in |  |  |
| [C_GREETING](../../../source/data-model/c/c_greeting.md) | business | in |  |  |
| [C_GREETING_TRL](../../../source/data-model/c/c_greeting_trl.md) | translation | in |  |  |
| [C_INTERORG_ACCT](../../../source/data-model/c/c_interorg_acct.md) | business | in |  |  |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | business | in |  |  |
| [C_INVOICEBATCH](../../../source/data-model/c/c_invoicebatch.md) | business | in |  |  |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | business | in |  |  |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | business | in |  |  |
| [C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) | business | in |  |  |
| [C_INVOICESCHEDULE](../../../source/data-model/c/c_invoiceschedule.md) | business | in |  |  |
| [C_INVOICETAX](../../../source/data-model/c/c_invoicetax.md) | business | in |  |  |
| [C_JOB](../../../source/data-model/c/c_job.md) | business | in |  |  |
| [C_JOBASSIGNMENT](../../../source/data-model/c/c_jobassignment.md) | business | in |  |  |
| [C_JOBCATEGORY](../../../source/data-model/c/c_jobcategory.md) | business | in |  |  |
| [C_JOBREMUNERATION](../../../source/data-model/c/c_jobremuneration.md) | business | in |  |  |
| [C_LANDEDCOST](../../../source/data-model/c/c_landedcost.md) | business | in |  |  |
| [C_LANDEDCOSTALLOCATION](../../../source/data-model/c/c_landedcostallocation.md) | business | in |  |  |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | business | in |  |  |
| [C_NONBUSINESSDAY](../../../source/data-model/c/c_nonbusinessday.md) | business | in |  |  |
| [C_ONLINETRXHISTORY](../../../source/data-model/c/c_onlinetrxhistory.md) | business | in |  |  |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | business | in |  |  |
| [C_ORDER](../../../source/data-model/c/c_order.md) | business | in |  |  |
| [C_ORDERLANDEDCOST](../../../source/data-model/c/c_orderlandedcost.md) | business | in |  |  |
| [C_ORDERLANDEDCOSTALLOCATION](../../../source/data-model/c/c_orderlandedcostallocation.md) | business | in |  |  |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | business | in |  |  |
| [C_ORDERPAYSCHEDULE](../../../source/data-model/c/c_orderpayschedule.md) | business | in |  |  |
| [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) | business | in |  |  |
| [C_ORDERTAX](../../../source/data-model/c/c_ordertax.md) | business | in |  |  |
| [C_ORGASSIGNMENT](../../../source/data-model/c/c_orgassignment.md) | business | in |  |  |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | business | in |  |  |
| [C_PAYMENTALLOCATE](../../../source/data-model/c/c_paymentallocate.md) | business | in |  |  |
| [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) | business | in |  |  |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | business | in |  |  |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | business | in |  |  |
| [C_PAYMENTTERM_TRL](../../../source/data-model/c/c_paymentterm_trl.md) | translation | in |  |  |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | business | in |  |  |
| [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) | business | in |  |  |
| [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) | business | in |  |  |
| [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) | business | in |  |  |
| [C_PAYSELECTIONLINE](../../../source/data-model/c/c_payselectionline.md) | business | in |  |  |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | business | in |  |  |
| [C_PERIODCONTROL](../../../source/data-model/c/c_periodcontrol.md) | business | in |  |  |
| [C_PHASE](../../../source/data-model/c/c_phase.md) | business | in |  |  |
| [C_POS](../../../source/data-model/c/c_pos.md) | business | in |  |  |
| [C_POSKEY](../../../source/data-model/c/c_poskey.md) | business | in |  |  |
| [C_POSKEYLAYOUT](../../../source/data-model/c/c_poskeylayout.md) | business | in |  |  |
| [C_POSPAYMENT](../../../source/data-model/c/c_pospayment.md) | business | in |  |  |
| [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) | business | in |  |  |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | business | in |  |  |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | business | in |  |  |
| [C_PROJECTISSUEMA](../../../source/data-model/c/c_projectissuema.md) | business | in |  |  |
| [C_PROJECTLINE](../../../source/data-model/c/c_projectline.md) | business | in |  |  |
| [C_PROJECTPHASE](../../../source/data-model/c/c_projectphase.md) | business | in |  |  |
| [C_PROJECTTASK](../../../source/data-model/c/c_projecttask.md) | business | in |  |  |
| [C_PROJECTTYPE](../../../source/data-model/c/c_projecttype.md) | business | in |  |  |
| [C_PROJECT_ACCT](../../../source/data-model/c/c_project_acct.md) | business | in |  |  |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | business | in |  |  |
| [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) | business | in |  |  |
| [C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) | business | in |  |  |
| [C_REGION](../../../source/data-model/c/c_region.md) | business | in |  |  |
| [C_REGION_TRL](../../../source/data-model/c/c_region_trl.md) | translation | in |  |  |
| [C_REMUNERATION](../../../source/data-model/c/c_remuneration.md) | business | in |  |  |
| [C_REVENUERECOGNITION](../../../source/data-model/c/c_revenuerecognition.md) | business | in |  |  |
| [C_REVENUERECOGNITION_PLAN](../../../source/data-model/c/c_revenuerecognition_plan.md) | business | in |  |  |
| [C_REVENUERECOGNITION_RUN](../../../source/data-model/c/c_revenuerecognition_run.md) | business | in |  |  |
| [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) | business | in |  |  |
| [C_RFQ](../../../source/data-model/c/c_rfq.md) | business | in |  |  |
| [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) | business | in |  |  |
| [C_RFQLINEQTY](../../../source/data-model/c/c_rfqlineqty.md) | business | in |  |  |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | business | in |  |  |
| [C_RFQRESPONSELINE](../../../source/data-model/c/c_rfqresponseline.md) | business | in |  |  |
| [C_RFQRESPONSELINEQTY](../../../source/data-model/c/c_rfqresponselineqty.md) | business | in |  |  |
| [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) | business | in |  |  |
| [C_RFQ_TOPICSUBSCRIBER](../../../source/data-model/c/c_rfq_topicsubscriber.md) | business | in |  |  |
| [C_RFQ_TOPICSUBSCRIBERONLY](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | business | in |  |  |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | business | in |  |  |
| [C_SALESREGION_TRL](../../../source/data-model/c/c_salesregion_trl.md) | translation | in |  |  |
| [C_SALESSTAGE](../../../source/data-model/c/c_salesstage.md) | business | in |  |  |
| [C_SALESSTAGE_TRL](../../../source/data-model/c/c_salesstage_trl.md) | translation | in |  |  |
| [C_SERVICELEVEL](../../../source/data-model/c/c_servicelevel.md) | business | in |  |  |
| [C_SERVICELEVELLINE](../../../source/data-model/c/c_servicelevelline.md) | business | in |  |  |
| [C_SUBACCT](../../../source/data-model/c/c_subacct.md) | business | in |  |  |
| [C_SUBSCRIPTION](../../../source/data-model/c/c_subscription.md) | business | in |  |  |
| [C_SUBSCRIPTIONTYPE](../../../source/data-model/c/c_subscriptiontype.md) | business | in |  |  |
| [C_SUBSCRIPTION_DELIVERY](../../../source/data-model/c/c_subscription_delivery.md) | business | in |  |  |
| [C_TASK](../../../source/data-model/c/c_task.md) | business | in |  |  |
| [C_TAX](../../../source/data-model/c/c_tax.md) | business | in |  |  |
| [C_TAXBASE](../../../source/data-model/c/c_taxbase.md) | business | in |  |  |
| [C_TAXCATEGORY](../../../source/data-model/c/c_taxcategory.md) | business | in |  |  |
| [C_TAXCATEGORY_TRL](../../../source/data-model/c/c_taxcategory_trl.md) | translation | in |  |  |
| [C_TAXDECLARATION](../../../source/data-model/c/c_taxdeclaration.md) | business | in |  |  |
| [C_TAXDECLARATIONACCT](../../../source/data-model/c/c_taxdeclarationacct.md) | business | in |  |  |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | business | in |  |  |
| [C_TAXDEFINITION](../../../source/data-model/c/c_taxdefinition.md) | business | in |  |  |
| [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) | business | in |  |  |
| [C_TAXPOSTAL](../../../source/data-model/c/c_taxpostal.md) | business | in |  |  |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | business | in |  |  |
| [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) | business | in |  |  |
| [C_TAXTYPE](../../../source/data-model/c/c_taxtype.md) | business | in |  |  |
| [C_TAX_ACCT](../../../source/data-model/c/c_tax_acct.md) | business | in |  |  |
| [C_TAX_TRL](../../../source/data-model/c/c_tax_trl.md) | translation | in |  |  |
| [C_UOM](../../../source/data-model/c/c_uom.md) | business | in |  |  |
| [C_UOM_CONVERSION](../../../source/data-model/c/c_uom_conversion.md) | business | in |  |  |
| [C_UOM_TRL](../../../source/data-model/c/c_uom_trl.md) | translation | in |  |  |
| [C_USERREMUNERATION](../../../source/data-model/c/c_userremuneration.md) | business | in |  |  |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | business | in |  |  |
| [C_WITHHOLDING](../../../source/data-model/c/c_withholding.md) | business | in |  |  |
| [C_WITHHOLDING_ACCT](../../../source/data-model/c/c_withholding_acct.md) | business | in |  |  |
| [C_YEAR](../../../source/data-model/c/c_year.md) | business | in |  |  |

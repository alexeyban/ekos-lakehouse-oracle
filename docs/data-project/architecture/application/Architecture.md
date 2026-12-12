---
title: "architecture/application/Architecture.md"
order: 50
ekos_generated: true
doc_id: SA-C4-3
purpose: "The components of the platform and the application code, and their responsibilities."
owner: "Solution Architect"
status: generated
version: 2.5062d7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---
# Architecture

## Architecture Summary

_Executive Overview (RFC 0068 §14) — only fields EKOS can back with real compiled evidence are populated; fields the standard names but nothing here computes yet say so explicitly rather than being silently omitted or guessed at._

**Components:** 156487 compiled object(s) across 24 kind(s)

**Containers (crates):** 0

**Primary technologies:** PostgreSQL (1 dependent(s))

**Open questions:** 0

**Purpose:** _not yet computed — no real EKOS source for a project's stated purpose today (RFC 0068 §14)_

**Architecture style:** _not yet computed — requires reasoning EKOS doesn't perform yet_

**Major risks:** 'Env' has 1476 real compiled dependent(s); 'KeyNamePair' has 1402 real compiled dependent(s); 'DB' has 705 real compiled dependent(s); 'Util' has 619 real compiled dependent(s); 'CLogger' has 614 real compiled dependent(s); 'Msg' has 585 real compiled dependent(s); 'AdempiereException' has 295 real compiled dependent(s); 'DisplayType' has 254 real compiled dependent(s); 'MProcessPara' has 246 real compiled dependent(s); 'MSysConfig' has 192 real compiled dependent(s); 'MTable' has 191 real compiled dependent(s); 'ZKUpdateUtil' has 191 real compiled dependent(s); 'PO' has 188 real compiled dependent(s); 'Query' has 182 real compiled dependent(s); 'ImmutablePOSupport' has 154 real compiled dependent(s); 'AbstractTestCase' has 150 real compiled dependent(s); 'GridTab' has 149 real compiled dependent(s); 'GridField' has 147 real compiled dependent(s); 'ProcessInfo' has 138 real compiled dependent(s); 'MColumn' has 135 real compiled dependent(s); 'MRole' has 131 real compiled dependent(s); 'Trx' has 130 real compiled dependent(s); 'ThemeManager' has 129 real compiled dependent(s); 'SessionManager' has 128 real compiled dependent(s); 'MProduct' has 124 real compiled dependent(s); 'Label' has 122 real compiled dependent(s); 'TimeUtil' has 119 real compiled dependent(s); 'LayoutUtils' has 117 real compiled dependent(s); 'Window' has 116 real compiled dependent(s); 'DocAction' has 114 real compiled dependent(s); 'Core' has 111 real compiled dependent(s); 'Language' has 111 real compiled dependent(s); 'MOrder' has 110 real compiled dependent(s); 'SvrProcess' has 108 real compiled dependent(s); 'ValueNamePair' has 107 real compiled dependent(s); 'AEnv' has 106 real compiled dependent(s); 'MClient' has 105 real compiled dependent(s); 'MBPartner' has 101 real compiled dependent(s); 'MQuery' has 100 real compiled dependent(s); 'ImmutableIntPOCache' has 97 real compiled dependent(s); 'ProcessInfoParameter' has 97 real compiled dependent(s); 'Element' has 95 real compiled dependent(s); 'MInvoice' has 95 real compiled dependent(s); 'Printable' has 93 real compiled dependent(s); 'ConfirmPanel' has 92 real compiled dependent(s); 'DictionaryIDs' has 92 real compiled dependent(s); 'DBException' has 91 real compiled dependent(s); 'ClientInfo' has 90 real compiled dependent(s); 'MUser' has 88 real compiled dependent(s); 'Icon' has 86 real compiled dependent(s); 'MAcctSchema' has 85 real compiled dependent(s); 'MultiPartElement' has 85 real compiled dependent(s); 'Adempiere' has 82 real compiled dependent(s); 'SQLFragment' has 80 real compiled dependent(s); 'SystemIDs' has 77 real compiled dependent(s); 'Button' has 76 real compiled dependent(s); 'AdempiereUserError' has 75 real compiled dependent(s); 'MWorkflow' has 74 real compiled dependent(s); 'Grid' has 73 real compiled dependent(s); 'Row' has 73 real compiled dependent(s); 'Rows' has 73 real compiled dependent(s); 'CCache' has 72 real compiled dependent(s); 'ValueChangeEvent' has 72 real compiled dependent(s); 'KeyEvents' has 70 real compiled dependent(s); 'MOrderLine' has 70 real compiled dependent(s); 'MouseEvents' has 70 real compiled dependent(s); 'MDocType' has 67 real compiled dependent(s); 'Dialog' has 66 real compiled dependent(s); 'Listbox' has 65 real compiled dependent(s); 'MInOut' has 65 real compiled dependent(s); 'Textbox' has 64 real compiled dependent(s); 'IPackSerializer' has 63 real compiled dependent(s); 'PIPOContext' has 63 real compiled dependent(s); 'PackOut' has 63 real compiled dependent(s); 'CacheMgt' has 61 real compiled dependent(s); 'MLookup' has 61 real compiled dependent(s); 'AbstractElementHandler' has 59 real compiled dependent(s); 'Element' has 59 real compiled dependent(s); 'PoExporter' has 59 real compiled dependent(s); 'WEditor' has 59 real compiled dependent(s); 'MProcess' has 58 real compiled dependent(s); 'Ini' has 57 real compiled dependent(s); 'MLookupFactory' has 57 real compiled dependent(s); 'DocumentEngine' has 54 real compiled dependent(s); 'IEventTopics' has 54 real compiled dependent(s); 'PoFiller' has 54 real compiled dependent(s); 'ADForm' has 53 real compiled dependent(s); 'GridFactory' has 53 real compiled dependent(s); 'MInvoiceLine' has 53 real compiled dependent(s); 'ReportEngine' has 53 real compiled dependent(s); 'X_AD_Package_Imp_Detail' has 53 real compiled dependent(s); 'Callback' has 52 real compiled dependent(s); 'MPInstance' has 52 real compiled dependent(s); 'Panel' has 52 real compiled dependent(s); 'Checkbox' has 49 real compiled dependent(s); 'MPrintFormat' has 49 real compiled dependent(s); 'DialogEvents' has 48 real compiled dependent(s); 'ListItem' has 47 real compiled dependent(s); 'MAccount' has 46 real compiled dependent(s); 'MInOutLine' has 46 real compiled dependent(s); 'MPayment' has 46 real compiled dependent(s); 'Column' has 45 real compiled dependent(s); 'Columns' has 44 real compiled dependent(s); 'AdempiereSystemError' has 43 real compiled dependent(s); 'POSaveFailedException' has 43 real compiled dependent(s); 'MAttachment' has 42 real compiled dependent(s); 'ValueChangeListener' has 42 real compiled dependent(s); 'CLogMgt' has 40 real compiled dependent(s); 'EventTopic' has 37 real compiled dependent(s); 'NamePair' has 37 real compiled dependent(s); 'AdempiereWebUI' has 36 real compiled dependent(s); 'WSearchEditor' has 36 real compiled dependent(s); 'MPrintFormatItem' has 34 real compiled dependent(s); 'MWarehouse' has 33 real compiled dependent(s); 'Tabpanel' has 33 real compiled dependent(s); 'GeneratedCodeCoverageExclusion' has 32 real compiled dependent(s); 'Lookup' has 32 real compiled dependent(s); 'ToolBarButton' has 32 real compiled dependent(s); 'MPInstancePara' has 31 real compiled dependent(s); 'SystemProperties' has 30 real compiled dependent(s); 'ContextMenuListener' has 29 real compiled dependent(s); 'DefaultEvaluatee' has 29 real compiled dependent(s); 'FileUtil' has 28 real compiled dependent(s); 'FlexHlayout' has 28 real compiled dependent(s); 'IDColumn' has 28 real compiled dependent(s); 'MFactAcct' has 28 real compiled dependent(s); 'Doc' has 27 real compiled dependent(s); 'Evaluator' has 27 real compiled dependent(s); 'FlexVlayout' has 27 real compiled dependent(s); 'ImmutablePOCache' has 27 real compiled dependent(s); 'ListboxFactory' has 27 real compiled dependent(s); 'MClientInfo' has 27 real compiled dependent(s); 'MRMA' has 27 real compiled dependent(s); 'MConversionRate' has 26 real compiled dependent(s); 'MCurrency' has 26 real compiled dependent(s); 'ContextMenuEvent' has 25 real compiled dependent(s); 'EMail' has 25 real compiled dependent(s); 'Evaluatee' has 25 real compiled dependent(s); 'ListModelTable' has 25 real compiled dependent(s); 'MStorageOnHand' has 25 real compiled dependent(s); 'MTab' has 25 real compiled dependent(s); 'WTableDirEditor' has 25 real compiled dependent(s); 'IDesktop' has 24 real compiled dependent(s); 'MLocation' has 24 real compiled dependent(s); 'MProject' has 24 real compiled dependent(s); 'PrintInfo' has 24 real compiled dependent(s); 'ProductCost' has 24 real compiled dependent(s); 'ColumnInfo' has 23 real compiled dependent(s); 'IFormController' has 23 real compiled dependent(s); 'WFieldRecordInfo' has 23 real compiled dependent(s); 'ButtonFactory' has 22 real compiled dependent(s); 'GridWindow' has 22 real compiled dependent(s); 'IMiniTable' has 22 real compiled dependent(s); 'MField' has 22 real compiled dependent(s); 'MPPProductBOMLine' has 22 real compiled dependent(s); 'MProductPrice' has 22 real compiled dependent(s); 'MWFNode' has 22 real compiled dependent(s); 'ServerProcessCtl' has 22 real compiled dependent(s); 'Service' has 22 real compiled dependent(s); 'Tabbox' has 22 real compiled dependent(s); 'WListbox' has 22 real compiled dependent(s); 'ADWindow' has 21 real compiled dependent(s); 'GridTable' has 21 real compiled dependent(s); 'MAttributeSetInstance' has 21 real compiled dependent(s); 'MImage' has 21 real compiled dependent(s); 'MPPProductBOM' has 21 real compiled dependent(s); 'MPriceList' has 21 real compiled dependent(s); 'MTest' has 21 real compiled dependent(s); 'ServerContext' has 21 real compiled dependent(s); 'Tab' has 21 real compiled dependent(s); 'IColumnCallout' has 20 real compiled dependent(s); 'MLocator' has 20 real compiled dependent(s); 'MSession' has 20 real compiled dependent(s); 'ValuePreference' has 20 real compiled dependent(s); 'WTableModelEvent' has 20 real compiled dependent(s); 'ZkCssHelper' has 20 real compiled dependent(s); 'IServiceReferenceHolder' has 19 real compiled dependent(s); 'MPriceListVersion' has 19 real compiled dependent(s); 'MRefList' has 19 real compiled dependent(s); 'ReportContentRequest' has 19 real compiled dependent(s); 'Callout' has 18 real compiled dependent(s); 'Database' has 18 real compiled dependent(s); 'ElementHandler' has 18 real compiled dependent(s); 'EventManager' has 18 real compiled dependent(s); 'MAcctSchemaElement' has 18 real compiled dependent(s); 'MAllocationHdr' has 18 real compiled dependent(s); 'MBankStatement' has 18 real compiled dependent(s); 'MCost' has 18 real compiled dependent(s); 'MInventory' has 18 real compiled dependent(s); 'MMatchInv' has 18 real compiled dependent(s); 'MOrg' has 18 real compiled dependent(s); 'MTreeNode' has 18 real compiled dependent(s); 'Tabpanels' has 18 real compiled dependent(s); 'Tabs' has 18 real compiled dependent(s); 'EquinoxExtensionLocator' has 17 real compiled dependent(s); 'IProcessUI' has 17 real compiled dependent(s); 'IServerManager' has 17 real compiled dependent(s); 'ListHead' has 17 real compiled dependent(s); 'MOrgInfo' has 17 real compiled dependent(s); 'MSystem' has 17 real compiled dependent(s); 'ModelValidationEngine' has 17 real compiled dependent(s); 'PrintData' has 17 real compiled dependent(s); 'ProcessCall' has 17 real compiled dependent(s); 'AdempiereServerMgr' has 16 real compiled dependent(s); 'ListHeader' has 16 real compiled dependent(s); 'MInfoWindow' has 16 real compiled dependent(s); 'MRMALine' has 16 real compiled dependent(s); 'ModelValidator' has 16 real compiled dependent(s); 'WDateEditor' has 16 real compiled dependent(s); 'WindowContainer' has 16 real compiled dependent(s); 'X_AD_CtxHelp' has 16 real compiled dependent(s); 'AbstractADWindowContent' has 15 real compiled dependent(s); 'Combobox' has 15 real compiled dependent(s); 'CustomForm' has 15 real compiled dependent(s); 'Extensions' has 15 real compiled dependent(s); 'FillMandatoryException' has 15 real compiled dependent(s); 'MAttributeSet' has 15 real compiled dependent(s); 'MBankStatementLine' has 15 real compiled dependent(s); 'MGoal' has 15 real compiled dependent(s); 'MMenu' has 15 real compiled dependent(s); 'MPeriod' has 15 real compiled dependent(s); 'MProduction' has 15 real compiled dependent(s); 'SimpleListModel' has 15 real compiled dependent(s); 'WNumberEditor' has 15 real compiled dependent(s); 'AdempiereDatabase' has 14 real compiled dependent(s); 'Borderlayout' has 14 real compiled dependent(s); 'DataStatusEvent' has 14 real compiled dependent(s); 'DocManager' has 14 real compiled dependent(s); 'IReportRenderer' has 14 real compiled dependent(s); 'IReportRendererConfiguration' has 14 real compiled dependent(s); 'IStatusBar' has 14 real compiled dependent(s); 'MBPartnerLocation' has 14 real compiled dependent(s); 'MMailText' has 14 real compiled dependent(s); 'MWindow' has 14 real compiled dependent(s); 'M_Element' has 14 real compiled dependent(s); 'PrintDataElement' has 14 real compiled dependent(s); 'ServerPushTemplate' has 14 real compiled dependent(s); 'TreeUtils' has 14 real compiled dependent(s); 'WStringEditor' has 14 real compiled dependent(s); 'X_AD_Package_Exp_Detail' has 14 real compiled dependent(s); 'X_C_Order' has 14 real compiled dependent(s); 'ZkReportViewer' has 14 real compiled dependent(s); 'CalloutEngine' has 13 real compiled dependent(s); 'Datebox' has 13 real compiled dependent(s); 'ITaxProvider' has 13 real compiled dependent(s); 'MAttachmentEntry' has 13 real compiled dependent(s); 'MAuthorizationAccount' has 13 real compiled dependent(s); 'MCostDetail' has 13 real compiled dependent(s); 'MCostElement' has 13 real compiled dependent(s); 'MInventoryLine' has 13 real compiled dependent(s); 'MLanguage' has 13 real compiled dependent(s); 'MPaySelectionCheck' has 13 real compiled dependent(s); 'MScheduler' has 13 real compiled dependent(s); 'ServiceQuery' has 13 real compiled dependent(s); 'WebEditorFactory' has 13 real compiled dependent(s); 'DatabaseAccessException' has 12 real compiled dependent(s); 'GridFieldVO' has 12 real compiled dependent(s); 'InfoPanel' has 12 real compiled dependent(s); 'Login' has 12 real compiled dependent(s); 'MArchive' has 12 real compiled dependent(s); 'MAttribute' has 12 real compiled dependent(s); 'MBankAccountProcessor' has 12 real compiled dependent(s); 'MCharge' has 12 real compiled dependent(s); 'MMatchPO' has 12 real compiled dependent(s); 'MMovement' has 12 real compiled dependent(s); 'MTree' has 12 real compiled dependent(s); 'MUOM' has 12 real compiled dependent(s); 'MiniTableImpl' has 12 real compiled dependent(s); 'NumberBox' has 12 real compiled dependent(s); 'PeriodClosedException' has 12 real compiled dependent(s); 'ProcessInfoLog' has 12 real compiled dependent(s); 'ProcessInfoUtil' has 12 real compiled dependent(s); 'ProcessUtil' has 12 real compiled dependent(s); 'SecureEngine' has 12 real compiled dependent(s); 'WTableModelListener' has 12 real compiled dependent(s); 'EditorBox' has 11 real compiled dependent(s); 'GridTabWrapper' has 11 real compiled dependent(s); 'IClusterService' has 11 real compiled dependent(s); 'IProductPricing' has 11 real compiled dependent(s); 'ISSOPrincipalService' has 11 real compiled dependent(s); 'MBankAccount' has 11 real compiled dependent(s); 'MChart' has 11 real compiled dependent(s); 'MJournal' has 11 real compiled dependent(s); 'MLookupInfo' has 11 real compiled dependent(s); 'MStyle' has 11 real compiled dependent(s); 'MWFNodeNext' has 11 real compiled dependent(s); 'Mask' has 11 real compiled dependent(s); 'SinglePartElement' has 11 real compiled dependent(s); 'CConnection' has 10 real compiled dependent(s); 'GridWindowVO' has 10 real compiled dependent(s); 'IADTabpanel' has 10 real compiled dependent(s); 'IClusterMember' has 10 real compiled dependent(s); 'IEventManager' has 10 real compiled dependent(s); 'ITablePartitionService' has 10 real compiled dependent(s); 'ITheme' has 10 real compiled dependent(s); 'IUploadService' has 10 real compiled dependent(s); 'I_AD_InfoWindow' has 10 real compiled dependent(s); 'InfoWindow' has 10 real compiled dependent(s); 'LoginDetails' has 10 real compiled dependent(s); 'MAllocationLine' has 10 real compiled dependent(s); 'MForm' has 10 real compiled dependent(s); 'MNote' has 10 real compiled dependent(s); 'MProjectLine' has 10 real compiled dependent(s); 'MRequest' has 10 real compiled dependent(s); 'MSequence' has 10 real compiled dependent(s); 'MShipper' has 10 real compiled dependent(s); 'ModelEventDelegate' has 10 real compiled dependent(s); 'POInfo' has 10 real compiled dependent(s); 'ToolBar' has 10 real compiled dependent(s); 'UUIDGenerator' has 10 real compiled dependent(s); 'WebUtil' has 10 real compiled dependent(s); 'CLogFile' has 9 real compiled dependent(s); 'EventTopicDelegate' has 9 real compiled dependent(s); 'IMediaView' has 9 real compiled dependent(s); 'MAssetAddition' has 9 real compiled dependent(s); 'MInfoColumn' has 9 real compiled dependent(s); 'MPaySelectionLine' has 9 real compiled dependent(s); 'MProductCategory' has 9 real compiled dependent(s); 'MProductCategoryAcct' has 9 real compiled dependent(s); 'MReference' has 9 real compiled dependent(s); 'MRule' has 9 real compiled dependent(s); 'MTabCustomization' has 9 real compiled dependent(s); 'MTableIndex' has 9 real compiled dependent(s); 'MToolBarButtonRestrict' has 9 real compiled dependent(s); 'MWFProcess' has 9 real compiled dependent(s); 'ServerStateChangeEvent' has 9 real compiled dependent(s); 'ServerStateChangeListener' has 9 real compiled dependent(s); 'StatusBarPanel' has 9 real compiled dependent(s); 'TestActivator' has 9 real compiled dependent(s); 'X_AD_Role' has 9 real compiled dependent(s); 'ADTabpanel' has 8 real compiled dependent(s); 'AdempiereIdGenerator' has 8 real compiled dependent(s); 'ApplicationException' has 8 real compiled dependent(s); 'Callout' has 8 real compiled dependent(s); 'ConversionRateHelper' has 8 real compiled dependent(s); 'CreditStatus' has 8 real compiled dependent(s); 'FactAcct' has 8 real compiled dependent(s); 'GridRowCtx' has 8 real compiled dependent(s); 'HtmlColor' has 8 real compiled dependent(s); 'ICreditManager' has 8 real compiled dependent(s); 'IEditorConfiguration' has 8 real compiled dependent(s); 'IHelpContext' has 8 real compiled dependent(s); 'IMessageService' has 8 real compiled dependent(s); 'IServiceHolder' has 8 real compiled dependent(s); 'ISupportMask' has 8 real compiled dependent(s); 'ITopic' has 8 real compiled dependent(s); 'I_AD_Process' has 8 real compiled dependent(s); 'I_AD_TableAttribute' has 8 real compiled dependent(s); 'LayoutEngine' has 8 real compiled dependent(s); 'MAsset' has 8 real compiled dependent(s); 'MElementValue' has 8 real compiled dependent(s); 'MEntityType' has 8 real compiled dependent(s); 'MMFARegistration' has 8 real compiled dependent(s); 'MPackage' has 8 real compiled dependent(s); 'MPaySelection' has 8 real compiled dependent(s); 'MRefTable' has 8 real compiled dependent(s); 'MTax' has 8 real compiled dependent(s); 'MUOMConversion' has 8 real compiled dependent(s); 'Menupopup' has 8 real compiled dependent(s); 'SSOUtils' has 8 real compiled dependent(s); 'ServerInstance' has 8 real compiled dependent(s); 'TrxEventListener' has 8 real compiled dependent(s); 'Urlbox' has 8 real compiled dependent(s); 'WListItemRenderer' has 8 real compiled dependent(s); 'a' has 8 real compiled dependent(s); 'body' has 8 real compiled dependent(s); 'AttachmentData' has 7 real compiled dependent(s); 'BackDateTrxNotAllowedException' has 7 real compiled dependent(s); 'BusyDialog' has 7 real compiled dependent(s); 'DataStatusListener' has 7 real compiled dependent(s); 'DateRangeButton' has 7 real compiled dependent(s); 'EventDelegate' has 7 real compiled dependent(s); 'EventHelper' has 7 real compiled dependent(s); 'FocusEvents' has 7 real compiled dependent(s); 'IAddressValidation' has 7 real compiled dependent(s); 'IProcessFactory' has 7 real compiled dependent(s); 'IServerFactory' has 7 real compiled dependent(s); 'I_AD_Table' has 7 real compiled dependent(s); 'LoginWindow' has 7 real compiled dependent(s); 'MChangeLog' has 7 real compiled dependent(s); 'MMFAMethod' has 7 real compiled dependent(s); 'MMessage' has 7 real compiled dependent(s); 'MMovementLine' has 7 real compiled dependent(s); 'MPreference' has 7 real compiled dependent(s); 'MPrintTableFormat' has 7 real compiled dependent(s); 'MProductionLine' has 7 real compiled dependent(s); 'MProjectIssue' has 7 real compiled dependent(s); 'MReportView' has 7 real compiled dependent(s); 'MRfQResponse' has 7 real compiled dependent(s); 'MStorageReservation' has 7 real compiled dependent(s); 'MTestUU' has 7 real compiled dependent(s); 'MToolBarButton' has 7 real compiled dependent(s); 'MUserMail' has 7 real compiled dependent(s); 'MViewComponent' has 7 real compiled dependent(s); 'Medias' has 7 real compiled dependent(s); 'ModelEventTopic' has 7 real compiled dependent(s); 'POResultSet' has 7 real compiled dependent(s); 'ReplenishInterface' has 7 real compiled dependent(s); 'UUIDColumn' has 7 real compiled dependent(s); 'UserPreference' has 7 real compiled dependent(s); 'td' has 7 real compiled dependent(s); 'tr' has 7 real compiled dependent(s); 'AbstractUIPart' has 6 real compiled dependent(s); 'AdempiereProcessor' has 6 real compiled dependent(s); 'BankStatementLoaderInterface' has 6 real compiled dependent(s); 'BankStatementMatcherInterface' has 6 real compiled dependent(s); 'BroadcastMsgUtil' has 6 real compiled dependent(s); 'Convert' has 6 real compiled dependent(s); 'DatetimeBox' has 6 real compiled dependent(s); 'DrillData' has 6 real compiled dependent(s); 'EventProperty' has 6 real compiled dependent(s); 'FormEvents' has 6 real compiled dependent(s); 'GenericPO' has 6 real compiled dependent(s); 'GraphColumn' has 6 real compiled dependent(s); 'Group' has 6 real compiled dependent(s); 'ICostInfo' has 6 real compiled dependent(s); 'IDepreciationMethod' has 6 real compiled dependent(s); 'IGridTabExporter' has 6 real compiled dependent(s); 'IModelFactory' has 6 real compiled dependent(s); 'IReservationTracer' has 6 real compiled dependent(s); 'IShipmentProcessor' has 6 real compiled dependent(s); 'ITabOnCloseHandler' has 6 real compiled dependent(s); 'ITopicSubscriber' has 6 real compiled dependent(s); 'I_AD_Window' has 6 real compiled dependent(s); 'ImportProcess' has 6 real compiled dependent(s); 'IndicatorModel' has 6 real compiled dependent(s); 'InfoColumnVO' has 6 real compiled dependent(s); 'InfoManager' has 6 real compiled dependent(s); 'LogicEvaluator' has 6 real compiled dependent(s); 'MCashLine' has 6 real compiled dependent(s); 'MDepreciationWorkfile' has 6 real compiled dependent(s); 'MJournalLine' has 6 real compiled dependent(s); 'MPrintColor' has 6 real compiled dependent(s); 'MPrintFont' has 6 real compiled dependent(s); 'MPrintPaper' has 6 real compiled dependent(s); 'MProcessDrillRule' has 6 real compiled dependent(s); 'MRequisition' has 6 real compiled dependent(s); 'MRequisitionLine' has 6 real compiled dependent(s); 'MRfQ' has 6 real compiled dependent(s); 'MSearchDefinition' has 6 real compiled dependent(s); 'MShippingTransaction' has 6 real compiled dependent(s); 'MStorageProvider' has 6 real compiled dependent(s); 'MTask' has 6 real compiled dependent(s); 'MTreeFavorite' has 6 real compiled dependent(s); 'MTreeFavoriteNode' has 6 real compiled dependent(s); 'MUserDefField' has 6 real compiled dependent(s); 'MUserDefInfo' has 6 real compiled dependent(s); 'MWFActivity' has 6 real compiled dependent(s); 'NegativeInventoryDisallowedException' has 6 real compiled dependent(s); 'PageEvents' has 6 real compiled dependent(s); 'PaymentExport' has 6 real compiled dependent(s); 'PaymentUtil' has 6 real compiled dependent(s); 'ProcessDialog' has 6 real compiled dependent(s); 'ReportContentType' has 6 real compiled dependent(s); 'StateEngine' has 6 real compiled dependent(s); 'TableInfo' has 6 real compiled dependent(s); 'Trace' has 6 real compiled dependent(s); 'TrxRunnable' has 6 real compiled dependent(s); 'WButtonEditor' has 6 real compiled dependent(s); 'WEditorPopupMenu' has 6 real compiled dependent(s); 'WYesNoEditor' has 6 real compiled dependent(s); 'X_AD_PInstance_Log' has 6 real compiled dependent(s); 'X_AD_Package_Imp' has 6 real compiled dependent(s); 'X_AD_Package_Imp_Proc' has 6 real compiled dependent(s); 'X_AD_Workflow' has 6 real compiled dependent(s); 'X_I_BankStatement' has 6 real compiled dependent(s); 'table' has 6 real compiled dependent(s); 'ADWindowContent' has 5 real compiled dependent(s); 'AbstractEventHandler' has 5 real compiled dependent(s); 'AbstractWQuickEntry' has 5 real compiled dependent(s); 'ActionEvent' has 5 real compiled dependent(s); 'ActionListener' has 5 real compiled dependent(s); 'BaseEventHandler' has 5 real compiled dependent(s); 'CKEditor' has 5 real compiled dependent(s); 'CStatementVO' has 5 real compiled dependent(s); 'ChartModel' has 5 real compiled dependent(s); 'ClusterServerMgr' has 5 real compiled dependent(s); 'ComboItem' has 5 real compiled dependent(s); 'DataElementParameters' has 5 real compiled dependent(s); 'DepreciationFactoryLookupDTO' has 5 real compiled dependent(s); 'Fact' has 5 real compiled dependent(s); 'Filter' has 5 real compiled dependent(s); 'FindWindow' has 5 real compiled dependent(s); 'GoalModel' has 5 real compiled dependent(s); 'GridTabVO' has 5 real compiled dependent(s); 'IAction' has 5 real compiled dependent(s); 'ICacheService' has 5 real compiled dependent(s); 'IChartRendererService' has 5 real compiled dependent(s); 'IColumnCalloutFactory' has 5 real compiled dependent(s); 'IHTMLExtension' has 5 real compiled dependent(s); 'IMFAMechanism' has 5 real compiled dependent(s); 'IPaymentForm' has 5 real compiled dependent(s); 'IProcessParameterListener' has 5 real compiled dependent(s); 'IReportContentRenderer' has 5 real compiled dependent(s); 'IReservationTracerFactory' has 5 real compiled dependent(s); 'IResourceFinder' has 5 real compiled dependent(s); 'IServerPushCallback' has 5 real compiled dependent(s); 'I_AD_Field' has 5 real compiled dependent(s); 'I_AD_Reference' has 5 real compiled dependent(s); 'I_AD_Val_Rule' has 5 real compiled dependent(s); 'I_AD_Workflow' has 5 real compiled dependent(s); 'I_C_BPartner' has 5 real compiled dependent(s); 'I_M_InventoryLine' has 5 real compiled dependent(s); 'ImportValidator' has 5 real compiled dependent(s); 'InstanceAttributeColumn' has 5 real compiled dependent(s); 'InstanceAttributeData' has 5 real compiled dependent(s); 'LogAuthFailure' has 5 real compiled dependent(s); 'MAddressValidation' has 5 real compiled dependent(s); 'MAssetAcct' has 5 real compiled dependent(s); 'MAttributeInstance' has 5 real compiled dependent(s); 'MBankStatementLoader' has 5 real compiled dependent(s); 'MBroadcastMessage' has 5 real compiled dependent(s); 'MCash' has 5 real compiled dependent(s); 'MDashboardContent' has 5 real compiled dependent(s); 'MDunningRunEntry' has 5 real compiled dependent(s); 'MEXPFormat' has 5 real compiled dependent(s); 'MInOutConfirm' has 5 real compiled dependent(s); 'MIndexColumn' has 5 real compiled dependent(s); 'MIssue' has 5 real compiled dependent(s); 'MJournalBatch' has 5 real compiled dependent(s); 'MLocatorLookup' has 5 real compiled dependent(s); 'MLocatorType' has 5 real compiled dependent(s); 'MOrderLandedCost' has 5 real compiled dependent(s); 'MPInstanceLog' has 5 real compiled dependent(s); 'MRequestType' has 5 real compiled dependent(s); 'MResourceAssignment' has 5 real compiled dependent(s); 'MShipperLabels' has 5 real compiled dependent(s); 'MTableAttributeSet' has 5 real compiled dependent(s); 'MTaxProvider' has 5 real compiled dependent(s); 'MTree_Base' has 5 real compiled dependent(s); 'MUserDefTab' has 5 real compiled dependent(s); 'MUserRoles' has 5 real compiled dependent(s); 'MViewColumn' has 5 real compiled dependent(s); 'Messagebox' has 5 real compiled dependent(s); 'PackoutItem' has 5 real compiled dependent(s); 'Parameter' has 5 real compiled dependent(s); 'PaymentProcessor' has 5 real compiled dependent(s); 'PrintDataEvaluatee' has 5 real compiled dependent(s); 'ProcessParameterPanel' has 5 real compiled dependent(s); 'ReaderInputStream' has 5 real compiled dependent(s); 'ReplicationProcessor' has 5 real compiled dependent(s); 'ServerReportCtl' has 5 real compiled dependent(s); 'SessionContextListener' has 5 real compiled dependent(s); 'ShippingUtil' has 5 real compiled dependent(s); 'SimplePDFViewer' has 5 real compiled dependent(s); 'SimpleTreeModel' has 5 real compiled dependent(s); 'VerticalBox' has 5 real compiled dependent(s); 'WImageEditor' has 5 real compiled dependent(s); 'X_AD_PrintFormatItem' has 5 real compiled dependent(s); 'X_AD_TablePartition' has 5 real compiled dependent(s); 'X_T_Replenish' has 5 real compiled dependent(s); 'ZkContextRunnable' has 5 real compiled dependent(s); 'ZoomEvent' has 5 real compiled dependent(s); 'p' has 5 real compiled dependent(s); 'AdempiereProcessorLog' has 4 real compiled dependent(s); 'AlignType' has 4 real compiled dependent(s); 'AssetException' has 4 real compiled dependent(s); 'AuditTraceContext' has 4 real compiled dependent(s); 'BroadCastMsg' has 4 real compiled dependent(s); 'BroadCastUtil' has 4 real compiled dependent(s); 'ByteArrayDataSource' has 4 real compiled dependent(s); 'CLogErrorBuffer' has 4 real compiled dependent(s); 'CSVReportRendererConfiguration' has 4 real compiled dependent(s); 'ConcreteElement' has 4 real compiled dependent(s); 'ConfigurationData' has 4 real compiled dependent(s); 'DepreciationDTO' has 4 real compiled dependent(s); 'DigestOfFile' has 4 real compiled dependent(s); 'DocumentLink' has 4 real compiled dependent(s); 'FactsEventData' has 4 real compiled dependent(s); 'FavouriteController' has 4 real compiled dependent(s); 'FeedbackManager' has 4 real compiled dependent(s); 'Form' has 4 real compiled dependent(s); 'HTMLReportRendererConfiguration' has 4 real compiled dependent(s); 'IADTabbox' has 4 real compiled dependent(s); 'IBAN' has 4 real compiled dependent(s); 'ICreateFrom' has 4 real compiled dependent(s); 'IDBConfigMonitor' has 4 real compiled dependent(s); 'IDepreciationMethodFactory' has 4 real compiled dependent(s); 'IGridTabImporter' has 4 real compiled dependent(s); 'IInfoColumn' has 4 real compiled dependent(s); 'IReportContentRendererFactory' has 4 real compiled dependent(s); 'IReportViewerRenderer' has 4 real compiled dependent(s); 'ISearchProvider' has 4 real compiled dependent(s); 'I_AD_Element' has 4 real compiled dependent(s); 'I_AD_Form' has 4 real compiled dependent(s); 'I_AD_ImpFormat' has 4 real compiled dependent(s); 'I_AD_Preference' has 4 real compiled dependent(s); 'I_AD_PrintFormat' has 4 real compiled dependent(s); 'I_AD_Tab' has 4 real compiled dependent(s); 'I_AD_UserPreference' has 4 real compiled dependent(s); 'I_C_InvoiceLine' has 4 real compiled dependent(s); 'I_SSO_PrincipalConfig' has 4 real compiled dependent(s); 'IdempiereServiceFault' has 4 real compiled dependent(s); 'ImportEventDelegate' has 4 real compiled dependent(s); 'Keylistener' has 4 real compiled dependent(s); 'LookupFactoryHelper' has 4 real compiled dependent(s); 'MAcctSchemaDefault' has 4 real compiled dependent(s); 'MAddressTransaction' has 4 real compiled dependent(s); 'MAssetDisposed' has 4 real compiled dependent(s); 'MAttributeUse' has 4 real compiled dependent(s); 'MAttributeValue' has 4 real compiled dependent(s); 'MBankTransfer' has 4 real compiled dependent(s); 'MCommission' has 4 real compiled dependent(s); 'MConversionRateUtil' has 4 real compiled dependent(s); 'MConversionType' has 4 real compiled dependent(s); 'MCountry' has 4 real compiled dependent(s); 'MDDOrder' has 4 real compiled dependent(s); 'MDDOrderLine' has 4 real compiled dependent(s); 'MDepositBatch' has 4 real compiled dependent(s); 'MDepositBatchLine' has 4 real compiled dependent(s); 'MDepreciationExp' has 4 real compiled dependent(s); 'MDocumentStatus' has 4 real compiled dependent(s); 'MDunningLevel' has 4 real compiled dependent(s); 'MDunningRun' has 4 real compiled dependent(s); 'MEXPFormatLine' has 4 real compiled dependent(s); 'MEXPProcessor' has 4 real compiled dependent(s); 'MFactReconciliation' has 4 real compiled dependent(s); 'MIMPProcessor' has 4 real compiled dependent(s); 'MOrderLandedCostAllocation' has 4 real compiled dependent(s); 'MOrderPaySchedule' has 4 real compiled dependent(s); 'MPeriodControl' has 4 real compiled dependent(s); 'MProductPO' has 4 real compiled dependent(s); 'MReplicationStrategy' has 4 real compiled dependent(s); 'MReportLine' has 4 real compiled dependent(s); 'MSLAGoal' has 4 real compiled dependent(s); 'MSSOPrincipalConfig' has 4 real compiled dependent(s); 'MShipperFacade' has 4 real compiled dependent(s); 'MTableAttribute' has 4 real compiled dependent(s); 'MTimeExpenseLine' has 4 real compiled dependent(s); 'MUserDefProc' has 4 real compiled dependent(s); 'MUserDefWin' has 4 real compiled dependent(s); 'MUserPreference' has 4 real compiled dependent(s); 'MWebServiceType' has 4 real compiled dependent(s); 'MZoomCondition' has 4 real compiled dependent(s); 'Match' has 4 real compiled dependent(s); 'PDFReportRendererConfiguration' has 4 real compiled dependent(s); 'ProcessEventDelegate' has 4 real compiled dependent(s); 'ProcessInfoDialog' has 4 real compiled dependent(s); 'ProcessModalDialog' has 4 real compiled dependent(s); 'ProxyFactory' has 4 real compiled dependent(s); 'ReferenceUtils' has 4 real compiled dependent(s); 'SearchResult' has 4 real compiled dependent(s); 'SerializableMatrix' has 4 real compiled dependent(s); 'SetGetUtil' has 4 real compiled dependent(s); 'SortComparator' has 4 real compiled dependent(s); 'StateChangeEvent' has 4 real compiled dependent(s); 'TreeItemAction' has 4 real compiled dependent(s); 'UseLifeImpl' has 4 real compiled dependent(s); 'WMediaOptions' has 4 real compiled dependent(s); 'WTextEditorDialog' has 4 real compiled dependent(s); 'XLSReportRendererConfiguration' has 4 real compiled dependent(s); 'XLSXReportRendererConfiguration' has 4 real compiled dependent(s); 'XMLHelper' has 4 real compiled dependent(s); 'X_AD_ImpFormat_Row' has 4 real compiled dependent(s); 'X_AD_InfoColumn' has 4 real compiled dependent(s); 'X_AD_Table' has 4 real compiled dependent(s); 'X_AD_Task' has 4 real compiled dependent(s); 'X_AD_ToolBarButton' has 4 real compiled dependent(s); 'X_AD_WF_Node' has 4 real compiled dependent(s); 'X_M_Production' has 4 real compiled dependent(s); 'AbstractXLSXExporter' has 3 real compiled dependent(s); 'Actions' has 3 real compiled dependent(s); 'Anchorchildren' has 3 real compiled dependent(s); 'Anchorlayout' has 3 real compiled dependent(s); 'AnnotationBasedColumnCalloutFactory' has 3 real compiled dependent(s); 'AnnotationBasedProcessFactory' has 3 real compiled dependent(s); 'ArchiveEngine' has 3 real compiled dependent(s); 'AssetAlreadyDepreciatedException' has 3 real compiled dependent(s); 'AssetNotImplementedException' has 3 real compiled dependent(s); 'AssetNotSupportedException' has 3 real compiled dependent(s); 'AutoCommitConnectionBroker' has 3 real compiled dependent(s); 'AutoComplete' has 3 real compiled dependent(s); 'AverageCostingZeroQtyException' has 3 real compiled dependent(s); 'BPartnerNoAddressException' has 3 real compiled dependent(s); 'BackgroundJob' has 3 real compiled dependent(s); 'Bandbox' has 3 real compiled dependent(s); 'BankStatementMatchInfo' has 3 real compiled dependent(s); 'BeforeComplete' has 3 real compiled dependent(s); 'Billboard' has 3 real compiled dependent(s); 'CCachedRowSet' has 3 real compiled dependent(s); 'CPreparedStatement' has 3 real compiled dependent(s); 'ChartBuilder' has 3 real compiled dependent(s); 'Chosenbox' has 3 real compiled dependent(s); 'ComboEditorBox' has 3 real compiled dependent(s); 'ContextRunnable' has 3 real compiled dependent(s); 'CrossTenantException' has 3 real compiled dependent(s); 'CustomizeGridViewDialog' has 3 real compiled dependent(s); 'DBConfigStatus' has 3 real compiled dependent(s); 'DecorateInfo' has 3 real compiled dependent(s); 'DefaultDesktop' has 3 real compiled dependent(s); 'DesktopTabpanel' has 3 real compiled dependent(s); 'DrillEvent' has 3 real compiled dependent(s); 'EmbedWinInfo' has 3 real compiled dependent(s); 'FactsValidateDelegate' has 3 real compiled dependent(s); 'FavoriteSimpleTreeModel' has 3 real compiled dependent(s); 'FilenameBox' has 3 real compiled dependent(s); 'GenericPaymentExport' has 3 real compiled dependent(s); 'GridTabDataBinder' has 3 real compiled dependent(s); 'HTMLExtension' has 3 real compiled dependent(s); 'HelpController' has 3 real compiled dependent(s); 'IAddressValidationFactory' has 3 real compiled dependent(s); 'IBankStatementLoaderFactory' has 3 real compiled dependent(s); 'IBankStatementMatcherFactory' has 3 real compiled dependent(s); 'IDatabaseConfig' has 3 real compiled dependent(s); 'IDisplayTypeFactory' has 3 real compiled dependent(s); 'IDocsPostProcess' has 3 real compiled dependent(s); 'IExportProcessor' has 3 real compiled dependent(s); 'IImportProcessor' has 3 real compiled dependent(s); 'IMappedModelFactory' has 3 real compiled dependent(s); 'IProcessButton' has 3 real compiled dependent(s); 'IProcessParameter' has 3 real compiled dependent(s); 'IReplenishFactory' has 3 real compiled dependent(s); 'IReportContentProcessor' has 3 real compiled dependent(s); 'IServicesHolder' has 3 real compiled dependent(s); 'ITabOnSelectHandler' has 3 real compiled dependent(s); 'IUploadHandler' has 3 real compiled dependent(s); 'I_AD_CtxHelpMsg' has 3 real compiled dependent(s); 'I_AD_InfoColumn' has 3 real compiled dependent(s); 'I_AD_Menu' has 3 real compiled dependent(s); 'I_AD_Message' has 3 real compiled dependent(s); 'I_AD_Role' has 3 real compiled dependent(s); 'I_C_DocType' has 3 real compiled dependent(s); 'I_C_OrderLine' has 3 real compiled dependent(s); 'I_M_InOut' has 3 real compiled dependent(s); 'I_M_Product' has 3 real compiled dependent(s); 'ImportEventData' has 3 real compiled dependent(s); 'InfoSchedule' has 3 real compiled dependent(s); 'IntPOCopyCache' has 3 real compiled dependent(s); 'LoginEventData' has 3 real compiled dependent(s); 'MAccountLookup' has 3 real compiled dependent(s); 'MAssetReval' has 3 real compiled dependent(s); 'MAssetTransfer' has 3 real compiled dependent(s); 'MAuthorizationCredential' has 3 real compiled dependent(s); 'MChartDatasource' has 3 real compiled dependent(s); 'MCommissionRun' has 3 real compiled dependent(s); 'MCtxHelpMsg' has 3 real compiled dependent(s); 'MCtxHelpSuggestion' has 3 real compiled dependent(s); 'MDepreciationEntry' has 3 real compiled dependent(s); 'MDiscountSchema' has 3 real compiled dependent(s); 'MFieldGroup' has 3 real compiled dependent(s); 'MImportTemplate' has 3 real compiled dependent(s); 'MInOutLineMA' has 3 real compiled dependent(s); 'MInfoProcess' has 3 real compiled dependent(s); 'MInfoRelated' has 3 real compiled dependent(s); 'MInventoryLineMA' has 3 real compiled dependent(s); 'MInvoicePaySchedule' has 3 real compiled dependent(s); 'MLabel' has 3 real compiled dependent(s); 'MLabelAssignment' has 3 real compiled dependent(s); 'MLandedCost' has 3 real compiled dependent(s); 'MLandedCostAllocation' has 3 real compiled dependent(s); 'MLocationLookup' has 3 real compiled dependent(s); 'MMFARegisteredDevice' has 3 real compiled dependent(s); 'MMeasure' has 3 real compiled dependent(s); 'MPackageExpDetail' has 3 real compiled dependent(s); 'MPackageMPS' has 3 real compiled dependent(s); 'MPasswordRule' has 3 real compiled dependent(s); 'MPaymentProcessor' has 3 real compiled dependent(s); 'MProductionPlan' has 3 real compiled dependent(s); 'MProjectType' has 3 real compiled dependent(s); 'MRelationType' has 3 real compiled dependent(s); 'MReplenish' has 3 real compiled dependent(s); 'MReportTree' has 3 real compiled dependent(s); 'MRfQLine' has 3 real compiled dependent(s); 'MRfQLineQty' has 3 real compiled dependent(s); 'MSLACriteria' has 3 real compiled dependent(s); 'MSchedule' has 3 real compiled dependent(s); 'MStatusLine' has 3 real compiled dependent(s); 'MStorageReservationLog' has 3 real compiled dependent(s); 'MTimeExpense' has 3 real compiled dependent(s); 'MTree_NodeBP' has 3 real compiled dependent(s); 'MUserDefForm' has 3 real compiled dependent(s); 'MWFNextCondition' has 3 real compiled dependent(s); 'MWFNodePara' has 3 real compiled dependent(s); 'MappedByNameFactory' has 3 real compiled dependent(s); 'MimeType' has 3 real compiled dependent(s); 'ModelEventHandler' has 3 real compiled dependent(s); 'ModelInterfaceGenerator' has 3 real compiled dependent(s); 'Options' has 3 real compiled dependent(s); 'POCopyCache' has 3 real compiled dependent(s); 'PSReportRendererConfiguration' has 3 real compiled dependent(s); 'Paymentbox' has 3 real compiled dependent(s); 'Process' has 3 real compiled dependent(s); 'QuickGridView' has 3 real compiled dependent(s); 'RangePartitionInterval' has 3 real compiled dependent(s); 'ReportCtl' has 3 real compiled dependent(s); 'SSOWebUIFilter' has 3 real compiled dependent(s); 'SSVReportRendererConfiguration' has 3 real compiled dependent(s); 'Searchbox' has 3 real compiled dependent(s); 'Secure' has 3 real compiled dependent(s); 'SecureInterface' has 3 real compiled dependent(s); 'SelectableIDColumn' has 3 real compiled dependent(s); 'SerializableMatrixImpl' has 3 real compiled dependent(s); 'ServerContextURLHandler' has 3 real compiled dependent(s); 'ServerCount' has 3 real compiled dependent(s); 'SetGetModel' has 3 real compiled dependent(s); 'ShowMaskWrapper' has 3 real compiled dependent(s); 'StandardTaxProvider' has 3 real compiled dependent(s); 'StateChangeListener' has 3 real compiled dependent(s); 'TabDelimitedReportRendererConfiguration' has 3 real compiled dependent(s); 'Timebox' has 3 real compiled dependent(s); 'ToolbarListener' has 3 real compiled dependent(s); 'TreeBOM' has 3 real compiled dependent(s); 'TreeMaintenance' has 3 real compiled dependent(s); 'TreeNodeAction' has 3 real compiled dependent(s); 'UIPart' has 3 real compiled dependent(s); 'UploadMedia' has 3 real compiled dependent(s); 'UploadResponse' has 3 real compiled dependent(s); 'WEMailDialog' has 3 real compiled dependent(s); 'WFGraphLayout' has 3 real compiled dependent(s); 'WFNodeWidget' has 3 real compiled dependent(s); 'WImageURLEditor' has 3 real compiled dependent(s); 'WLocationEditor' has 3 real compiled dependent(s); 'WLocatorEditor' has 3 real compiled dependent(s); 'WPAttributeEditor' has 3 real compiled dependent(s); 'WPaymentEditor' has 3 real compiled dependent(s); 'WProcessCtl' has 3 real compiled dependent(s); 'WQuickEntry' has 3 real compiled dependent(s); 'WRecordIDDialog' has 3 real compiled dependent(s); 'WRecordInfo' has 3 real compiled dependent(s); 'WebDoc' has 3 real compiled dependent(s); 'WindowValidatorManager' has 3 real compiled dependent(s); 'XMLReportRendererConfiguration' has 3 real compiled dependent(s); 'X_AD_Column' has 3 real compiled dependent(s); 'X_AD_Element' has 3 real compiled dependent(s); 'X_AD_FieldGroup' has 3 real compiled dependent(s); 'X_AD_Form' has 3 real compiled dependent(s); 'X_AD_ImpFormat' has 3 real compiled dependent(s); 'X_AD_InfoProcess' has 3 real compiled dependent(s); 'X_AD_InfoRelated' has 3 real compiled dependent(s); 'X_AD_InfoWindow' has 3 real compiled dependent(s); 'X_AD_Package_Imp_Backup' has 3 real compiled dependent(s); 'X_AD_PrintPaper' has 3 real compiled dependent(s); 'X_AD_Process' has 3 real compiled dependent(s); 'X_AD_Process_Para' has 3 real compiled dependent(s); 'X_AD_ReplicationTable' has 3 real compiled dependent(s); 'X_AD_StorageProvider' has 3 real compiled dependent(s); 'X_AD_WF_NextCondition' has 3 real compiled dependent(s); 'X_AD_WF_NodeNext' has 3 real compiled dependent(s); 'X_AD_WF_Node_Para' has 3 real compiled dependent(s); 'X_AD_Window' has 3 real compiled dependent(s); 'X_M_Cost' has 3 real compiled dependent(s); 'X_M_MovementLine' has 3 real compiled dependent(s); 'X_M_ProductionLine' has 3 real compiled dependent(s); 'X_TestUUDet' has 3 real compiled dependent(s); 'XhtmlDocument' has 3 real compiled dependent(s); 'ZoomInfo' has 3 real compiled dependent(s); 'h3' has 3 real compiled dependent(s); 'head' has 3 real compiled dependent(s); 'hr' has 3 real compiled dependent(s); 'html' has 3 real compiled dependent(s); 'input' has 3 real compiled dependent(s); 'script' has 3 real compiled dependent(s); 'th' has 3 real compiled dependent(s); 'title' has 3 real compiled dependent(s) _(Observed, RFC 0068 §29/RFC 0094 — see each risk's own evidence)_

**Architecture confidence:** _not meaningfully computed — no Crate/Claim/ArchitectureGap objects exist for this project (this dimension is Rust-workspace-specific today, RFC 0065 Phase 3 v1 scope)_

## System Context

_C4 System Context (RFC 0068 §15) — the compiled workspace as one system, and the real external technologies it depends on. One level broader than the Container view below; only technologies with a real compiled dependency edge are shown, not every `Technology` object that happens to exist._

```mermaid
graph TD
    system_context_root["System"]
    n970f26267a695d358ca586ff8b31cd4b["PostgreSQL"]
    system_context_root -->|DependsOn| n970f26267a695d358ca586ff8b31cd4b
```
[System Context diagram (SVG)](../../architecture/application/system-context.svg)

## System Decomposition

_C4 Container-level decomposition (RFC 0068 §16/§68), one level inside System Context above — real Backend/Frontend/Database layers, grouped from each compiled `File`/`Table` object's own path or `source_system` (RFC 0056/0083), never guessed. A path can be routed to a specific layer via `[[architecture.system-decomposition.overrides]]` in `ekos.toml` when the convention gets a project's layout wrong._

```mermaid
graph TD
    layer_backend["Backend (4542 files)"]
    layer_frontend["Frontend (167 files)"]
    layer_sql["SQL Database (1233 tables)"]
    %% No real compiled relationship yet connects these layers to each other.
```
[System Decomposition diagram (SVG)](../../architecture/application/system-decomposition.svg)

### Layer Breakdown

**Backend:**
- idempiere/org.adempiere.base/src — 2912 files
- idempiere/org.adempiere.ui.zk/WEB-INF — 603 files
- idempiere/org.adempiere.base.process/src — 197 files
- idempiere/org.idempiere.test/src — 178 files
- idempiere/org.apache.ecs/src — 127 files
- idempiere/org.adempiere.ui/src — 94 files
- idempiere/org.adempiere.pipo.handlers/src — 63 files
- idempiere/org.adempiere.server/src — 53 files
- idempiere/org.adempiere.install/src — 51 files
- idempiere/org.adempiere.base.callout/src — 48 files
- idempiere/org.idempiere.webservices/WEB-INF — 48 files
- idempiere/org.adempiere.pipo/src — 34 files
- idempiere/org.adempiere.eclipse.equinox.http.servlet/src — 20 files
- idempiere/org.adempiere.report.jasper/src — 16 files
- idempiere/org.adempiere.replication/src — 11 files
- idempiere/migration-historic/src — 7 files
- idempiere/org.idempiere.hazelcast.service/src — 7 files
- idempiere/org.idempiere.printformat.editor/src — 7 files
- idempiere/org.adempiere.payment.processor/src — 6 files
- idempiere/org.adempiere.plugin.utils/src — 6 files
- idempiere/org.adempiere.replication.server/src — 6 files
- idempiere/org.compiere.db.postgresql.provider/src — 6 files
- idempiere/org.idempiere.keikai/src — 6 files
- idempiere/org.idempiere.tablepartition/src — 6 files
- idempiere/org.compiere.db.oracle.provider/src — 5 files
- idempiere/org.idempiere.zk.datatable/src — 5 files
- idempiere/org.idempiere.zk.billboard.chart/src — 4 files
- idempiere/org.idempiere.zk.pivot/src — 4 files
- idempiere/org.idempiere.felix.webconsole/src — 3 files
- idempiere/event.test/src — 2 files
- idempiere/org.idempiere.ui.sso.oidc/src — 2 files
- idempiere/org.idempiere.zk.billboard/src — 2 files
- idempiere/org.idempiere.webservices.resources/src — 1 file

**Frontend:**
- idempiere/org.adempiere.report.jasper/doc — 79 files
- idempiere/org.adempiere.ui.zk/WEB-INF — 27 files
- idempiere/org.idempiere.zk.billboard/src — 16 files
- idempiere/org.adempiere.server/resources — 7 files
- idempiere/org.adempiere.install/Adempiere — 5 files
- idempiere/org.idempiere.zk.datatable/src — 5 files
- idempiere/org.idempiere.zk.pivot/src — 4 files
- idempiere/org.apache.ecs/src — 3 files
- idempiere/doc/doc — 2 files
- idempiere/org.adempiere.ui.zk/css — 2 files
- idempiere/org.adempiere.ui.zk/html — 2 files
- idempiere/org.adempiere.ui.zk/js — 2 files
- idempiere/org.adempiere.base/src — 1 file
- idempiere/org.adempiere.server-feature/utils.windows — 1 file
- idempiere/org.adempiere.ui/src — 1 file
- idempiere/org.idempiere.zk.breeze.theme/src — 1 file
- idempiere/org.idempiere.zk.iceblue_c.theme/src — 1 file
- idempiere/utils_dev/trl — 1 file

## Components

- **ConflictingEvidence**: 440
- **Document**: 142
- **File**: 12601
- **JavaMethod**: 31434
- **JavaType**: 4820
- **JsSymbol**: 8
- **ModelTable**: 763
- **Person**: 146
- **Pipeline**: 1 — see below, `## CI/CD Pipelines`
- **PostgresCatalog**: 1
- **Procedure**: 533
- **ProcedureStatement**: 7081
- **Risk**: 854
- **Rollup**: 187 — see below, `## Subsystems`
- **SchemaChange**: 31620
- **SchemaChangeSet**: 3356
- **Section**: 492
- **Table**: 1233
- **Technology**: 1 — see below, `## Technology Inventory`
- **Ticket**: 4597
- **TransformNode**: 54056
- **Trigger**: 9
- **View**: 1210
- **WriteBehaviour**: 902

## Subsystems

_Deterministic rollups (RFC 0044) — one per directory/project group with ≥2 member files, zero LLM. Each links to a detail page with real member counts and boundary relationships, so a subsystem can be understood without walking every file inside it._

- idempiere/.idea/runConfigurations — 9 member file(s)
- idempiere/db/oracle — 61 member file(s)
- idempiere/db/postgresql — 57 member file(s)
- idempiere/doc/.settings — 2 member file(s)
- idempiere/doc/doc — 2 member file(s)
- idempiere/event.test/src — 2 member file(s)
- idempiere/javax.websocket-api.fragment/.settings — 2 member file(s)
- idempiere/migration-historic/252d-253a — 3 member file(s)
- idempiere/migration-historic/253a-253b — 6 member file(s)
- idempiere/migration-historic/253b-253d — 2 member file(s)
- idempiere/migration-historic/310-311 — 5 member file(s)
- idempiere/migration-historic/311-312 — 7 member file(s)
- idempiere/migration-historic/312-313 — 12 member file(s)
- idempiere/migration-historic/313-314 — 16 member file(s)
- idempiere/migration-historic/314-315 — 35 member file(s)
- idempiere/migration-historic/315-316 — 16 member file(s)
- idempiere/migration-historic/316-320 — 26 member file(s)
- idempiere/migration-historic/320-330 — 46 member file(s)
- idempiere/migration-historic/330-331b — 87 member file(s)
- idempiere/migration-historic/331b-340s — 110 member file(s)
- idempiere/migration-historic/340s-351a — 172 member file(s)
- idempiere/migration-historic/351a-352a — 116 member file(s)
- idempiere/migration-historic/352a-353a — 240 member file(s)
- idempiere/migration-historic/353a-354a — 470 member file(s)
- idempiere/migration-historic/354a-360lts — 323 member file(s)
- idempiere/migration-historic/360lts-i1.0a — 446 member file(s)
- idempiere/migration-historic/i1.0a-i1.0b — 368 member file(s)
- idempiere/migration-historic/i1.0b-i1.0c — 74 member file(s)
- idempiere/migration-historic/i1.0c — 143 member file(s)
- idempiere/migration-historic/i1.0z — 82 member file(s)
- idempiere/migration-historic/i2.0 — 134 member file(s)
- idempiere/migration-historic/i2.0z — 142 member file(s)
- idempiere/migration-historic/i2.1 — 116 member file(s)
- idempiere/migration-historic/i2.1z — 78 member file(s)
- idempiere/migration-historic/i3.1 — 88 member file(s)
- idempiere/migration-historic/i3.1z — 14 member file(s)
- idempiere/migration-historic/reduce_repository — 2 member file(s)
- idempiere/migration-historic/src — 8 member file(s)
- idempiere/migration-historic/tools_migrate_with_insert — 7 member file(s)
- idempiere/migration/i4.1 — 98 member file(s)
- idempiere/migration/i4.1z — 46 member file(s)
- idempiere/migration/i5.1 — 100 member file(s)
- idempiere/migration/i5.1z — 40 member file(s)
- idempiere/migration/i6.1 — 22 member file(s)
- idempiere/migration/i6.1z — 10 member file(s)
- idempiere/migration/i6.2 — 112 member file(s)
- idempiere/migration/i6.2z — 58 member file(s)
- idempiere/migration/i7.1 — 60 member file(s)
- idempiere/migration/i7.1z — 178 member file(s)
- idempiere/migration/i8.1z — 42 member file(s)
- idempiere/migration/i8.2 — 110 member file(s)
- idempiere/migration/i8.2z — 136 member file(s)
- idempiere/migration/i9 — 158 member file(s)
- idempiere/migration/iD10 — 314 member file(s)
- idempiere/migration/iD11 — 274 member file(s)
- idempiere/migration/iD12 — 228 member file(s)
- idempiere/migration/iD13 — 176 member file(s)
- idempiere/migration/processes_post_migration — 8 member file(s)
- idempiere/org.adempiere.base-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.base.callout/.settings — 3 member file(s)
- idempiere/org.adempiere.base.callout/src — 48 member file(s)
- idempiere/org.adempiere.base.process/.settings — 3 member file(s)
- idempiere/org.adempiere.base.process/src — 197 member file(s)
- idempiere/org.adempiere.base/.settings — 3 member file(s)
- idempiere/org.adempiere.base/META-INF — 2 member file(s)
- idempiere/org.adempiere.base/OSGI-INF — 56 member file(s)
- idempiere/org.adempiere.base/antlr — 2 member file(s)
- idempiere/org.adempiere.base/schema — 10 member file(s)
- idempiere/org.adempiere.base/src — 2927 member file(s)
- idempiere/org.adempiere.eclipse.equinox.http.servlet/.settings — 3 member file(s)
- idempiere/org.adempiere.eclipse.equinox.http.servlet/src — 20 member file(s)
- idempiere/org.adempiere.install/.maven.run — 3 member file(s)
- idempiere/org.adempiere.install/.settings — 2 member file(s)
- idempiere/org.adempiere.install/Adempiere — 10 member file(s)
- idempiere/org.adempiere.install/src — 58 member file(s)
- idempiere/org.adempiere.payment.processor-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.payment.processor/.settings — 3 member file(s)
- idempiere/org.adempiere.payment.processor/src — 6 member file(s)
- idempiere/org.adempiere.pipo-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.pipo.handlers/.settings — 3 member file(s)
- idempiere/org.adempiere.pipo.handlers/src — 63 member file(s)
- idempiere/org.adempiere.pipo/.settings — 3 member file(s)
- idempiere/org.adempiere.pipo/src — 34 member file(s)
- idempiere/org.adempiere.plugin.utils/.settings — 3 member file(s)
- idempiere/org.adempiere.plugin.utils/src — 6 member file(s)
- idempiere/org.adempiere.replication-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.replication.server-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.replication.server/.settings — 3 member file(s)
- idempiere/org.adempiere.replication.server/src — 6 member file(s)
- idempiere/org.adempiere.replication/.settings — 3 member file(s)
- idempiere/org.adempiere.replication/src — 11 member file(s)
- idempiere/org.adempiere.report.jasper-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.report.jasper.library/.settings — 3 member file(s)
- idempiere/org.adempiere.report.jasper.library/META-INF — 3 member file(s)
- idempiere/org.adempiere.report.jasper.library/resource — 4 member file(s)
- idempiere/org.adempiere.report.jasper/.settings — 2 member file(s)
- idempiere/org.adempiere.report.jasper/OSGI-INF — 2 member file(s)
- idempiere/org.adempiere.report.jasper/doc — 83 member file(s)
- idempiere/org.adempiere.report.jasper/src — 16 member file(s)
- idempiere/org.adempiere.report.jasper/test — 3 member file(s)
- idempiere/org.adempiere.server-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.server-feature/data — 22 member file(s)
- idempiere/org.adempiere.server-feature/jettyhome — 12 member file(s)
- idempiere/org.adempiere.server-feature/utils.unix — 93 member file(s)
- idempiere/org.adempiere.server-feature/utils.windows — 56 member file(s)
- idempiere/org.adempiere.server/.maven.run — 3 member file(s)
- idempiere/org.adempiere.server/.settings — 2 member file(s)
- idempiere/org.adempiere.server/OSGI-INF — 6 member file(s)
- idempiere/org.adempiere.server/resources — 51 member file(s)
- idempiere/org.adempiere.server/src — 54 member file(s)
- idempiere/org.adempiere.ui.zk-feature/.settings — 2 member file(s)
- idempiere/org.adempiere.ui.zk/.settings — 3 member file(s)
- idempiere/org.adempiere.ui.zk/OSGI-INF — 38 member file(s)
- idempiere/org.adempiere.ui.zk/WEB-INF — 1013 member file(s)
- idempiere/org.adempiere.ui.zk/css — 3 member file(s)
- idempiere/org.adempiere.ui.zk/html — 14 member file(s)
- idempiere/org.adempiere.ui.zk/images — 4 member file(s)
- idempiere/org.adempiere.ui.zk/js — 2 member file(s)
- idempiere/org.adempiere.ui.zk/zul — 11 member file(s)
- idempiere/org.adempiere.ui/.settings — 3 member file(s)
- idempiere/org.adempiere.ui/src — 95 member file(s)
- idempiere/org.apache.ecs/.settings — 3 member file(s)
- idempiere/org.apache.ecs/src — 131 member file(s)
- idempiere/org.compiere.db.oracle.provider/.settings — 3 member file(s)
- idempiere/org.compiere.db.oracle.provider/META-INF — 2 member file(s)
- idempiere/org.compiere.db.oracle.provider/src — 5 member file(s)
- idempiere/org.compiere.db.postgresql.provider/.settings — 3 member file(s)
- idempiere/org.compiere.db.postgresql.provider/META-INF — 2 member file(s)
- idempiere/org.compiere.db.postgresql.provider/src — 6 member file(s)
- idempiere/org.compiere.db.provider-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.eclipse.platform-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.equinox.p2.director-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.felix.webconsole-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.felix.webconsole/.settings — 3 member file(s)
- idempiere/org.idempiere.felix.webconsole/src — 3 member file(s)
- idempiere/org.idempiere.hazelcast.service-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.hazelcast.service/.settings — 3 member file(s)
- idempiere/org.idempiere.hazelcast.service/OSGI-INF — 3 member file(s)
- idempiere/org.idempiere.hazelcast.service/src — 7 member file(s)
- idempiere/org.idempiere.javadoc/.settings — 2 member file(s)
- idempiere/org.idempiere.jetty.osgi.boot.fragment/.settings — 3 member file(s)
- idempiere/org.idempiere.keikai/.settings — 2 member file(s)
- idempiere/org.idempiere.keikai/src — 6 member file(s)
- idempiere/org.idempiere.maven.to.p2/org.idempiere.maven.to.p2 — 6 member file(s)
- idempiere/org.idempiere.maven.to.p2/org.idempiere.webservice.client — 2 member file(s)
- idempiere/org.idempiere.p2.targetplatform/.settings — 2 member file(s)
- idempiere/org.idempiere.p2/.settings — 2 member file(s)
- idempiere/org.idempiere.parent/.settings — 2 member file(s)
- idempiere/org.idempiere.printformat.editor/.settings — 3 member file(s)
- idempiere/org.idempiere.printformat.editor/src — 8 member file(s)
- idempiere/org.idempiere.tablepartition/.settings — 3 member file(s)
- idempiere/org.idempiere.tablepartition/OSGI-INF — 2 member file(s)
- idempiere/org.idempiere.tablepartition/src — 6 member file(s)
- idempiere/org.idempiere.test-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.test/.settings — 4 member file(s)
- idempiere/org.idempiere.test/OSGI-INF — 3 member file(s)
- idempiere/org.idempiere.test/src — 180 member file(s)
- idempiere/org.idempiere.ui.sso.oidc/.settings — 3 member file(s)
- idempiere/org.idempiere.ui.sso.oidc/src — 2 member file(s)
- idempiere/org.idempiere.webservices-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.webservices.client-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.webservices.resources/.settings — 3 member file(s)
- idempiere/org.idempiere.webservices.resources/src — 9 member file(s)
- idempiere/org.idempiere.webservices/.settings — 3 member file(s)
- idempiere/org.idempiere.webservices/META-INF — 4 member file(s)
- idempiere/org.idempiere.webservices/Notes — 3 member file(s)
- idempiere/org.idempiere.webservices/OSGI-INF — 2 member file(s)
- idempiere/org.idempiere.webservices/WEB-INF — 52 member file(s)
- idempiere/org.idempiere.webservices/testScripts — 6 member file(s)
- idempiere/org.idempiere.zk-feature/.settings — 2 member file(s)
- idempiere/org.idempiere.zk.billboard.chart/.settings — 3 member file(s)
- idempiere/org.idempiere.zk.billboard.chart/src — 4 member file(s)
- idempiere/org.idempiere.zk.billboard/.settings — 3 member file(s)
- idempiere/org.idempiere.zk.billboard/src — 20 member file(s)
- idempiere/org.idempiere.zk.breeze.theme/.settings — 2 member file(s)
- idempiere/org.idempiere.zk.breeze.theme/src — 296 member file(s)
- idempiere/org.idempiere.zk.datatable/.settings — 3 member file(s)
- idempiere/org.idempiere.zk.datatable/OSGI-INF — 2 member file(s)
- idempiere/org.idempiere.zk.datatable/src — 107 member file(s)
- idempiere/org.idempiere.zk.extra/.settings — 3 member file(s)
- idempiere/org.idempiere.zk.iceblue_c.theme/.settings — 2 member file(s)
- idempiere/org.idempiere.zk.iceblue_c.theme/src — 300 member file(s)
- idempiere/org.idempiere.zk.pivot/.settings — 3 member file(s)
- idempiere/org.idempiere.zk.pivot/OSGI-INF — 2 member file(s)
- idempiere/org.idempiere.zk.pivot/src — 10 member file(s)
- idempiere/utils_dev/oomph — 3 member file(s)
- idempiere/utils_dev/trl — 6 member file(s)

## Crate & Workspace Topology

_C4 mapping (RFC 0065 §23): each crate below is a C4 **Container** — the natural deployable/buildable unit in a Rust workspace — and each entry under Technologies is a C4 **External System** the workspace depends on but doesn't own._

_No Cargo-based crate manifests compiled for this workspace — showing each real compiled `Rollup` (RFC 0044) as this project's Container-level topology instead, since "crate" doesn't apply outside a Rust workspace._

- **idempiere/.idea/runConfigurations** — 9 member file(s)
- **idempiere/db/oracle** — 61 member file(s)
- **idempiere/db/postgresql** — 57 member file(s)
- **idempiere/doc/.settings** — 2 member file(s)
- **idempiere/doc/doc** — 2 member file(s)
- **idempiere/event.test/src** — 2 member file(s)
- **idempiere/javax.websocket-api.fragment/.settings** — 2 member file(s)
- **idempiere/migration-historic/252d-253a** — 3 member file(s)
- **idempiere/migration-historic/253a-253b** — 6 member file(s)
- **idempiere/migration-historic/253b-253d** — 2 member file(s)
- **idempiere/migration-historic/310-311** — 5 member file(s)
- **idempiere/migration-historic/311-312** — 7 member file(s)
- **idempiere/migration-historic/312-313** — 12 member file(s)
- **idempiere/migration-historic/313-314** — 16 member file(s)
- **idempiere/migration-historic/314-315** — 35 member file(s)
- **idempiere/migration-historic/315-316** — 16 member file(s)
- **idempiere/migration-historic/316-320** — 26 member file(s)
- **idempiere/migration-historic/320-330** — 46 member file(s)
- **idempiere/migration-historic/330-331b** — 87 member file(s)
- **idempiere/migration-historic/331b-340s** — 110 member file(s)
- **idempiere/migration-historic/340s-351a** — 172 member file(s)
- **idempiere/migration-historic/351a-352a** — 116 member file(s)
- **idempiere/migration-historic/352a-353a** — 240 member file(s)
- **idempiere/migration-historic/353a-354a** — 470 member file(s)
- **idempiere/migration-historic/354a-360lts** — 323 member file(s)
- **idempiere/migration-historic/360lts-i1.0a** — 446 member file(s)
- **idempiere/migration-historic/i1.0a-i1.0b** — 368 member file(s)
- **idempiere/migration-historic/i1.0b-i1.0c** — 74 member file(s)
- **idempiere/migration-historic/i1.0c** — 143 member file(s)
- **idempiere/migration-historic/i1.0z** — 82 member file(s)
- **idempiere/migration-historic/i2.0** — 134 member file(s)
- **idempiere/migration-historic/i2.0z** — 142 member file(s)
- **idempiere/migration-historic/i2.1** — 116 member file(s)
- **idempiere/migration-historic/i2.1z** — 78 member file(s)
- **idempiere/migration-historic/i3.1** — 88 member file(s)
- **idempiere/migration-historic/i3.1z** — 14 member file(s)
- **idempiere/migration-historic/reduce_repository** — 2 member file(s)
- **idempiere/migration-historic/src** — 8 member file(s)
- **idempiere/migration-historic/tools_migrate_with_insert** — 7 member file(s)
- **idempiere/migration/i4.1** — 98 member file(s)
- **idempiere/migration/i4.1z** — 46 member file(s)
- **idempiere/migration/i5.1** — 100 member file(s)
- **idempiere/migration/i5.1z** — 40 member file(s)
- **idempiere/migration/i6.1** — 22 member file(s)
- **idempiere/migration/i6.1z** — 10 member file(s)
- **idempiere/migration/i6.2** — 112 member file(s)
- **idempiere/migration/i6.2z** — 58 member file(s)
- **idempiere/migration/i7.1** — 60 member file(s)
- **idempiere/migration/i7.1z** — 178 member file(s)
- **idempiere/migration/i8.1z** — 42 member file(s)
- **idempiere/migration/i8.2** — 110 member file(s)
- **idempiere/migration/i8.2z** — 136 member file(s)
- **idempiere/migration/i9** — 158 member file(s)
- **idempiere/migration/iD10** — 314 member file(s)
- **idempiere/migration/iD11** — 274 member file(s)
- **idempiere/migration/iD12** — 228 member file(s)
- **idempiere/migration/iD13** — 176 member file(s)
- **idempiere/migration/processes_post_migration** — 8 member file(s)
- **idempiere/org.adempiere.base-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.base.callout/.settings** — 3 member file(s)
- **idempiere/org.adempiere.base.callout/src** — 48 member file(s)
- **idempiere/org.adempiere.base.process/.settings** — 3 member file(s)
- **idempiere/org.adempiere.base.process/src** — 197 member file(s)
- **idempiere/org.adempiere.base/.settings** — 3 member file(s)
- **idempiere/org.adempiere.base/META-INF** — 2 member file(s)
- **idempiere/org.adempiere.base/OSGI-INF** — 56 member file(s)
- **idempiere/org.adempiere.base/antlr** — 2 member file(s)
- **idempiere/org.adempiere.base/schema** — 10 member file(s)
- **idempiere/org.adempiere.base/src** — 2927 member file(s)
- **idempiere/org.adempiere.eclipse.equinox.http.servlet/.settings** — 3 member file(s)
- **idempiere/org.adempiere.eclipse.equinox.http.servlet/src** — 20 member file(s)
- **idempiere/org.adempiere.install/.maven.run** — 3 member file(s)
- **idempiere/org.adempiere.install/.settings** — 2 member file(s)
- **idempiere/org.adempiere.install/Adempiere** — 10 member file(s)
- **idempiere/org.adempiere.install/src** — 58 member file(s)
- **idempiere/org.adempiere.payment.processor-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.payment.processor/.settings** — 3 member file(s)
- **idempiere/org.adempiere.payment.processor/src** — 6 member file(s)
- **idempiere/org.adempiere.pipo-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.pipo.handlers/.settings** — 3 member file(s)
- **idempiere/org.adempiere.pipo.handlers/src** — 63 member file(s)
- **idempiere/org.adempiere.pipo/.settings** — 3 member file(s)
- **idempiere/org.adempiere.pipo/src** — 34 member file(s)
- **idempiere/org.adempiere.plugin.utils/.settings** — 3 member file(s)
- **idempiere/org.adempiere.plugin.utils/src** — 6 member file(s)
- **idempiere/org.adempiere.replication-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.replication.server-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.replication.server/.settings** — 3 member file(s)
- **idempiere/org.adempiere.replication.server/src** — 6 member file(s)
- **idempiere/org.adempiere.replication/.settings** — 3 member file(s)
- **idempiere/org.adempiere.replication/src** — 11 member file(s)
- **idempiere/org.adempiere.report.jasper-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.report.jasper.library/.settings** — 3 member file(s)
- **idempiere/org.adempiere.report.jasper.library/META-INF** — 3 member file(s)
- **idempiere/org.adempiere.report.jasper.library/resource** — 4 member file(s)
- **idempiere/org.adempiere.report.jasper/.settings** — 2 member file(s)
- **idempiere/org.adempiere.report.jasper/OSGI-INF** — 2 member file(s)
- **idempiere/org.adempiere.report.jasper/doc** — 83 member file(s)
- **idempiere/org.adempiere.report.jasper/src** — 16 member file(s)
- **idempiere/org.adempiere.report.jasper/test** — 3 member file(s)
- **idempiere/org.adempiere.server-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.server-feature/data** — 22 member file(s)
- **idempiere/org.adempiere.server-feature/jettyhome** — 12 member file(s)
- **idempiere/org.adempiere.server-feature/utils.unix** — 93 member file(s)
- **idempiere/org.adempiere.server-feature/utils.windows** — 56 member file(s)
- **idempiere/org.adempiere.server/.maven.run** — 3 member file(s)
- **idempiere/org.adempiere.server/.settings** — 2 member file(s)
- **idempiere/org.adempiere.server/OSGI-INF** — 6 member file(s)
- **idempiere/org.adempiere.server/resources** — 51 member file(s)
- **idempiere/org.adempiere.server/src** — 54 member file(s)
- **idempiere/org.adempiere.ui.zk-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.ui.zk/.settings** — 3 member file(s)
- **idempiere/org.adempiere.ui.zk/OSGI-INF** — 38 member file(s)
- **idempiere/org.adempiere.ui.zk/WEB-INF** — 1013 member file(s)
- **idempiere/org.adempiere.ui.zk/css** — 3 member file(s)
- **idempiere/org.adempiere.ui.zk/html** — 14 member file(s)
- **idempiere/org.adempiere.ui.zk/images** — 4 member file(s)
- **idempiere/org.adempiere.ui.zk/js** — 2 member file(s)
- **idempiere/org.adempiere.ui.zk/zul** — 11 member file(s)
- **idempiere/org.adempiere.ui/.settings** — 3 member file(s)
- **idempiere/org.adempiere.ui/src** — 95 member file(s)
- **idempiere/org.apache.ecs/.settings** — 3 member file(s)
- **idempiere/org.apache.ecs/src** — 131 member file(s)
- **idempiere/org.compiere.db.oracle.provider/.settings** — 3 member file(s)
- **idempiere/org.compiere.db.oracle.provider/META-INF** — 2 member file(s)
- **idempiere/org.compiere.db.oracle.provider/src** — 5 member file(s)
- **idempiere/org.compiere.db.postgresql.provider/.settings** — 3 member file(s)
- **idempiere/org.compiere.db.postgresql.provider/META-INF** — 2 member file(s)
- **idempiere/org.compiere.db.postgresql.provider/src** — 6 member file(s)
- **idempiere/org.compiere.db.provider-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.eclipse.platform-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.equinox.p2.director-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.felix.webconsole-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.felix.webconsole/.settings** — 3 member file(s)
- **idempiere/org.idempiere.felix.webconsole/src** — 3 member file(s)
- **idempiere/org.idempiere.hazelcast.service-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.hazelcast.service/.settings** — 3 member file(s)
- **idempiere/org.idempiere.hazelcast.service/OSGI-INF** — 3 member file(s)
- **idempiere/org.idempiere.hazelcast.service/src** — 7 member file(s)
- **idempiere/org.idempiere.javadoc/.settings** — 2 member file(s)
- **idempiere/org.idempiere.jetty.osgi.boot.fragment/.settings** — 3 member file(s)
- **idempiere/org.idempiere.keikai/.settings** — 2 member file(s)
- **idempiere/org.idempiere.keikai/src** — 6 member file(s)
- **idempiere/org.idempiere.maven.to.p2/org.idempiere.maven.to.p2** — 6 member file(s)
- **idempiere/org.idempiere.maven.to.p2/org.idempiere.webservice.client** — 2 member file(s)
- **idempiere/org.idempiere.p2.targetplatform/.settings** — 2 member file(s)
- **idempiere/org.idempiere.p2/.settings** — 2 member file(s)
- **idempiere/org.idempiere.parent/.settings** — 2 member file(s)
- **idempiere/org.idempiere.printformat.editor/.settings** — 3 member file(s)
- **idempiere/org.idempiere.printformat.editor/src** — 8 member file(s)
- **idempiere/org.idempiere.tablepartition/.settings** — 3 member file(s)
- **idempiere/org.idempiere.tablepartition/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.tablepartition/src** — 6 member file(s)
- **idempiere/org.idempiere.test-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.test/.settings** — 4 member file(s)
- **idempiere/org.idempiere.test/OSGI-INF** — 3 member file(s)
- **idempiere/org.idempiere.test/src** — 180 member file(s)
- **idempiere/org.idempiere.ui.sso.oidc/.settings** — 3 member file(s)
- **idempiere/org.idempiere.ui.sso.oidc/src** — 2 member file(s)
- **idempiere/org.idempiere.webservices-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.webservices.client-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.webservices.resources/.settings** — 3 member file(s)
- **idempiere/org.idempiere.webservices.resources/src** — 9 member file(s)
- **idempiere/org.idempiere.webservices/.settings** — 3 member file(s)
- **idempiere/org.idempiere.webservices/META-INF** — 4 member file(s)
- **idempiere/org.idempiere.webservices/Notes** — 3 member file(s)
- **idempiere/org.idempiere.webservices/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.webservices/WEB-INF** — 52 member file(s)
- **idempiere/org.idempiere.webservices/testScripts** — 6 member file(s)
- **idempiere/org.idempiere.zk-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.zk.billboard.chart/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.billboard.chart/src** — 4 member file(s)
- **idempiere/org.idempiere.zk.billboard/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.billboard/src** — 20 member file(s)
- **idempiere/org.idempiere.zk.breeze.theme/.settings** — 2 member file(s)
- **idempiere/org.idempiere.zk.breeze.theme/src** — 296 member file(s)
- **idempiere/org.idempiere.zk.datatable/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.datatable/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.zk.datatable/src** — 107 member file(s)
- **idempiere/org.idempiere.zk.extra/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.iceblue_c.theme/.settings** — 2 member file(s)
- **idempiere/org.idempiere.zk.iceblue_c.theme/src** — 300 member file(s)
- **idempiere/org.idempiere.zk.pivot/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.pivot/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.zk.pivot/src** — 10 member file(s)
- **idempiere/utils_dev/oomph** — 3 member file(s)
- **idempiere/utils_dev/trl** — 6 member file(s)

## Component View

_C4 Component (RFC 0068 §18) — one level inside a Container. Each `Crate` below whose manifest directory matches a compiled `Rollup` (RFC 0044) links through to that subsystem's real member-file breakdown; a crate with no matching rollup either has too few member files to summarize (RFC 0044's own ≥2-member threshold) or none were compiled — not fabricated either way._

_No Cargo-based crate manifests compiled for this workspace — showing each real compiled `Rollup` (RFC 0044) as this project's Container-level decomposition instead, since "crate" doesn't apply outside a Rust workspace._

- **idempiere/.idea/runConfigurations** — 9 member file(s)
- **idempiere/db/oracle** — 61 member file(s)
- **idempiere/db/postgresql** — 57 member file(s)
- **idempiere/doc/.settings** — 2 member file(s)
- **idempiere/doc/doc** — 2 member file(s)
- **idempiere/event.test/src** — 2 member file(s)
- **idempiere/javax.websocket-api.fragment/.settings** — 2 member file(s)
- **idempiere/migration-historic/252d-253a** — 3 member file(s)
- **idempiere/migration-historic/253a-253b** — 6 member file(s)
- **idempiere/migration-historic/253b-253d** — 2 member file(s)
- **idempiere/migration-historic/310-311** — 5 member file(s)
- **idempiere/migration-historic/311-312** — 7 member file(s)
- **idempiere/migration-historic/312-313** — 12 member file(s)
- **idempiere/migration-historic/313-314** — 16 member file(s)
- **idempiere/migration-historic/314-315** — 35 member file(s)
- **idempiere/migration-historic/315-316** — 16 member file(s)
- **idempiere/migration-historic/316-320** — 26 member file(s)
- **idempiere/migration-historic/320-330** — 46 member file(s)
- **idempiere/migration-historic/330-331b** — 87 member file(s)
- **idempiere/migration-historic/331b-340s** — 110 member file(s)
- **idempiere/migration-historic/340s-351a** — 172 member file(s)
- **idempiere/migration-historic/351a-352a** — 116 member file(s)
- **idempiere/migration-historic/352a-353a** — 240 member file(s)
- **idempiere/migration-historic/353a-354a** — 470 member file(s)
- **idempiere/migration-historic/354a-360lts** — 323 member file(s)
- **idempiere/migration-historic/360lts-i1.0a** — 446 member file(s)
- **idempiere/migration-historic/i1.0a-i1.0b** — 368 member file(s)
- **idempiere/migration-historic/i1.0b-i1.0c** — 74 member file(s)
- **idempiere/migration-historic/i1.0c** — 143 member file(s)
- **idempiere/migration-historic/i1.0z** — 82 member file(s)
- **idempiere/migration-historic/i2.0** — 134 member file(s)
- **idempiere/migration-historic/i2.0z** — 142 member file(s)
- **idempiere/migration-historic/i2.1** — 116 member file(s)
- **idempiere/migration-historic/i2.1z** — 78 member file(s)
- **idempiere/migration-historic/i3.1** — 88 member file(s)
- **idempiere/migration-historic/i3.1z** — 14 member file(s)
- **idempiere/migration-historic/reduce_repository** — 2 member file(s)
- **idempiere/migration-historic/src** — 8 member file(s)
- **idempiere/migration-historic/tools_migrate_with_insert** — 7 member file(s)
- **idempiere/migration/i4.1** — 98 member file(s)
- **idempiere/migration/i4.1z** — 46 member file(s)
- **idempiere/migration/i5.1** — 100 member file(s)
- **idempiere/migration/i5.1z** — 40 member file(s)
- **idempiere/migration/i6.1** — 22 member file(s)
- **idempiere/migration/i6.1z** — 10 member file(s)
- **idempiere/migration/i6.2** — 112 member file(s)
- **idempiere/migration/i6.2z** — 58 member file(s)
- **idempiere/migration/i7.1** — 60 member file(s)
- **idempiere/migration/i7.1z** — 178 member file(s)
- **idempiere/migration/i8.1z** — 42 member file(s)
- **idempiere/migration/i8.2** — 110 member file(s)
- **idempiere/migration/i8.2z** — 136 member file(s)
- **idempiere/migration/i9** — 158 member file(s)
- **idempiere/migration/iD10** — 314 member file(s)
- **idempiere/migration/iD11** — 274 member file(s)
- **idempiere/migration/iD12** — 228 member file(s)
- **idempiere/migration/iD13** — 176 member file(s)
- **idempiere/migration/processes_post_migration** — 8 member file(s)
- **idempiere/org.adempiere.base-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.base.callout/.settings** — 3 member file(s)
- **idempiere/org.adempiere.base.callout/src** — 48 member file(s)
- **idempiere/org.adempiere.base.process/.settings** — 3 member file(s)
- **idempiere/org.adempiere.base.process/src** — 197 member file(s)
- **idempiere/org.adempiere.base/.settings** — 3 member file(s)
- **idempiere/org.adempiere.base/META-INF** — 2 member file(s)
- **idempiere/org.adempiere.base/OSGI-INF** — 56 member file(s)
- **idempiere/org.adempiere.base/antlr** — 2 member file(s)
- **idempiere/org.adempiere.base/schema** — 10 member file(s)
- **idempiere/org.adempiere.base/src** — 2927 member file(s)
- **idempiere/org.adempiere.eclipse.equinox.http.servlet/.settings** — 3 member file(s)
- **idempiere/org.adempiere.eclipse.equinox.http.servlet/src** — 20 member file(s)
- **idempiere/org.adempiere.install/.maven.run** — 3 member file(s)
- **idempiere/org.adempiere.install/.settings** — 2 member file(s)
- **idempiere/org.adempiere.install/Adempiere** — 10 member file(s)
- **idempiere/org.adempiere.install/src** — 58 member file(s)
- **idempiere/org.adempiere.payment.processor-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.payment.processor/.settings** — 3 member file(s)
- **idempiere/org.adempiere.payment.processor/src** — 6 member file(s)
- **idempiere/org.adempiere.pipo-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.pipo.handlers/.settings** — 3 member file(s)
- **idempiere/org.adempiere.pipo.handlers/src** — 63 member file(s)
- **idempiere/org.adempiere.pipo/.settings** — 3 member file(s)
- **idempiere/org.adempiere.pipo/src** — 34 member file(s)
- **idempiere/org.adempiere.plugin.utils/.settings** — 3 member file(s)
- **idempiere/org.adempiere.plugin.utils/src** — 6 member file(s)
- **idempiere/org.adempiere.replication-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.replication.server-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.replication.server/.settings** — 3 member file(s)
- **idempiere/org.adempiere.replication.server/src** — 6 member file(s)
- **idempiere/org.adempiere.replication/.settings** — 3 member file(s)
- **idempiere/org.adempiere.replication/src** — 11 member file(s)
- **idempiere/org.adempiere.report.jasper-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.report.jasper.library/.settings** — 3 member file(s)
- **idempiere/org.adempiere.report.jasper.library/META-INF** — 3 member file(s)
- **idempiere/org.adempiere.report.jasper.library/resource** — 4 member file(s)
- **idempiere/org.adempiere.report.jasper/.settings** — 2 member file(s)
- **idempiere/org.adempiere.report.jasper/OSGI-INF** — 2 member file(s)
- **idempiere/org.adempiere.report.jasper/doc** — 83 member file(s)
- **idempiere/org.adempiere.report.jasper/src** — 16 member file(s)
- **idempiere/org.adempiere.report.jasper/test** — 3 member file(s)
- **idempiere/org.adempiere.server-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.server-feature/data** — 22 member file(s)
- **idempiere/org.adempiere.server-feature/jettyhome** — 12 member file(s)
- **idempiere/org.adempiere.server-feature/utils.unix** — 93 member file(s)
- **idempiere/org.adempiere.server-feature/utils.windows** — 56 member file(s)
- **idempiere/org.adempiere.server/.maven.run** — 3 member file(s)
- **idempiere/org.adempiere.server/.settings** — 2 member file(s)
- **idempiere/org.adempiere.server/OSGI-INF** — 6 member file(s)
- **idempiere/org.adempiere.server/resources** — 51 member file(s)
- **idempiere/org.adempiere.server/src** — 54 member file(s)
- **idempiere/org.adempiere.ui.zk-feature/.settings** — 2 member file(s)
- **idempiere/org.adempiere.ui.zk/.settings** — 3 member file(s)
- **idempiere/org.adempiere.ui.zk/OSGI-INF** — 38 member file(s)
- **idempiere/org.adempiere.ui.zk/WEB-INF** — 1013 member file(s)
- **idempiere/org.adempiere.ui.zk/css** — 3 member file(s)
- **idempiere/org.adempiere.ui.zk/html** — 14 member file(s)
- **idempiere/org.adempiere.ui.zk/images** — 4 member file(s)
- **idempiere/org.adempiere.ui.zk/js** — 2 member file(s)
- **idempiere/org.adempiere.ui.zk/zul** — 11 member file(s)
- **idempiere/org.adempiere.ui/.settings** — 3 member file(s)
- **idempiere/org.adempiere.ui/src** — 95 member file(s)
- **idempiere/org.apache.ecs/.settings** — 3 member file(s)
- **idempiere/org.apache.ecs/src** — 131 member file(s)
- **idempiere/org.compiere.db.oracle.provider/.settings** — 3 member file(s)
- **idempiere/org.compiere.db.oracle.provider/META-INF** — 2 member file(s)
- **idempiere/org.compiere.db.oracle.provider/src** — 5 member file(s)
- **idempiere/org.compiere.db.postgresql.provider/.settings** — 3 member file(s)
- **idempiere/org.compiere.db.postgresql.provider/META-INF** — 2 member file(s)
- **idempiere/org.compiere.db.postgresql.provider/src** — 6 member file(s)
- **idempiere/org.compiere.db.provider-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.eclipse.platform-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.equinox.p2.director-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.felix.webconsole-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.felix.webconsole/.settings** — 3 member file(s)
- **idempiere/org.idempiere.felix.webconsole/src** — 3 member file(s)
- **idempiere/org.idempiere.hazelcast.service-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.hazelcast.service/.settings** — 3 member file(s)
- **idempiere/org.idempiere.hazelcast.service/OSGI-INF** — 3 member file(s)
- **idempiere/org.idempiere.hazelcast.service/src** — 7 member file(s)
- **idempiere/org.idempiere.javadoc/.settings** — 2 member file(s)
- **idempiere/org.idempiere.jetty.osgi.boot.fragment/.settings** — 3 member file(s)
- **idempiere/org.idempiere.keikai/.settings** — 2 member file(s)
- **idempiere/org.idempiere.keikai/src** — 6 member file(s)
- **idempiere/org.idempiere.maven.to.p2/org.idempiere.maven.to.p2** — 6 member file(s)
- **idempiere/org.idempiere.maven.to.p2/org.idempiere.webservice.client** — 2 member file(s)
- **idempiere/org.idempiere.p2.targetplatform/.settings** — 2 member file(s)
- **idempiere/org.idempiere.p2/.settings** — 2 member file(s)
- **idempiere/org.idempiere.parent/.settings** — 2 member file(s)
- **idempiere/org.idempiere.printformat.editor/.settings** — 3 member file(s)
- **idempiere/org.idempiere.printformat.editor/src** — 8 member file(s)
- **idempiere/org.idempiere.tablepartition/.settings** — 3 member file(s)
- **idempiere/org.idempiere.tablepartition/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.tablepartition/src** — 6 member file(s)
- **idempiere/org.idempiere.test-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.test/.settings** — 4 member file(s)
- **idempiere/org.idempiere.test/OSGI-INF** — 3 member file(s)
- **idempiere/org.idempiere.test/src** — 180 member file(s)
- **idempiere/org.idempiere.ui.sso.oidc/.settings** — 3 member file(s)
- **idempiere/org.idempiere.ui.sso.oidc/src** — 2 member file(s)
- **idempiere/org.idempiere.webservices-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.webservices.client-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.webservices.resources/.settings** — 3 member file(s)
- **idempiere/org.idempiere.webservices.resources/src** — 9 member file(s)
- **idempiere/org.idempiere.webservices/.settings** — 3 member file(s)
- **idempiere/org.idempiere.webservices/META-INF** — 4 member file(s)
- **idempiere/org.idempiere.webservices/Notes** — 3 member file(s)
- **idempiere/org.idempiere.webservices/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.webservices/WEB-INF** — 52 member file(s)
- **idempiere/org.idempiere.webservices/testScripts** — 6 member file(s)
- **idempiere/org.idempiere.zk-feature/.settings** — 2 member file(s)
- **idempiere/org.idempiere.zk.billboard.chart/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.billboard.chart/src** — 4 member file(s)
- **idempiere/org.idempiere.zk.billboard/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.billboard/src** — 20 member file(s)
- **idempiere/org.idempiere.zk.breeze.theme/.settings** — 2 member file(s)
- **idempiere/org.idempiere.zk.breeze.theme/src** — 296 member file(s)
- **idempiere/org.idempiere.zk.datatable/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.datatable/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.zk.datatable/src** — 107 member file(s)
- **idempiere/org.idempiere.zk.extra/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.iceblue_c.theme/.settings** — 2 member file(s)
- **idempiere/org.idempiere.zk.iceblue_c.theme/src** — 300 member file(s)
- **idempiere/org.idempiere.zk.pivot/.settings** — 3 member file(s)
- **idempiere/org.idempiere.zk.pivot/OSGI-INF** — 2 member file(s)
- **idempiere/org.idempiere.zk.pivot/src** — 10 member file(s)
- **idempiere/utils_dev/oomph** — 3 member file(s)
- **idempiere/utils_dev/trl** — 6 member file(s)

## Technology Inventory

_C4 External System-level dependencies (RFC 0068 §61's Technology Inventory), each linked to its own detail page where one was compiled._

- PostgreSQL — used by: org.compiere.db.postgresql.provider/src/org/compiere/db/DB_PostgreSQL.java

## Runtime View

_Basic Runtime View (RFC 0068 §20) — real behavior, not structure. `SequenceDiagrams.md` (generated alongside this page) already renders every real compiled call/data-flow sequence (RFC 0041's `Calls` graph, RFC 0027's Transformation IR); this section links through rather than duplicating it. Naming *which* of those are the system's important business scenarios (RFC 0068's own examples: "Create Order", "Process Payment") needs either an LLM read of real intent or human curation — neither happens in this deterministic view, so no scenario names are invented here._

See [SequenceDiagrams.md](../../architecture/application/SequenceDiagrams.md) for the real compiled sequences.

## Data Architecture

_RFC 0068 §22 ("A major EKOS capability") — real compiled data stores and real compiled transformations/lineage; domain grouping, ownership, lifecycle, and data quality each say explicitly why they're not computed yet rather than being guessed at._

### Data Stores

2443 compiled data store(s); each table has its own page in the source data model, and the pipeline's tables are under the target section.

### Transformations & Lineage

See [SequenceDiagrams.md](../../architecture/application/SequenceDiagrams.md) for real compiled data-flow sequences (RFC 0027 Transformation IR). `TransformNode` source/sink nodes are cross-referenced to the Data Stores above (RFC 0075) whenever their raw `object_name` matches exactly one compiled table — see each store's read/write counts. A name matching zero or more than one table (e.g. the same unqualified name in two different schemas) is deliberately left unlinked rather than guessed at.

### Data Domains

- **org.adempiere.report.jasper/doc/Compiere_with_JasperReports** — pdf: table 1, pdf: table 2, pdf: table 3

_2440 compiled table name(s) have no schema qualifier and aren't grouped above._

### Ownership

_not yet computed for data objects — `OwnedBy` edges are compiled from git history (`git_analyzer.rs`), but only from a commit event to the contributor who authored it, never onto a `File`/`Table`/`Dataset` object; there's no compiled per-file ownership signal today for a data store to link to, even setting aside that `Table`/`Dataset` objects also aren't yet linked to the `File` they were defined in. Two real gaps, not one: (1) `git_analyzer.rs` would need to derive a per-file top-contributor relationship, the way it already derives per-file `CoupledWith` coupling; (2) a data store would need the same kind of name/evidence-path linkage RFC 0075 just built for `TransformNode`s, but against `File` objects instead._

### Lifecycle

_not yet computed — blocked on the same missing `Table`→`File` link Ownership above is (a real last-modified/commit-recency signal already exists per file via git history, RFC 0020's coupling analysis touches the same commit data, but nothing connects a compiled data store to the file whose history that would be)._

### Data Quality

_not yet computed — no data-quality signal (completeness, freshness, validation-rule pass/fail) is extractable from static DDL/transformation-logic recovery at all; this needs runtime data profiling (row counts, null rates, constraint violations against actual data), which is explicitly RFC 0068 §63 Phase 3 scope (runtime telemetry), not yet built._

## Open Questions

_Explicit knowledge gaps (RFC 0065 §17) — not errors, and not silently dropped: each entry below is something a deterministic pass found it could not resolve, evidence-backed like everything else on this page. Unless resolved, they stay here rather than being guessed at._

_No open architecture questions compiled._

## CI/CD Pipelines

### SonarQube

Triggers: `workflow_dispatch`

- **build**
  - actions/checkout@v4
  - Set up JDK 17
  - Set up Maven
  - Cache SonarQube packages
  - Cache Maven packages
  - Build and analyze

## Entity Relationships

```mermaid
erDiagram
    "b_bid" }o--|| "b_buyer" : references
    "c_projectissue" }o--|| "s_timeexpenseline" : references
    "MFA_Registration" }o--|| "MFA_Method" : references
    "c_orderline" }o--|| "m_promotion" : references
    "ad_importtemplateaccess" }o--|| "ad_importtemplate" : references
    "w_basket" }o--|| "m_pricelist" : references
    "dd_orderline" }o--|| "c_elementvalue" : references
    "pp_order" }o--|| "c_activity" : references
    "c_bpartner_location" }o--|| "c_bpartner" : references
    "t_inventoryvalue" }o--|| "ad_pinstance" : references
    "c_cyclephase" }o--|| "c_cyclestep" : references
    "c_projectline" }o--|| "m_production" : references
    "ad_userdef_field" }o--|| "ad_field" : references
    "i_asset" }o--|| "a_depreciation_table_header" : references
    "pa_reportcolumn" }o--|| "c_location" : references
    "c_tax_acct" }o--|| "c_validcombination" : references
    "c_docbasegroup" }o--|| "ad_org" : references
    "cm_accesslistrole" }o--|| "cm_accessprofile" : references
    "c_taxcategory_trl" }o--|| "ad_language" : references
    "ad_wf_activityresult" }o--|| "ad_wf_activity" : references
    "i_invoice" }o--|| "m_product" : references
    "hr_attribute" }o--|| "ad_rule" : references
    "hr_job" }o--|| "hr_job" : references
    "ad_column_trl" }o--|| "ad_language" : references
    "m_transaction" }o--|| "c_projectissue" : references
    "ad_val_rule" }o--|| "ad_org" : references
    "m_movement" }o--|| "m_warehouse" : references
    "pp_order_bomline_trl" }o--|| "ad_language" : references
    "c_period" }o--|| "ad_client" : references
    "AD_LabelCategory_Trl" }o--|| "AD_LabelCategory" : references
    "ad_fieldgroup_trl" }o--|| "ad_fieldgroup" : references
    "m_transactionallocation" }o--|| "m_attributesetinstance" : references
    "m_shippingtransactionline" }o--|| "c_uom" : references
    "c_recurring_run" }o--|| "c_project" : references
    "i_order" }o--|| "c_location" : references
    "ad_tree_favorite_node" }o--|| "ad_tree_favorite" : references
    "m_forecast" }o--|| "c_calendar" : references
    "m_lotctlexclude" }o--|| "ad_table" : references
    "c_landedcostallocation" }o--|| "m_inoutline" : references
    "ad_ref_list" }o--|| "ad_reference" : references
    "m_package" }o--|| "m_shipperlabels" : references
    "cm_media_server" }o--|| "cm_webproject" : references
    "pp_order_cost" }o--|| "pp_order" : references
    "ad_tablepartition" }o--|| "ad_table" : references
    "pp_cost_collector" }o--|| "m_attributesetinstance" : references
    "m_storagereservationlog" }o--|| "c_doctype" : references
    "m_pricelist_version" }o--|| "m_pricelist" : references
    "c_acctprocessor" }o--|| "c_acctschema" : references
    "pa_colorschema" }o--|| "ad_printcolor" : references
    "c_poskeylayout" }o--|| "ad_printcolor" : references
    "pp_order_node_asset" }o--|| "a_asset" : references
    "asp_clientexception" }o--|| "ad_tab" : references
    "u_rolemenu" }o--|| "ad_role" : references
    "c_salesregion_trl" }o--|| "c_salesregion" : references
    "c_dunningrunline" }o--|| "c_invoice" : references
    "c_invoicebatchline" }o--|| "c_project" : references
    "ad_userdef_win" }o--|| "ad_language" : references
    "c_pos" }o--|| "c_bpartner" : references
    "fact_reconciliation" }o--|| "fact_acct" : references
    "m_attributeinstanceline" }o--|| "ad_org" : references
    "m_promotiongroupline" }o--|| "m_promotiongroup" : references
    "c_bankaccount_acct" }o--|| "c_acctschema" : references
    "pa_reportsource" }o--|| "pa_reportline" : references
    "c_channel" }o--|| "ad_printcolor" : references
    "ad_package_exp_common" }o--|| "ad_reportview" : references
    "m_operationresource" }o--|| "m_productoperation" : references
    "pp_order_node" }o--|| "ad_column" : references
    "ad_workbenchwindow" }o--|| "ad_entitytype" : references
    "dd_orderline" }o--|| "m_locator" : references
    "c_cashline" }o--|| "c_bankaccount" : references
    "ad_password_history" }o--|| "ad_user" : references
    "ad_taskinstance" }o--|| "ad_client" : references
    "r_requesttypeupdates" }o--|| "r_requesttype" : references
    "ad_column" }o--|| "ad_entitytype" : references
    "pa_documentstatus" }o--|| "ad_window" : references
    "ad_zoomcondition" }o--|| "ad_table" : references
    "c_recurringgroup" }o--|| "ad_user" : references
    "ad_private_access" }o--|| "ad_table" : references
    "i_bankstatement" }o--|| "c_charge" : references
    "c_countrygroupcountry" }o--|| "ad_user" : references
    "pa_goalrestriction" }o--|| "pa_goal" : references
    "asp_workflow" }o--|| "asp_level" : references
    "m_substitute" }o--|| "ad_client" : references
    "c_element" }o--|| "ad_tree" : references
    "i_fixedasset" }o--|| "a_asset_class" : references
    "m_promotionline" }o--|| "m_promotion" : references
    "c_projectissuema" }o--|| "c_projectissue" : references
    "ad_toolbarbuttonrestrict" }o--|| "ad_toolbarbutton" : references
    "i_bankstatement" }o--|| "c_invoice" : references
    "asp_form" }o--|| "asp_level" : references
    "c_invoice" }o--|| "c_cashplanline" : references
    "ad_broadcastmessage_trl" }o--|| "ad_broadcastmessage" : references
    "c_activity_trl" }o--|| "c_activity" : references
    "c_taxdeclarationline" }o--|| "c_allocationline" : references
    "dd_order" }o--|| "m_warehouse" : references
    "ad_recentitem" }o--|| "ad_role" : references
    "ad_workflowprocessorlog" }o--|| "ad_workflowprocessor" : references
    "u_posterminal" }o--|| "c_bankaccount" : references
    "c_docbasegroup" }o--|| "ad_user" : references
    "r_requestprocessor_route" }o--|| "ad_user" : references
    "ad_inforelated" }o--|| "ad_infocolumn" : references
    "ad_role" }o--|| "ad_tree" : references
    "hr_period" }o--|| "hr_payroll" : references
    "m_inout" }o--|| "c_elementvalue" : references
    "m_inventory" }o--|| "c_campaign" : references
    "mfa_registration" }o--|| "mfa_method" : references
    "ad_client" }o--|| "ad_language" : references
    "ad_scheduler" }o--|| "ad_process" : references
    "m_costdetail" }o--|| "c_acctschema" : references
    "ad_treenode" }o--|| "ad_tree" : references
    "m_transaction" }o--|| "m_product" : references
    "r_request" }o--|| "ad_role" : references
    "ad_package_exp_common" }o--|| "ad_role" : references
    "s_resource" }o--|| "m_warehouse" : references
    "ad_column_trl" }o--|| "ad_column" : references
    "ad_form" }o--|| "ad_entitytype" : references
    "C_AddressValidation" }o--|| "C_AddressValidationCfg" : references
    "ad_workflow_access" }o--|| "ad_org" : references
    "c_addresstransaction" }o--|| "c_location" : references
    "ad_importtemplate" }o--|| "ad_org" : references
    "ad_userbpaccess" }o--|| "ad_user" : references
    "ad_sequence_audit" }o--|| "ad_client" : references
    "t_replenish" }o--|| "c_doctype" : references
    "ad_process_para" }o--|| "ad_element" : references
    "c_invoice" }o--|| "c_activity" : references
    "m_costdetail" }o--|| "m_product" : references
    "i_fajournal" }o--|| "c_acctschema" : references
    "i_productplanning" }o--|| "s_resource" : references
    "c_project" }o--|| "c_campaign" : references
    "ad_document_action_access" }o--|| "ad_ref_list" : references
    "ad_toolbarbuttonrestrict" }o--|| "ad_tab" : references
    "gl_journalline" }o--|| "c_currency" : references
    "ad_ctxhelpsuggestion" }o--|| "ad_ctxhelp" : references
    "c_bp_bankaccount" }o--|| "c_bank" : references
    "ad_find" }o--|| "ad_column" : references
    "c_city" }o--|| "ad_org" : references
    "c_orderline" }o--|| "c_tax" : references
    "pa_reportsource" }o--|| "c_activity" : references
    "m_demanddetail" }o--|| "m_demandline" : references
    "ad_tab" }o--|| "ad_window" : references
    "i_movement" }o--|| "m_movement" : references
    "ad_importtemplateaccess" }o--|| "ad_role" : references
    "testuu_trl" }o--|| "testuu" : references
    "ad_issue" }o--|| "a_asset" : references
    "c_bp_shippingacct" }o--|| "c_bpartner_location" : references
    "c_addresstransaction" }o--|| "ad_client" : references
    "ad_schedulerlog" }o--|| "ad_scheduler" : references
    "ad_infocolumn" }o--|| "ad_entitytype" : references
    "c_recurring" }o--|| "c_project" : references
    "c_project" }o--|| "c_bpartner_location" : references
    "m_inventoryline" }o--|| "m_inventoryline" : references
    "ad_fieldsuggestion" }o--|| "ad_user" : references
    "m_packageline" }o--|| "m_product" : references
    "c_bankstatementline" }o--|| "c_invoice" : references
    "pp_product_planning" }o--|| "ad_user" : references
    "c_commission" }o--|| "c_bpartner" : references
    "gl_category_trl" }o--|| "ad_client" : references
    "a_asset_group_acct" }o--|| "a_depreciation_method" : references
    "c_validcombination" }o--|| "c_salesregion" : references
    "a_asset" }o--|| "c_project" : references
    "i_inventory" }o--|| "m_inventoryline" : references
    "ad_chartdatasource" }o--|| "ad_table" : references
    "c_bp_employee_acct" }o--|| "c_bpartner" : references
    "ad_userdef_info_column" }o--|| "ad_reference" : references
    "c_elementvalue" }o--|| "ad_org" : references
    "a_asset_delivery" }o--|| "m_inoutline" : references
    "w_basket" }o--|| "ad_user" : references
    "m_promotionprecondition" }o--|| "c_bp_group" : references
    "b_sellerfunds" }o--|| "b_seller" : references
    "m_promotiondistribution" }o--|| "m_promotionline" : references
    "a_registration" }o--|| "m_product" : references
    "c_paymentallocate" }o--|| "c_payment" : references
    "ad_printformatitem" }o--|| "ad_printgraph" : references
    "s_training_class" }o--|| "s_training" : references
    "ad_task" }o--|| "ad_client" : references
    "ad_ldapprocessor" }o--|| "ad_user" : references
    "k_index" }o--|| "ad_table" : references
    "m_bp_price" }o--|| "c_bpartner" : references
    "w_store" }o--|| "c_paymentterm" : references
    "cm_broadcastserver" }o--|| "cm_webproject" : references
    "c_payment" }o--|| "c_activity" : references
    "ad_window_trl" }o--|| "ad_language" : references
    "ad_verifymigration" }o--|| "ad_org" : references
    "s_timeexpenseline" }o--|| "c_project" : references
    "ad_replication_log" }o--|| "ad_replication_run" : references
    "a_asset_change" }o--|| "c_location" : references
    "r_issueknown" }o--|| "r_issuestatus" : references
    "c_commissionline" }o--|| "c_salesregion" : references
    "ad_viewcolumn" }o--|| "ad_viewcomponent" : references
    "c_tax" }o--|| "c_taxprovider" : references
    "c_paymenttransaction" }o--|| "c_currency" : references
    "m_changerequest" }o--|| "m_changenotice" : references
    "i_invoice" }o--|| "ad_user" : references
    "c_landedcostallocation" }o--|| "m_costelement" : references
    "c_conversion_rate" }o--|| "ad_client" : references
    "c_withholding_acct" }o--|| "c_withholding" : references
    "ad_field" }o--|| "ad_column" : references
    "r_request" }o--|| "c_project" : references
    "c_charge" }o--|| "c_bpartner" : references
    "m_demand" }o--|| "c_calendar" : references
    "i_fajournal" }o--|| "ad_org" : references
    "w_store" }o--|| "ad_client" : references
    "m_inout" }o--|| "c_invoice" : references
    "ad_ref_table" }o--|| "ad_reference" : references
    "c_bp_customer_acct" }o--|| "c_bpartner" : references
    "pp_order" }o--|| "c_doctype" : references
    "dd_order" }o--|| "c_bpartner" : references
    "b_buyerfunds" }o--|| "b_buyer" : references
    "t_inventoryvalue" }o--|| "m_warehouse" : references
    "w_store" }o--|| "m_warehouse" : references
    "dd_orderline" }o--|| "c_project" : references
    "pa_reportsource" }o--|| "c_location" : references
    "m_rma" }o--|| "m_inout" : references
    "gl_budgetcontrol" }o--|| "c_acctschema" : references
    "pp_order_workflow" }o--|| "ad_wf_responsible" : references
    "m_production" }o--|| "pp_product_bom" : references
    "m_inventory" }o--|| "m_inventory" : references
    "AD_Process_DrillRule_Para" }o--|| "AD_Process_DrillRule" : references
    "c_revenuerecognition_plan" }o--|| "c_acctschema" : references
    "c_dunningrunentry" }o--|| "c_dunninglevel" : references
    "s_timeexpenseline" }o--|| "s_resourceassignment" : references
    "m_inventory" }o--|| "m_perpetualinv" : references
    "hr_year" }o--|| "c_year" : references
    "ad_wf_activity" }o--|| "ad_message" : references
    "fact_acct_summary" }o--|| "ad_org" : references
    "m_shippingtransaction" }o--|| "c_bpartner_location" : references
    "c_order" }o--|| "c_cashplanline" : references
    "ad_note" }o--|| "ad_table" : references
    "a_asset_addition" }o--|| "m_inoutline" : references
    "pp_mrp" }o--|| "m_requisition" : references
    "ad_note" }o--|| "ad_broadcastmessage" : references
    "ad_userdef_proc_parameter" }o--|| "ad_process_para" : references
    "ad_tablepartition" }o--|| "ad_tablepartition" : references
    "c_pos" }o--|| "c_poskeylayout" : references
    "i_movement" }o--|| "c_campaign" : references
    "fact_acct" }o--|| "c_location" : references
    "m_attribute" }o--|| "ad_reference" : references
    "c_invoicebatch" }o--|| "c_conversiontype" : references
    "pa_documentstatus" }o--|| "ad_form" : references
    "ad_verifymigration" }o--|| "ad_pinstance" : references
    "m_inoutlinema" }o--|| "m_attributesetinstance" : references
    "hr_movement" }o--|| "hr_concept_category" : references
    "cm_container_trl" }o--|| "cm_container" : references
    "c_acctschema_element" }o--|| "c_project" : references
    "c_order" }o--|| "ad_org" : references
    "c_paymenttransaction" }o--|| "c_elementvalue" : references
    "c_taxprovidercfg" }o--|| "ad_client" : references
    "t_inventoryvalue" }o--|| "m_attributesetinstance" : references
    "pa_dashboardpreference" }o--|| "ad_user" : references
    "c_poskey" }o--|| "ad_image" : references
    "gl_category_trl" }o--|| "ad_user" : references
    "ad_tablevalrule" }o--|| "ad_user" : references
    "m_inout" }o--|| "c_doctype" : references
    "ad_reportview_column" }o--|| "ad_user" : references
    "cm_chat" }o--|| "ad_table" : references
    "i_order" }o--|| "c_charge" : references
    "c_bankaccount_acct" }o--|| "c_bankaccount" : references
    "ad_task_access" }o--|| "ad_org" : references
    "m_distributionrunline" }o--|| "m_distributionlist" : references
    "ad_scheduler" }o--|| "ad_schedule" : references
    "m_demand" }o--|| "c_year" : references
    "c_ordersource" }o--|| "ad_user" : references
    "m_pricelist_trl" }o--|| "ad_language" : references
    "m_movement" }o--|| "dd_order" : references
    "c_paymenttransaction" }o--|| "c_activity" : references
    "ad_impformat" }o--|| "ad_table" : references
    "i_fajournal" }o--|| "c_doctype" : references
    "c_revenuerecognition_plan" }o--|| "c_revenuerecognition" : references
    "ad_modification" }o--|| "ad_entitytype" : references
    "m_qualitytestresult" }o--|| "m_attributesetinstance" : references
    "ad_ctxhelpsuggestion" }o--|| "ad_language" : references
    "c_year" }o--|| "ad_org" : references
    "ad_password_history" }o--|| "ad_org" : references
    "ad_field_trl" }o--|| "ad_field" : references
    "m_productprice" }o--|| "m_product" : references
    "ad_clientshare" }o--|| "ad_table" : references
    "m_product" }o--|| "r_mailtext" : references
    "k_entry" }o--|| "k_source" : references
    "c_bp_group_acct" }o--|| "c_acctschema" : references
    "s_training_class" }o--|| "m_product" : references
    "m_discountschemaline" }o--|| "m_product_category" : references
    "ad_printform" }o--|| "r_mailtext" : references
    "m_movement" }o--|| "c_bpartner" : references
    "ad_tree_favorite" }o--|| "ad_user" : references
    "imp_processorparameter" }o--|| "imp_processor" : references
    "pa_reportcolumn" }o--|| "c_campaign" : references
    "pa_dashboardcontent" }o--|| "ad_role" : references
    "i_gljournal" }o--|| "c_acctschema" : references
    "m_shipperpackaging" }o--|| "m_shipperpackagingcfg" : references
    "hr_payrollconcept" }o--|| "hr_concept" : references
    "m_transaction" }o--|| "m_productionline" : references
    "c_invoiceline" }o--|| "c_orderline" : references
    "ad_changelog" }o--|| "ad_column" : references
    "hr_attribute" }o--|| "hr_department" : references
    "m_costhistory" }o--|| "m_costdetail" : references
    "c_recurring_run" }o--|| "c_invoice" : references
    "ad_task_trl" }o--|| "ad_language" : references
    "hr_process" }o--|| "ad_workflow" : references
    "ad_userpreference" }o--|| "ad_client" : references
    "ad_userdef_theme_detail" }o--|| "ad_org" : references
    "c_dunningrunentry" }o--|| "ad_user" : references
    "ad_attribute" }o--|| "ad_val_rule" : references
    "ad_user" }o--|| "ad_image" : references
    "m_rma" }o--|| "c_currency" : references
    "k_comment" }o--|| "ad_session" : references
    "ad_accesslog" }o--|| "ad_column" : references
    "ad_statuslineusedin" }o--|| "ad_table" : references
    "c_projectline" }o--|| "c_projectphase" : references
    "m_product" }o--|| "s_resource" : references
    "asp_clientexception" }o--|| "ad_process" : references
    "c_order" }o--|| "c_currency" : references
    "c_dunninglevel" }o--|| "c_dunning" : references
    "c_currency" }o--|| "ad_client" : references
    "c_tax" }o--|| "c_country" : references
    "hr_movement" }o--|| "c_campaign" : references
    "t_transaction" }o--|| "m_attributesetinstance" : references
    "i_invoice" }o--|| "c_invoiceline" : references
    "a_asset_change" }o--|| "a_asset_addition" : references
    "ad_workflow" }o--|| "s_resource" : references
    "c_greeting_trl" }o--|| "c_greeting" : references
    "ad_tab_trl" }o--|| "ad_language" : references
    "c_payschedule" }o--|| "c_paymentterm" : references
    "c_landedcostallocation" }o--|| "c_invoiceline" : references
    "c_cashbook_acct" }o--|| "c_cashbook" : references
    "ad_process_access" }o--|| "ad_client" : references
    "gl_journalline" }o--|| "c_validcombination" : references
    "c_cashplanline" }o--|| "m_product" : references
    "asp_process_para" }o--|| "asp_process" : references
    "c_campaign_trl" }o--|| "ad_user" : references
    "m_shippingtransaction" }o--|| "m_shipperpackaging" : references
    "ad_reportview_column" }o--|| "ad_org" : references
    "m_attributevalue" }o--|| "m_attribute" : references
    "c_paymentallocate" }o--|| "c_allocationline" : references
    "c_tax" }o--|| "c_taxcategory" : references
    "pa_ratioelement" }o--|| "c_elementvalue" : references
    "i_payment" }o--|| "c_invoice" : references
    "c_invoicebatch" }o--|| "ad_user" : references
    "ad_tab" }o--|| "ad_process" : references
    "ad_archive" }o--|| "c_bpartner" : references
    "ad_note" }o--|| "ad_wf_activity" : references
    "u_posterminal" }o--|| "ad_user" : references
    "pa_goal" }o--|| "pa_goal" : references
    "ad_image" }o--|| "ad_entitytype" : references
    "ad_printformat_trl" }o--|| "ad_printformat" : references
    "r_issueknown" }o--|| "r_issuerecommendation" : references
    "hr_concept" }o--|| "ad_reference" : references
    "r_request" }o--|| "c_payment" : references
    "m_production" }o--|| "c_orderline" : references
    "ad_wf_node" }o--|| "c_bpartner" : references
    "ad_treebar" }o--|| "ad_user" : references
    "hr_movement" }o--|| "c_elementvalue" : references
    "dd_order" }o--|| "c_project" : references
    "hr_movement" }o--|| "c_projectphase" : references
    "ad_role" }o--|| "ad_org" : references
    "ad_table" }o--|| "ad_val_rule" : references
    "ad_orginfo" }o--|| "ad_image" : references
    "ad_process_drillrule" }o--|| "ad_printformat" : references
    "ad_alertprocessorlog" }o--|| "ad_alertprocessor" : references
    "pa_reportcolumn" }o--|| "c_activity" : references
    "ad_sequence" }o--|| "ad_client" : references
    "cm_chatupdate" }o--|| "cm_chat" : references
    "m_replenish" }o--|| "m_product" : references
    "c_bankaccount_acct" }o--|| "c_validcombination" : references
    "a_asset_transfer" }o--|| "c_validcombination" : references
    "ad_userdef_win" }o--|| "ad_user" : references
    "m_lotctlexclude" }o--|| "m_lotctl" : references
    "pp_order_bom" }o--|| "pp_order" : references
    "ad_reportview" }o--|| "ad_table" : references
    "i_fajournal" }o--|| "c_elementvalue" : references
    "m_locator" }o--|| "ad_org" : references
    "pa_reportsource" }o--|| "c_project" : references
    "ad_menu" }o--|| "ad_task" : references
    "c_bpartner_product" }o--|| "m_product" : references
    "fact_acct" }o--|| "a_asset" : references
    "cm_cstage" }o--|| "cm_cstage" : references
    "cm_webaccesslog" }o--|| "cm_media" : references
    "ad_infocolumn" }o--|| "ad_style" : references
    "m_package" }o--|| "c_currency" : references
    "c_order" }o--|| "c_doctype" : references
    "pa_documentstatus_trl" }o--|| "ad_language" : references
    "a_asset_acct" }o--|| "a_depreciation" : references
    "c_bankaccountdoc" }o--|| "ad_printformat" : references
    "c_orderline" }o--|| "c_projectphase" : references
    "c_rfq" }o--|| "ad_user" : references
    "ad_ref_list" }o--|| "ad_client" : references
    "ad_statuslineusedin" }o--|| "ad_client" : references
    "ad_archive" }o--|| "ad_process" : references
    "ad_replication" }o--|| "ad_client" : references
    "AD_LabelAssignment" }o--|| "AD_Label" : references
    "ad_issue" }o--|| "r_request" : references
    "c_order" }o--|| "c_project" : references
    "ad_sequence_audit" }o--|| "ad_org" : references
    "c_cashplanline" }o--|| "c_bpartner" : references
    "pp_mrp" }o--|| "m_product" : references
    "c_project" }o--|| "c_paymentterm" : references
    "i_pricelist" }o--|| "c_bpartner" : references
    "fact_acct" }o--|| "c_tax" : references
    "ad_orginfo" }o--|| "c_cashbook" : references
    "ad_package_exp_detail" }o--|| "ad_reportview" : references
    "ad_package_exp_detail" }o--|| "ad_table" : references
    "i_asset" }o--|| "c_bpartner" : references
    "ad_sequence_audit" }o--|| "ad_table" : references
    "AD_AuthorizationAccount" }o--|| "AD_AuthorizationCredential" : references
    "i_fajournal" }o--|| "c_validcombination" : references
    "c_salesregion" }o--|| "ad_user" : references
    "c_allocationline" }o--|| "c_invoice" : references
    "r_contactinterest" }o--|| "ad_user" : references
    "c_cashplanline" }o--|| "c_campaign" : references
    "r_requestaction" }o--|| "c_payment" : references
    "w_mailmsg_trl" }o--|| "ad_language" : references
    "ad_package_exp_common" }o--|| "ad_window" : references
    "pp_order_bomline" }o--|| "ad_user" : references
    "i_productplanning" }o--|| "pp_product_planning" : references
    "c_paymenttransaction" }o--|| "c_project" : references
    "cm_chattypeupdate" }o--|| "ad_user" : references
    "c_countrygroup" }o--|| "ad_org" : references
    "c_order" }o--|| "c_paymentterm" : references
    "hr_payroll" }o--|| "hr_contract" : references
    "w_advertisement" }o--|| "c_bpartner" : references
    "c_project" }o--|| "ad_client" : references
    "i_asset" }o--|| "c_bpartner_location" : references
    "c_bpartner_location" }o--|| "ad_org" : references
    "ad_wf_node" }o--|| "ad_task" : references
    "ad_chart" }o--|| "ad_entitytype" : references
    "t_inventoryvalue" }o--|| "m_product" : references
    "pp_order_cost" }o--|| "m_product" : references
    "i_order" }o--|| "c_campaign" : references
    "ad_menu" }o--|| "ad_infowindow" : references
    "c_paymentprocessor" }o--|| "c_bankaccount" : references
    "m_shipperpickuptypes" }o--|| "m_shipperpickuptypescfg" : references
    "a_asset_acct" }o--|| "c_acctschema" : references
    "m_productionline" }o--|| "m_attributesetinstance" : references
    "pp_mrp" }o--|| "m_forecastline" : references
    "c_bpartner" }o--|| "ad_image" : references
    "pp_order" }o--|| "pp_product_bom" : references
    "cm_container" }o--|| "cm_container" : references
    "c_revenuerecognition_plan" }o--|| "c_currency" : references
    "m_inoutconfirm" }o--|| "m_inventory" : references
    "pa_reportcolumn" }o--|| "c_salesregion" : references
    "ad_chartdatasource" }o--|| "ad_chart" : references
    "ad_pinstance" }o--|| "ad_user" : references
    "a_asset_reval_entry" }o--|| "c_doctype" : references
    "gl_distributionline" }o--|| "c_project" : references
    "ad_style" }o--|| "ad_entitytype" : references
    "ad_workbench" }o--|| "ad_column" : references
    "pp_order_node" }o--|| "ad_process" : references
    "c_revenuerecog_service" }o--|| "c_revenuerecognition" : references
    "ad_process" }o--|| "ad_form" : references
    "c_projectline" }o--|| "c_order" : references
    "m_storageonhand" }o--|| "m_product" : references
    "ad_column" }o--|| "pa_dashboardcontent" : references
    "r_categoryupdates" }o--|| "ad_user" : references
    "pa_reportcolumn" }o--|| "c_bpartner" : references
    "pa_goal" }o--|| "pa_colorschema" : references
    "m_transaction" }o--|| "m_inventoryline" : references
    "c_jobassignment" }o--|| "ad_user" : references
    "dd_networkdistributionline" }o--|| "m_warehouse" : references
    "pp_product_planning" }o--|| "ad_workflow" : references
    "m_movement" }o--|| "ad_org" : references
    "asp_window" }o--|| "asp_level" : references
    "gl_journalline" }o--|| "c_activity" : references
    "c_conversion_rate" }o--|| "ad_org" : references
    "hr_employee" }o--|| "c_activity" : references
    "fact_acct_summary" }o--|| "m_product" : references
    "m_distributionlistline" }o--|| "c_bpartner" : references
    "pp_cost_collector" }o--|| "ad_user" : references
    "c_bank" }o--|| "c_location" : references
    "pp_cost_collector" }o--|| "pp_cost_collector" : references
    "m_productionlinema" }o--|| "m_productionline" : references
    "m_productionlinema" }o--|| "m_attributesetinstance" : references
    "c_doctype" }o--|| "gl_category" : references
    "ad_process_access" }o--|| "ad_role" : references
    "ad_treenodeu3" }o--|| "ad_tree" : references
    "ad_printformat" }o--|| "ad_window" : references
    "ad_recentitem" }o--|| "ad_window" : references
    "a_asset_transfer" }o--|| "a_asset" : references
    "ws_webservice_para" }o--|| "ws_webservicetype" : references
    "a_asset_info_fin" }o--|| "a_asset" : references
    "a_asset" }o--|| "c_location" : references
    "c_withholding" }o--|| "c_bpartner" : references
    "c_bpartner" }o--|| "c_paymentterm" : references
    "a_asset_reval_entry" }o--|| "c_period" : references
    "ad_user" }o--|| "r_mailtext" : references
    "m_transactionallocation" }o--|| "m_transaction" : references
    "qm_specificationline" }o--|| "m_attribute" : references
    "r_requestprocessor_route" }o--|| "r_requesttype" : references
    "ad_package_exp_common" }o--|| "ad_workflow" : references
    "m_freight" }o--|| "m_shipper" : references
    "c_invoiceline" }o--|| "c_campaign" : references
    "ad_alertrecipient" }o--|| "ad_role" : references
    "ad_usermail" }o--|| "r_mailtext" : references
    "i_payment" }o--|| "c_charge" : references
    "m_product_category" }o--|| "ad_printcolor" : references
    "fact_acct" }o--|| "c_salesregion" : references
    "c_pospayment" }o--|| "c_payment" : references
    "ad_field" }o--|| "ad_val_rule" : references
    "r_issueknown" }o--|| "r_request" : references
    "ad_package_exp_common" }o--|| "ad_menu" : references
    "ad_userdef_field" }o--|| "ad_reference" : references
    "i_fajournal" }o--|| "c_uom" : references
    "ad_record_access" }o--|| "ad_role" : references
    "c_orderline" }o--|| "c_order" : references
    "c_campaign_trl" }o--|| "ad_org" : references
    "pa_reportcolumn" }o--|| "c_elementvalue" : references
    "pp_order" }o--|| "c_project" : references
    "c_acctschema" }o--|| "ad_client" : references
    "ad_menu" }o--|| "ad_workbench" : references
    "m_edi" }o--|| "m_product" : references
    "u_webmenu" }o--|| "u_webmenu" : references
    "cm_webaccesslog" }o--|| "ad_user" : references
    "ad_field" }o--|| "ad_tab" : references
    "ad_package_exp_detail" }o--|| "ad_window" : references
    "ad_chart_trl" }o--|| "ad_language" : references
    "ad_clientshare" }o--|| "ad_client" : references
    "c_recurring_run" }o--|| "c_order" : references
    "r_request" }o--|| "ad_user" : references
    "c_rfqline" }o--|| "m_product" : references
    "m_package" }o--|| "m_shipperpackaging" : references
    "hr_period" }o--|| "hr_year" : references
    "ad_sequence_audit" }o--|| "ad_sequence" : references
    "a_asset_addition" }o--|| "m_matchinv" : references
    "c_cashline" }o--|| "c_invoice" : references
    "c_pos" }o--|| "c_doctype" : references
    "gl_journalbatch" }o--|| "c_doctype" : references
    "pp_order_node" }o--|| "s_resource" : references
    "c_activity_trl" }o--|| "ad_language" : references
    "c_withholding" }o--|| "c_paymentterm" : references
    "c_invoice" }o--|| "c_order" : references
    "c_bpartner" }o--|| "c_bpartner" : references
    "i_conversion_rate" }o--|| "c_conversiontype" : references
    "ad_broadcastmessage_trl" }o--|| "ad_user" : references
    "c_revenuerecognition_run" }o--|| "gl_journal" : references
    "ad_importtemplateaccess" }o--|| "ad_client" : references
    "a_asset_addition" }o--|| "m_attributesetinstance" : references
    "m_inoutlineconfirm" }o--|| "m_inventoryline" : references
    "c_depositbatch" }o--|| "c_doctype" : references
    "testuu" }o--|| "ad_user" : references
    "ad_printlabelline_trl" }o--|| "ad_language" : references
    "m_freight" }o--|| "c_country" : references
    "c_currency_acct" }o--|| "c_validcombination" : references
    "c_validcombination" }o--|| "c_bpartner" : references
    "ad_wf_node_para" }o--|| "ad_wf_node" : references
    "c_paymenttransaction" }o--|| "ad_org" : references
    "c_order" }o--|| "m_shipper" : references
    "m_rma" }o--|| "m_rma" : references
    "r_requestaction" }o--|| "r_group" : references
    "i_order" }o--|| "m_shipper" : references
    "m_inventorylinema" }o--|| "m_inventoryline" : references
    "ad_workbench" }o--|| "ad_entitytype" : references
    "ad_schedulerrecipient" }o--|| "ad_authorizationaccount" : references
    "t_distributionrundetail" }o--|| "m_distributionrunline" : references
    "r_requestaction" }o--|| "c_project" : references
    "ad_user" }o--|| "ad_org" : references
    "i_fajournal" }o--|| "c_activity" : references
    "c_bp_group" }o--|| "m_discountschema" : references
    "ad_userdef_info_column" }o--|| "ad_style" : references
    "pa_report" }o--|| "ad_process" : references
    "c_validcombination" }o--|| "c_activity" : references
    "c_conversion_rate" }o--|| "c_currency" : references
    "ad_ctxhelpsuggestion" }o--|| "ad_client" : references
    "m_cost" }o--|| "ad_client" : references
    "m_discountschemaline" }o--|| "m_product" : references
    "pp_order_workflow" }o--|| "ad_entitytype" : references
    "m_product_po" }o--|| "m_product" : references
    "c_landedcost" }o--|| "m_product" : references
    "ad_pinstance" }o--|| "ad_printformat" : references
    "ad_printformatitem" }o--|| "ad_printcolor" : references
    "ad_scheduler" }o--|| "ad_printformat" : references
    "ad_treenodebp" }o--|| "ad_tree" : references
    "i_fajournal" }o--|| "gl_journalbatch" : references
    "c_country" }o--|| "c_country" : references
    "c_location" }o--|| "c_country" : references
    "dd_orderline" }o--|| "c_charge" : references
    "ad_column_access" }o--|| "ad_table" : references
    "ad_wf_node" }o--|| "ad_image" : references
    "c_tax" }o--|| "c_region" : references
    "c_order" }o--|| "c_conversiontype" : references
    "hr_attribute" }o--|| "c_bpartner" : references
    "pp_order_bomline" }o--|| "pp_order_bom" : references
    "c_commissiondetail" }o--|| "c_currency" : references
    "ad_process_drillrule" }o--|| "ad_reportview" : references
    "m_costqueue" }o--|| "m_attributesetinstance" : references
    "a_registrationproduct" }o--|| "a_registrationattribute" : references
    "c_rfqresponseline" }o--|| "c_rfqline" : references
    "pa_reportsource" }o--|| "c_campaign" : references
    "c_validcombination" }o--|| "c_acctschema" : references
    "m_rmaline" }o--|| "m_rmaline" : references
    "ad_process_drillrule_trl" }o--|| "ad_process_drillrule" : references
    "w_basketline" }o--|| "w_basket" : references
    "gl_journalline" }o--|| "gl_journal" : references
    "ad_changelog" }o--|| "ad_session" : references
    "cm_mediadeploy" }o--|| "cm_media" : references
    "m_storageonhand" }o--|| "m_attributesetinstance" : references
    "b_offer" }o--|| "b_topic" : references
    "mfa_registration" }o--|| "ad_user" : references
    "ad_impformat_row" }o--|| "ad_impformat" : references
    "pa_goalrestriction" }o--|| "c_bp_group" : references
    "m_product_qualitytest" }o--|| "m_product" : references
    "c_tax_acct" }o--|| "c_tax" : references
    "r_issuesystem" }o--|| "a_asset" : references
    "r_request" }o--|| "r_group" : references
    "c_payselectionline" }o--|| "c_payselectioncheck" : references
    "cm_accesslistbpgroup" }o--|| "cm_accessprofile" : references
    "pa_benchmarkdata" }o--|| "pa_benchmark" : references
    "pp_product_bomline_trl" }o--|| "pp_product_bomline" : references
    "c_city" }o--|| "c_country" : references
    "m_product_category_acct" }o--|| "c_acctschema" : references
    "r_requestupdates" }o--|| "ad_user" : references
    "m_costdetail" }o--|| "c_projectissue" : references
    "c_depositbatchline" }o--|| "c_payment" : references
    "i_fajournal" }o--|| "gl_category" : references
    "a_asset_addition" }o--|| "c_invoiceline" : references
    "s_timeexpenseline" }o--|| "c_uom" : references
    "a_asset_acct" }o--|| "a_asset" : references
    "m_promotionprecondition" }o--|| "c_bpartner" : references
    "c_payselectioncheck" }o--|| "c_payment" : references
    "ad_chartdatasource_trl" }o--|| "ad_language" : references
    "ad_inforelated" }o--|| "ad_entitytype" : references
    "m_requisition" }o--|| "c_doctype" : references
    "m_shippingtransaction" }o--|| "m_warehouse" : references
    "m_movementline" }o--|| "m_movement" : references
    "ad_workflow_access" }o--|| "ad_client" : references
    "m_demanddetail" }o--|| "c_orderline" : references
    "pp_mrp" }o--|| "dd_order" : references
    "pa_reportsource" }o--|| "c_elementvalue" : references
    "hr_concept" }o--|| "hr_job" : references
    "ad_task_access" }o--|| "ad_client" : references
    "ad_infowindow" }o--|| "ad_process" : references
    "pp_order_cost" }o--|| "m_costelement" : references
    "c_project" }o--|| "ad_user" : references
    "a_asset_product" }o--|| "m_locator" : references
    "ad_printform" }o--|| "ad_client" : references
    "m_replenish" }o--|| "m_warehouse" : references
    "m_shippingtransaction" }o--|| "m_shippingprocessor" : references
    "hr_movement" }o--|| "c_bp_bankaccount" : references
    "c_bp_vendor_acct" }o--|| "c_validcombination" : references
    "m_inoutline" }o--|| "m_attributesetinstance" : references
    "mfa_method" }o--|| "ad_element" : references
    "c_cashline" }o--|| "c_currency" : references
    "ad_labelcategory_trl" }o--|| "ad_org" : references
    "ad_toolbarbuttonrestrict" }o--|| "ad_process" : references
    "ad_broadcastmessage_trl" }o--|| "ad_client" : references
    "pp_cost_collector" }o--|| "c_doctype" : references
    "ad_role" }o--|| "ad_user" : references
    "ad_reference" }o--|| "ad_org" : references
    "c_bpartner" }o--|| "ad_client" : references
    "r_request" }o--|| "r_status" : references
    "ad_package_imp_backup" }o--|| "ad_reference" : references
    "c_bp_employee_acct" }o--|| "c_validcombination" : references
    "m_inoutline" }o--|| "c_charge" : references
    "c_payment" }o--|| "c_project" : references
    "ad_authorizationaccount" }o--|| "ad_authorizationcredential" : references
    "a_asset_reval_entry" }o--|| "c_acctschema" : references
    "c_invoiceline" }o--|| "c_invoiceline" : references
    "m_inoutline" }o--|| "m_rmaline" : references
    "t_aging" }o--|| "c_project" : references
    "m_storagereservationlog" }o--|| "m_warehouse" : references
    "ad_preference" }o--|| "ad_client" : references
    "ad_userquery" }o--|| "ad_role" : references
    "i_hr_movement" }o--|| "c_bpartner" : references
    "c_bp_group" }o--|| "m_pricelist" : references
    "c_bpartner_location" }o--|| "c_salesregion" : references
    "m_movementlineconfirm" }o--|| "m_movementconfirm" : references
    "ad_pinstance_para" }o--|| "ad_pinstance" : references
    "pp_order_bomline_trl" }o--|| "pp_order_bomline" : references
    "ad_toolbarbuttonrestrict" }o--|| "ad_window" : references
    "c_rfqresponse" }o--|| "c_currency" : references
    "ad_ctxhelpmsg_trl" }o--|| "ad_ctxhelpmsg" : references
    "c_order" }o--|| "c_campaign" : references
    "ad_chart_trl" }o--|| "ad_user" : references
    "ad_column" }o--|| "ad_infowindow" : references
    "m_rma" }o--|| "ad_user" : references
    "m_production" }o--|| "ad_org" : references
    "w_advertisement" }o--|| "w_countercount" : references
    "m_matchpo" }o--|| "c_invoiceline" : references
    "c_recurring" }o--|| "c_recurringgroup" : references
    "ad_orginfo" }o--|| "c_calendar" : references
    "ad_desktopworkbench" }o--|| "ad_desktop" : references
    "c_addressvalidation" }o--|| "c_addressvalidationcfg" : references
    "hr_process" }o--|| "c_bpartner" : references
    "c_acctschema_default" }o--|| "c_validcombination" : references
    "s_training" }o--|| "c_taxcategory" : references
    "s_timeexpenseline" }o--|| "c_currency" : references
    "m_storagereservationlog" }o--|| "ad_table" : references
    "m_product" }o--|| "s_expensetype" : references
    "pa_dashboardcontent_trl" }o--|| "pa_dashboardcontent" : references
    "ad_table_scriptvalidator" }o--|| "ad_rule" : references
    "pp_order_nodenext" }o--|| "pp_order_node" : references
    "c_landedcostallocation" }o--|| "m_attributesetinstance" : references
    "ad_statuslineusedin" }o--|| "ad_org" : references
    "ad_label" }o--|| "ad_style" : references
    "r_contactinterest" }o--|| "r_interestarea" : references
    "c_addressvalidationcfg" }o--|| "ad_org" : references
    "c_opportunity" }o--|| "c_currency" : references
    "m_bom" }o--|| "m_product" : references
    "ad_ref_list_trl" }o--|| "ad_ref_list" : references
    "exp_formatline" }o--|| "exp_format" : references
    "c_cashplanline" }o--|| "c_projecttask" : references
    "m_operationresource" }o--|| "c_job" : references
    "a_asset_addition" }o--|| "c_charge" : references
    "c_allocationhdr" }o--|| "c_doctype" : references
    "a_depreciation_entry" }o--|| "c_currency" : references
    "hr_movement" }o--|| "c_bp_group" : references
    "m_attributeinstanceline" }o--|| "ad_user" : references
    "pp_product_bomline_trl" }o--|| "ad_language" : references
    "c_invoiceline" }o--|| "c_projecttask" : references
    "m_discountschemabreak" }o--|| "m_product_category" : references
    "ad_printformat" }o--|| "ad_printpaper" : references
    "ad_process_para_trl" }o--|| "ad_process_para" : references
    "ad_ctxhelpsuggestion" }o--|| "ad_ctxhelpmsg" : references
    "testuudet" }o--|| "testuu" : references
    "ad_package_exp_detail" }o--|| "ad_package_exp" : references
    "c_invoiceline" }o--|| "m_attributesetinstance" : references
    "c_element" }o--|| "ad_client" : references
    "c_currency_trl" }o--|| "c_currency" : references
    "exp_processor" }o--|| "exp_processor_type" : references
    "m_forecast" }o--|| "c_year" : references
    "a_asset_disposed" }o--|| "c_invoiceline" : references
    "m_attributeinstanceline" }o--|| "m_attributeinstance" : references
    "c_bpartner" }o--|| "c_taxgroup" : references
    "m_package" }o--|| "c_uom" : references
    "c_recurring_run" }o--|| "gl_journalbatch" : references
    "i_reportline" }o--|| "pa_reportline" : references
    "gl_distributionline" }o--|| "m_product" : references
    "ad_replicationstrategy" }o--|| "exp_processor" : references
    "c_salesregion_trl" }o--|| "ad_client" : references
    "r_status" }o--|| "r_status" : references
    "hr_concept_acct" }o--|| "hr_concept" : references
    "m_discountschemabreak" }o--|| "m_product" : references
    "i_payment" }o--|| "c_currency" : references
    "asp_ref_list" }o--|| "ad_reference" : references
    "c_acctschema_element" }o--|| "c_element" : references
    "pa_goalrestriction" }o--|| "ad_org" : references
    "m_edi_info" }o--|| "m_edi" : references
    "ad_userdef_info" }o--|| "ad_role" : references
    "ad_workflowprocessor" }o--|| "ad_user" : references
    "c_addressvalidation" }o--|| "ad_user" : references
    "ad_taskinstance" }o--|| "ad_task" : references
    "ad_wf_activity" }o--|| "ad_table" : references
    "c_rfq" }o--|| "c_currency" : references
    "ad_tree" }o--|| "ad_column" : references
    "m_product_trl" }o--|| "m_product" : references
    "m_warehouse" }o--|| "c_location" : references
    "c_projecttask" }o--|| "c_projectphase" : references
    "m_inoutconfirm" }o--|| "m_inout" : references
    "ad_inforelated" }o--|| "ad_org" : references
    "c_paymenttransaction" }o--|| "c_paymentbatch" : references
    "pp_product_bom" }o--|| "m_product" : references
    "ad_window" }o--|| "ad_org" : references
    "c_validcombination" }o--|| "m_product" : references
    "cm_container_element_trl" }o--|| "cm_container_element" : references
    "a_asset_group_trl" }o--|| "ad_org" : references
    "c_bp_group" }o--|| "c_dunning" : references
    "ad_userdef_theme_detail" }o--|| "ad_user" : references
    "c_taxprovider" }o--|| "c_taxprovidercfg" : references
    "c_bp_shippingacct" }o--|| "m_shippingprocessor" : references
    "i_payment" }o--|| "c_bankaccount" : references
    "c_taxprovider" }o--|| "ad_user" : references
    "a_depreciation_exp" }o--|| "c_validcombination" : references
    "m_requisition" }o--|| "ad_user" : references
    "t_reportstatement" }o--|| "ad_pinstance" : references
    "m_product" }o--|| "c_subscriptiontype" : references
    "asp_clientexception" }o--|| "ad_window" : references
    "s_resource" }o--|| "s_resourcetype" : references
    "ad_element_trl" }o--|| "ad_language" : references
    "pp_order" }o--|| "m_attributesetinstance" : references
    "c_calendar" }o--|| "ad_client" : references
    "c_doctype" }o--|| "ad_sequence" : references
    "ad_element" }o--|| "ad_entitytype" : references
    "i_elementvalue" }o--|| "c_element" : references
    "w_countercount" }o--|| "c_bpartner" : references
    "c_banktransfer" }o--|| "c_bankaccount" : references
    "i_order" }o--|| "c_region" : references
    "m_packagemps" }o--|| "c_uom" : references
    "r_group" }o--|| "pp_product_bom" : references
    "ad_printformat" }o--|| "ad_reportview" : references
    "c_ordersource" }o--|| "ad_org" : references
    "c_addressvalidationcfg" }o--|| "ad_client" : references
    "c_invoice" }o--|| "c_dunninglevel" : references
    "ad_process_para" }o--|| "ad_fieldgroup" : references
    "cm_webaccesslog" }o--|| "cm_webproject" : references
    "c_rfq" }o--|| "c_rfq_topic" : references
    "cm_cstage_trl" }o--|| "ad_language" : references
    "hr_process" }o--|| "c_charge" : references
    "c_taxcategory_trl" }o--|| "c_taxcategory" : references
    "ad_userdef_info_related" }o--|| "ad_userdef_info" : references
    "c_tax" }o--|| "ad_rule" : references
    "r_requestaction" }o--|| "r_request" : references
    "c_rfqresponse" }o--|| "c_bpartner" : references
    "ad_label_trl" }o--|| "ad_user" : references
    "pp_cost_collector" }o--|| "c_campaign" : references
    "c_charge_acct" }o--|| "c_charge" : references
    "ad_workflow" }o--|| "ad_workflowprocessor" : references
    "c_orderline" }o--|| "c_uom" : references
    "qm_specificationline" }o--|| "qm_specification" : references
    "ad_error" }o--|| "ad_language" : references
    "r_issuesource" }o--|| "r_issueproject" : references
    "c_year" }o--|| "ad_client" : references
    "a_asset_product" }o--|| "a_asset" : references
    "ws_webservicefieldoutput" }o--|| "ws_webservicetype" : references
    "ad_wf_node" }o--|| "ad_window" : references
    "ad_workbench" }o--|| "ad_image" : references
    "w_store" }o--|| "ad_user" : references
    "fact_acct" }o--|| "gl_category" : references
    "c_uom_conversion" }o--|| "c_uom" : references
    "i_payment" }o--|| "c_bpartner" : references
    "ad_package_exp_common" }o--|| "ad_form" : references
    "b_buyerfunds" }o--|| "c_order" : references
    "c_revenuerecognition_run" }o--|| "c_revenuerecognition_plan" : references
    "cm_template_ad_cat" }o--|| "cm_template" : references
    "ad_clientinfo" }o--|| "c_acctschema" : references
    "c_paymenttransaction" }o--|| "c_payment" : references
    "c_job" }o--|| "c_jobcategory" : references
    "ad_wf_node" }o--|| "ad_org" : references
    "c_payment" }o--|| "c_postendertype" : references
    "c_invoicebatchline" }o--|| "c_activity" : references
    "k_entryrelated" }o--|| "k_entry" : references
    "ad_reference_trl" }o--|| "ad_language" : references
    "c_bp_vendor_acct" }o--|| "c_bpartner" : references
    "i_hr_movement" }o--|| "hr_process" : references
    "c_commissionline" }o--|| "m_product_category" : references
    "c_dunninglevel_trl" }o--|| "c_dunninglevel" : references
    "ad_wf_node_trl" }o--|| "ad_wf_node" : references
    "c_payment" }o--|| "c_bpartner" : references
    "pa_colorschema" }o--|| "ad_entitytype" : references
    "mfa_registereddevice" }o--|| "ad_user" : references
    "c_cashbook_acct" }o--|| "c_validcombination" : references
    "m_costdetail" }o--|| "m_costelement" : references
    "c_charge" }o--|| "c_chargetype" : references
    "m_production" }o--|| "c_project" : references
    "c_cashplanline" }o--|| "c_elementvalue" : references
    "i_bankstatement" }o--|| "c_payment" : references
    "fact_acct" }o--|| "c_acctschema" : references
    "k_entrycategory" }o--|| "k_category" : references
    "pp_order_workflow" }o--|| "pp_order" : references
    "i_invoice" }o--|| "c_bpartner_location" : references
    "c_jobassignment" }o--|| "c_job" : references
    "m_movement" }o--|| "m_movement" : references
    "ad_process" }o--|| "ad_entitytype" : references
    "hr_contract" }o--|| "c_bpartner" : references
    "pp_product_planning" }o--|| "pp_product_bom" : references
    "i_order" }o--|| "c_country" : references
    "m_operationresource" }o--|| "a_asset" : references
    "i_movement" }o--|| "m_product" : references
    "c_orderline" }o--|| "c_campaign" : references
    "b_sellerfunds" }o--|| "c_order" : references
    "ad_userbpaccess" }o--|| "r_requesttype" : references
    "dd_networkdistributionline" }o--|| "m_shipper" : references
    "hr_contract" }o--|| "c_campaign" : references
    "i_reportline" }o--|| "pa_reportsource" : references
    "b_bid" }o--|| "b_topic" : references
    "hr_attribute" }o--|| "hr_job" : references
    "c_acctschema_element" }o--|| "ad_column" : references
    "pp_product_bom" }o--|| "c_uom" : references
    "a_asset_change" }o--|| "a_depreciation_table_header" : references
    "pa_dashboardcontent" }o--|| "ad_process" : references
    "ad_desktop_trl" }o--|| "ad_desktop" : references
    "a_asset_group_trl" }o--|| "ad_user" : references
    "m_demanddetail" }o--|| "m_forecastline" : references
    "ad_scheduler" }o--|| "r_mailtext" : references
    "c_bpartner" }o--|| "ad_printformat" : references
    "r_issuesource" }o--|| "r_issueuser" : references
    "c_acctprocessorlog" }o--|| "c_acctprocessor" : references
    "c_dunningrunentry" }o--|| "c_currency" : references
    "c_country" }o--|| "ad_org" : references
    "m_product_category" }o--|| "a_asset_group" : references
    "ad_message_trl" }o--|| "ad_message" : references
    "a_asset_reval" }o--|| "a_asset" : references
    "ad_tab_trl" }o--|| "ad_tab" : references
    "b_bid" }o--|| "b_buyerfunds" : references
    "pa_sla_measure" }o--|| "ad_table" : references
    "m_locatortype" }o--|| "ad_user" : references
    "i_fajournal" }o--|| "c_bpartner" : references
    "fact_acct_summary" }o--|| "gl_budget" : references
    "m_movement" }o--|| "c_campaign" : references
    "cm_accesscontainer" }o--|| "cm_accessprofile" : references
    "ad_toolbarbutton" }o--|| "ad_process" : references
    "pa_dashboardcontent_access" }o--|| "ad_org" : references
    "c_doctype_trl" }o--|| "ad_language" : references
    "m_bom" }o--|| "m_changenotice" : references
    "c_orderline" }o--|| "c_charge" : references
    "asp_level" }o--|| "asp_module" : references
    "ad_process_drillrule" }o--|| "ad_process" : references
    "c_cash" }o--|| "c_activity" : references
    "c_uom" }o--|| "ad_client" : references
    "ad_workflow_access" }o--|| "ad_workflow" : references
    "c_taxdefinition" }o--|| "ad_orgtype" : references
    "c_taxdeclarationacct" }o--|| "c_acctschema" : references
    "ad_orginfo" }o--|| "m_warehouse" : references
    "ad_infowindow_access" }o--|| "ad_infowindow" : references
    "c_invoice" }o--|| "ad_user" : references
    "pa_dashboardcontent" }o--|| "ad_printformat" : references
    "i_fajournal" }o--|| "c_campaign" : references
    "gl_category_trl" }o--|| "ad_language" : references
    "r_issueuser" }o--|| "ad_user" : references
    "ad_userquery" }o--|| "ad_window" : references
    "c_projectissue" }o--|| "c_projectissue" : references
    "ad_client" }o--|| "ad_replicationstrategy" : references
    "m_shippingtransaction" }o--|| "c_currency" : references
    "m_shipperpickuptypescfg" }o--|| "m_shippercfg" : references
    "ad_clientinfo" }o--|| "c_calendar" : references
    "ad_indexcolumn" }o--|| "ad_entitytype" : references
    "ad_wizardprocess" }o--|| "ad_user" : references
    "m_product_po" }o--|| "ad_org" : references
    "ad_window_access" }o--|| "ad_org" : references
    "gl_distributionline" }o--|| "c_location" : references
    "ad_tableindex" }o--|| "ad_message" : references
    "s_timeexpense" }o--|| "m_pricelist" : references
    "i_asset" }o--|| "m_locator" : references
    "ad_scheduler" }o--|| "ad_table" : references
    "a_asset" }o--|| "a_asset_class" : references
    "i_product" }o--|| "c_bpartner" : references
    "a_depreciation_workfile" }o--|| "a_fundingmode" : references
    "k_entry" }o--|| "ad_session" : references
    "pp_order_workflow" }o--|| "ad_workflowprocessor" : references
    "c_contactactivity" }o--|| "c_opportunity" : references
    "c_order" }o--|| "c_ordersource" : references
    "c_rfqlineqty" }o--|| "c_uom" : references
    "ad_field" }o--|| "ad_fieldgroup" : references
    "b_sellerfunds" }o--|| "ad_user" : references
    "m_discountschemabreak" }o--|| "m_discountschema" : references
    "c_commission" }o--|| "m_product" : references
    "ad_sysconfig" }o--|| "ad_entitytype" : references
    "c_activity_trl" }o--|| "ad_org" : references
    "c_invoiceline" }o--|| "m_rmaline" : references
    "ad_wf_responsible" }o--|| "ad_org" : references
    "cm_newschannel" }o--|| "ad_language" : references
    "s_resourceassignment" }o--|| "s_resource" : references
    "pp_order_node_product" }o--|| "pp_order_workflow" : references
    "c_invoiceline" }o--|| "c_tax" : references
    "m_productionplan" }o--|| "m_production" : references
    "ad_broadcastmessage" }o--|| "ad_role" : references
    "gl_journal" }o--|| "gl_category" : references
    "a_fundingmode_acct" }o--|| "a_fundingmode" : references
    "a_asset_addition" }o--|| "c_conversiontype" : references
    "c_location" }o--|| "c_region" : references
    "ad_table" }o--|| "ad_window" : references
    "pa_measure" }o--|| "pa_benchmark" : references
    "ad_window_access" }o--|| "ad_role" : references
    "c_commissionline" }o--|| "ad_org" : references
    "ad_verifymigration" }o--|| "ad_column" : references
    "c_validcombination" }o--|| "c_location" : references
    "m_inoutline" }o--|| "c_campaign" : references
    "pa_dashboardcontent_trl" }o--|| "ad_language" : references
    "m_productpricevendorbreak" }o--|| "m_product" : references
    "ad_wf_node" }o--|| "ad_wf_block" : references
    "t_aging" }o--|| "c_bpartner" : references
    "ad_wf_node_para" }o--|| "ad_entitytype" : references
    "ad_orginfo" }o--|| "c_bank" : references
    "ad_printlabelline" }o--|| "ad_printlabel" : references
    "cm_newschannel" }o--|| "cm_webproject" : references
    "t_transaction" }o--|| "m_movementline" : references
    "r_request" }o--|| "r_request" : references
    "m_rmaline" }o--|| "c_charge" : references
    "ad_column" }o--|| "ad_chart" : references
    "c_doctypecounter" }o--|| "c_doctype" : references
    "pa_dashboardcontent_access" }o--|| "ad_user" : references
    "mfa_rule" }o--|| "mfa_method" : references
    "pp_order_bomline" }o--|| "m_changenotice" : references
    "AD_AuthorizationCredential" }o--|| "AD_AuthorizationProvider" : references
    "a_fundingmode_acct" }o--|| "c_acctschema" : references
    "c_validcombination" }o--|| "ad_client" : references
    "gl_journalline" }o--|| "a_asset_group" : references
    "ad_window" }o--|| "ad_client" : references
    "c_paymentprocessor" }o--|| "ad_sequence" : references
    "c_docbasegroupline" }o--|| "c_docbasegroup" : references
    "ad_infowindow_access" }o--|| "ad_role" : references
    "ad_labelassignment" }o--|| "ad_label" : references
    "pp_mrp" }o--|| "dd_orderline" : references
    "ad_wizardprocess" }o--|| "ad_wf_node" : references
    "pp_order_bomline" }o--|| "m_warehouse" : references
    "gl_journalline" }o--|| "c_uom" : references
    "c_rfq_topicsubscriberonly" }o--|| "m_product" : references
    "ad_process_drillrule" }o--|| "ad_process_para" : references
    "c_elementvalue" }o--|| "c_element" : references
    "m_attributeuse" }o--|| "m_attributeset" : references
    "ad_form_trl" }o--|| "ad_form" : references
    "imp_processor" }o--|| "imp_processor_type" : references
    "m_inoutline" }o--|| "m_locator" : references
    "c_conversion_rate" }o--|| "c_conversiontype" : references
    "cm_templatetable" }o--|| "ad_table" : references
    "ad_wf_eventaudit" }o--|| "ad_table" : references
    "ad_table_trl" }o--|| "ad_language" : references
    "r_requestaction" }o--|| "a_asset" : references
    "s_training" }o--|| "c_uom" : references
    "gl_journalline" }o--|| "c_subacct" : references
    "c_cash" }o--|| "c_cashbook" : references
    "a_asset_addition" }o--|| "c_doctype" : references
    "m_matchpo" }o--|| "m_inoutline" : references
    "m_forecastline" }o--|| "m_product" : references
    "ad_infowindow_trl" }o--|| "ad_language" : references
    "a_asset_disposed" }o--|| "c_doctype" : references
    "ad_clientinfo" }o--|| "ad_tree" : references
    "m_locatortype" }o--|| "ad_org" : references
    "c_cash" }o--|| "c_elementvalue" : references
    "c_order" }o--|| "c_bpartner" : references
    "c_payselectioncheck" }o--|| "c_bp_bankaccount" : references
    "c_cashplan" }o--|| "c_activity" : references
    "ad_field" }o--|| "ad_reference" : references
    "ad_printformat_trl" }o--|| "ad_language" : references
    "gl_journalline" }o--|| "c_project" : references
    "ad_replicationtable" }o--|| "ad_replicationstrategy" : references
    "c_project" }o--|| "m_warehouse" : references
    "ad_printformatitem" }o--|| "ad_style" : references
    "hr_concept" }o--|| "hr_department" : references
    "a_asset" }o--|| "c_activity" : references
    "a_asset_transfer" }o--|| "c_acctschema" : references
    "c_invoicebatchline" }o--|| "c_invoicebatch" : references
    "a_asset_group" }o--|| "a_asset_type" : references
    "ad_role" }o--|| "ad_client" : references
    "ad_userdef_field" }o--|| "ad_val_rule" : references
    "c_invoiceline" }o--|| "a_asset" : references
    "cm_wikitoken" }o--|| "ad_table" : references
    "c_charge_trl" }o--|| "c_charge" : references
    "m_production" }o--|| "c_doctype" : references
    "ad_taskinstance" }o--|| "ad_org" : references
    "pp_order_workflow" }o--|| "ad_workflow" : references
    "c_bp_edi" }o--|| "ad_sequence" : references
    "a_depreciation_exp" }o--|| "c_acctschema" : references
    "ad_language" }o--|| "ad_org" : references
    "m_storagereservationlog" }o--|| "m_product" : references
    "c_year" }o--|| "c_calendar" : references
    "ad_task_access" }o--|| "ad_task" : references
    "ad_userdef_info" }o--|| "ad_infowindow" : references
    "pp_order" }o--|| "m_product" : references
    "c_nonbusinessday" }o--|| "c_country" : references
    "c_region_trl" }o--|| "ad_language" : references
    "ad_printformatitem_trl" }o--|| "ad_printformatitem" : references
    "ad_workflow" }o--|| "ad_client" : references
    "k_entrycategory" }o--|| "k_entry" : references
    "c_orderline" }o--|| "c_projecttask" : references
    "c_jobremuneration" }o--|| "c_job" : references
    "ad_sequence_no" }o--|| "ad_client" : references
    "i_bpartner" }o--|| "ad_user" : references
    "cm_webproject_domain" }o--|| "cm_webproject" : references
    "c_poskey" }o--|| "ad_printcolor" : references
    "m_product_category_acct" }o--|| "m_product_category" : references
    "c_acctschema_element" }o--|| "c_elementvalue" : references
    "pp_order_nodenext" }o--|| "ad_entitytype" : references
    "pp_wf_node_product" }o--|| "ad_entitytype" : references
    "c_payment" }o--|| "c_campaign" : references
    "ad_accesslog" }o--|| "ad_table" : references
    "ad_menu" }o--|| "ad_workflow" : references
    "c_rfqresponse" }o--|| "c_bpartner_location" : references
    "c_validcombination" }o--|| "ad_org" : references
    "pa_documentstatus" }o--|| "ad_printfont" : references
    "c_subacct" }o--|| "c_elementvalue" : references
    "c_dunningrunline" }o--|| "c_payment" : references
    "ad_userquery" }o--|| "ad_tab" : references
    "m_inoutline" }o--|| "c_activity" : references
    "r_request" }o--|| "r_standardresponse" : references
    "m_production" }o--|| "c_projecttask" : references
    "c_paymentprocessor" }o--|| "c_currency" : references
    "c_campaign_trl" }o--|| "c_campaign" : references
    "c_taxdeclarationacct" }o--|| "fact_acct" : references
    "pa_reportcolumn" }o--|| "pa_reportcolumnset" : references
    "ad_printlabelline_trl" }o--|| "ad_printlabelline" : references
    "ad_column_access" }o--|| "ad_column" : references
    "m_costdetail" }o--|| "c_invoiceline" : references
    "m_rmaline" }o--|| "c_tax" : references
    "c_landedcost" }o--|| "c_invoiceline" : references
    "m_product_trl" }o--|| "ad_language" : references
    "a_asset_split" }o--|| "c_period" : references
    "c_payment" }o--|| "c_bp_bankaccount" : references
    "a_asset" }o--|| "ad_user" : references
    "m_attribute" }o--|| "m_attributesearch" : references
    "c_orderpayschedule" }o--|| "c_order" : references
    "ad_form_access" }o--|| "ad_form" : references
    "c_bp_bankaccount" }o--|| "ad_user" : references
    "ad_relationtype" }o--|| "ad_reference" : references
    "pp_mrp" }o--|| "c_orderline" : references
    "testuu_trl" }o--|| "ad_language" : references
    "dd_order" }o--|| "c_invoice" : references
    "c_taxdeclarationline" }o--|| "c_taxdeclaration" : references
    "c_acctschema_element" }o--|| "c_bpartner" : references
    "c_invoice" }o--|| "c_conversiontype" : references
    "ad_printtableformat" }o--|| "ad_printcolor" : references
    "m_shippingtransaction" }o--|| "ad_user" : references
    "w_basket" }o--|| "c_bpartner" : references
    "i_pricelist" }o--|| "m_pricelist" : references
    "ad_reportview_column" }o--|| "ad_client" : references
    "u_rolemenu" }o--|| "u_webmenu" : references
    "m_costdetail" }o--|| "m_attributesetinstance" : references
    "gl_fundrestriction" }o--|| "c_elementvalue" : references
    "ad_tree_favorite_node" }o--|| "ad_menu" : references
    "c_elementvalue" }o--|| "ad_client" : references
    "i_gljournal" }o--|| "gl_journal" : references
    "ad_package_exp_detail" }o--|| "ad_message" : references
    "m_bomproduct" }o--|| "m_bomalternative" : references
    "ad_session" }o--|| "ad_role" : references
    "u_posterminal" }o--|| "m_warehouse" : references
    "c_taxdefinition" }o--|| "c_taxbase" : references
    "pp_order_workflow" }o--|| "pp_order_node" : references
    "m_forecastline" }o--|| "c_period" : references
    "ad_workbench_trl" }o--|| "ad_language" : references
    "w_click" }o--|| "ad_user" : references
    "c_tax_trl" }o--|| "c_tax" : references
    "ad_process_drillrule_trl" }o--|| "ad_language" : references
    "c_revenuerecognition_plan" }o--|| "c_invoiceline" : references
    "ad_desktop" }o--|| "ad_image" : references
    "pp_order_cost" }o--|| "ad_workflow" : references
    "c_invoicebatchline" }o--|| "ad_user" : references
    "w_basketline" }o--|| "m_product" : references
    "pp_product_planning" }o--|| "m_product" : references
    "c_bp_employee_acct" }o--|| "c_acctschema" : references
    "c_tax_trl" }o--|| "ad_language" : references
    "a_asset_group_acct" }o--|| "a_depreciation_table_header" : references
    "ad_printcolor_trl" }o--|| "ad_client" : references
    "testuu_trl" }o--|| "ad_user" : references
    "t_transaction" }o--|| "c_projectissue" : references
    "m_movementlinema" }o--|| "m_attributesetinstance" : references
    "c_banktransfer" }o--|| "c_charge" : references
    "c_paymenttransaction" }o--|| "c_bankaccount" : references
    "ad_printtableformat" }o--|| "ad_printfont" : references
    "hr_process" }o--|| "hr_department" : references
    "c_period" }o--|| "c_year" : references
    "m_product_category_trl" }o--|| "ad_org" : references
    "i_gljournal" }o--|| "c_location" : references
    "m_inout" }o--|| "m_inout" : references
    "ad_alertprocessor" }o--|| "ad_schedule" : references
    "pp_order_node_product" }o--|| "pp_order" : references
    "c_payment" }o--|| "c_paymentbatch" : references
    "ad_role_orgaccess" }o--|| "ad_role" : references
    "m_bomproduct" }o--|| "m_changenotice" : references
    "ad_package_exp_detail" }o--|| "ad_impformat" : references
    "i_fajournal" }o--|| "c_currency" : references
    "ad_printformatitem" }o--|| "ad_printformat" : references
    "c_banktransfer" }o--|| "c_currency" : references
    "i_order" }o--|| "c_ordersource" : references
    "c_bp_bankaccount" }o--|| "c_paymentprocessor" : references
    "m_distributionlistline" }o--|| "c_bpartner_location" : references
    "gl_distribution" }o--|| "c_location" : references
    "c_paymenttransaction" }o--|| "c_cashbook" : references
    "m_inoutline" }o--|| "ad_org" : references
    "r_requestprocessor" }o--|| "r_requesttype" : references
    "m_cost" }o--|| "ad_org" : references
    "c_invoiceline" }o--|| "c_activity" : references
    "fact_acct" }o--|| "ad_table" : references
    "c_orderline" }o--|| "m_shipper" : references
    "pa_reportcube" }o--|| "c_calendar" : references
    "c_rfqresponseline" }o--|| "c_rfqresponse" : references
    "ad_userdef_info" }o--|| "ad_window" : references
    "ad_role_included" }o--|| "ad_role" : references
    "c_rfqline" }o--|| "c_rfq" : references
    "c_payment" }o--|| "c_charge" : references
    "fact_acct_summary" }o--|| "c_project" : references
    "t_distributionrundetail" }o--|| "m_product" : references
    "c_acctschema_element" }o--|| "ad_client" : references
    "ad_client" }o--|| "ad_passwordrule" : references
    "c_bankstatementline" }o--|| "c_currency" : references
    "AD_UserDef_Theme_Detail" }o--|| "AD_UserDef_Theme" : references
    "ad_modelgeneratortemplate" }o--|| "ad_user" : references
    "ad_workflow" }o--|| "ad_wf_responsible" : references
    "r_requestaction" }o--|| "c_order" : references
    "ad_wf_eventaudit" }o--|| "ad_wf_node" : references
    "pa_goal" }o--|| "ad_user" : references
    "s_resourcetype" }o--|| "c_taxcategory" : references
    "ad_userdef_proc" }o--|| "ad_process" : references
    "ad_user_orgaccess" }o--|| "ad_user" : references
    "ad_ref_table" }o--|| "ad_org" : references
    "c_payment" }o--|| "c_doctype" : references
    "ad_wf_node" }o--|| "ad_column" : references
    "ad_menu" }o--|| "ad_entitytype" : references
    "ad_infowindow" }o--|| "ad_window" : references
    "r_requestaction" }o--|| "c_bpartner" : references
    "ad_package_exp_common" }o--|| "ad_workbench" : references
    "ad_tab" }o--|| "ad_column" : references
    "asp_process" }o--|| "ad_process" : references
    "asp_task" }o--|| "ad_task" : references
    "c_invoicebatchline" }o--|| "c_charge" : references
    "dd_order" }o--|| "c_elementvalue" : references
    "a_asset_disposed" }o--|| "a_asset" : references
    "r_requestprocessorlog" }o--|| "r_requestprocessor" : references
    "c_order" }o--|| "c_cashline" : references
    "hr_concept_acct" }o--|| "c_bp_group" : references
    "AD_StatusLineUsedIn" }o--|| "AD_StatusLine" : references
    "i_fixedasset" }o--|| "c_currency" : references
    "ad_chart_trl" }o--|| "ad_client" : references
    "c_projectphase" }o--|| "m_product" : references
    "c_cash" }o--|| "ad_org" : references
    "m_changerequest" }o--|| "pp_product_bom" : references
    "m_discountschemaline" }o--|| "c_bpartner" : references
    "testuu" }o--|| "ad_client" : references
    "ad_menu" }o--|| "ad_form" : references
    "c_payment" }o--|| "c_depositbatch" : references
    "c_bpartner" }o--|| "ad_org" : references
    "ad_treenodecmm" }o--|| "ad_tree" : references
    "c_payment" }o--|| "c_invoice" : references
    "fact_acct_summary" }o--|| "c_projectphase" : references
    "r_request" }o--|| "c_campaign" : references
    "ad_statusline" }o--|| "ad_message" : references
    "m_package" }o--|| "m_shipperpickuptypes" : references
    "ad_process_access" }o--|| "ad_process" : references
    "gl_distribution" }o--|| "ad_org" : references
    "ad_userdef_info" }o--|| "ad_language" : references
    "pp_order" }o--|| "ad_user" : references
    "ad_treenodecmc" }o--|| "ad_tree" : references
    "m_inventoryline" }o--|| "c_charge" : references
    "gl_journal" }o--|| "gl_journalbatch" : references
    "ad_preference" }o--|| "ad_window" : references
    "c_bp_relation" }o--|| "c_bpartner_location" : references
    "pp_order_node" }o--|| "ad_wf_node" : references
    "ad_workflow" }o--|| "ad_org" : references
    "m_bomproduct" }o--|| "m_product" : references
    "cm_cstage" }o--|| "cm_template" : references
    "ad_wf_process" }o--|| "ad_message" : references
    "ad_wf_activityapprover" }o--|| "ad_wf_activity" : references
    "i_order" }o--|| "m_warehouse" : references
    "m_shippercfg" }o--|| "m_shippingprocessorcfg" : references
    "ad_process_drillrule_para" }o--|| "ad_process_drillrule" : references
    "c_projectline" }o--|| "m_product_category" : references
    "c_payment" }o--|| "c_elementvalue" : references
    "ad_field" }o--|| "ad_client" : references
    "ad_color_trl" }o--|| "ad_color" : references
    "ad_org" }o--|| "ad_replicationstrategy" : references
    "m_shipper" }o--|| "m_shippingprocessor" : references
    "i_payment" }o--|| "c_payment" : references
    "c_bankaccount" }o--|| "c_bank" : references
    "ad_tablevalrule" }o--|| "ad_org" : references
    "ad_importtemplate" }o--|| "ad_window" : references
    "a_asset_addition" }o--|| "m_product" : references
    "ad_treenodeu4" }o--|| "ad_tree" : references
    "c_cashplan" }o--|| "c_project" : references
    "m_attributeinstanceline" }o--|| "m_attributevalue" : references
    "c_recurring_run" }o--|| "c_payment" : references
    "c_cash" }o--|| "c_project" : references
    "ad_workflowprocessor" }o--|| "ad_schedule" : references
    "i_elementvalue" }o--|| "ad_column" : references
    "a_asset_addition" }o--|| "gl_journalbatch" : references
    "m_inoutconfirm" }o--|| "c_invoice" : references
    "ad_infowindow" }o--|| "ad_ctxhelp" : references
    "ad_issue" }o--|| "ad_process" : references
    "ad_userdef_tab" }o--|| "ad_userdef_win" : references
    "pp_wf_node_product" }o--|| "ad_wf_node" : references
    "m_product_category_trl" }o--|| "m_product_category" : references
    "c_city" }o--|| "c_region" : references
    "c_tax" }o--|| "c_tax" : references
    "c_orderline" }o--|| "c_elementvalue" : references
    "AD_Tree_Favorite_Node" }o--|| "AD_Tree_Favorite_Node" : references
    "ad_userdef_info_column" }o--|| "ad_infocolumn" : references
    "m_inoutline" }o--|| "c_uom" : references
    "pa_ratioelement" }o--|| "pa_measurecalc" : references
    "ad_infocolumn_trl" }o--|| "ad_language" : references
    "ad_package_uuid_map" }o--|| "ad_table" : references
    "t_invoicegl" }o--|| "ad_pinstance" : references
    "c_addressvalidation" }o--|| "ad_org" : references
    "gl_distributionline" }o--|| "ad_org" : references
    "c_dunninglevel_trl" }o--|| "ad_language" : references
    "ad_changelog" }o--|| "ad_table" : references
    "i_productplanning" }o--|| "pp_product_bom" : references
    "ad_package_exp_common" }o--|| "ad_impformat" : references
    "s_expensetype" }o--|| "c_uom" : references
    "i_gljournal" }o--|| "m_product" : references
    "m_forecastline" }o--|| "m_forecast" : references
    "AD_Label" }o--|| "AD_LabelCategory" : references
    "ad_replication" }o--|| "ad_replicationstrategy" : references
    "c_cashline" }o--|| "c_payment" : references
    "asp_task" }o--|| "asp_level" : references
    "c_invoice" }o--|| "c_charge" : references
    "c_cashplanline" }o--|| "c_project" : references
    "r_issuesource" }o--|| "r_issuesystem" : references
    "ad_window_access" }o--|| "ad_window" : references
    "c_userremuneration" }o--|| "c_remuneration" : references
    "ad_authorizationaccount" }o--|| "ad_user" : references
    "pp_mrp" }o--|| "pp_order_bomline" : references
    "m_storagereservation" }o--|| "m_attributesetinstance" : references
    "ad_alertrecipient" }o--|| "ad_alert" : references
    "cm_template_ad_cat" }o--|| "cm_ad_cat" : references
    "ad_wf_activity" }o--|| "ad_wf_process" : references
    "gl_distribution" }o--|| "c_doctype" : references
    "hr_process" }o--|| "hr_employee" : references
    "a_asset_product" }o--|| "m_product" : references
    "ad_language" }o--|| "ad_printpaper" : references
    "ad_wf_activity" }o--|| "ad_wf_responsible" : references
    "ad_ref_table" }o--|| "ad_entitytype" : references
    "w_store_trl" }o--|| "ad_language" : references
    "ad_wf_eventaudit" }o--|| "ad_wf_responsible" : references
    "gl_distribution" }o--|| "c_activity" : references
    "ad_userdef_proc" }o--|| "ad_role" : references
    "c_commissiondetail" }o--|| "c_commissionamt" : references
    "ad_viewcolumn" }o--|| "ad_entitytype" : references
    "a_asset_change" }o--|| "c_bpartner" : references
    "c_subscription" }o--|| "c_subscriptiontype" : references
    "c_phase" }o--|| "m_product" : references
    "m_movement" }o--|| "c_charge" : references
    "c_poskeylayout" }o--|| "ad_printfont" : references
    "ad_sequence_no" }o--|| "ad_sequence" : references
    "m_edi" }o--|| "c_bp_edi" : references
    "m_inoutline" }o--|| "m_inout" : references
    "pp_product_bom" }o--|| "m_attributesetinstance" : references
    "ad_wf_process" }o--|| "ad_client" : references
    "m_pricelist_version_trl" }o--|| "m_pricelist_version" : references
    "qm_specification" }o--|| "m_attributeset" : references
    "ad_zoomcondition" }o--|| "ad_entitytype" : references
    "c_invoice" }o--|| "c_campaign" : references
    "c_invoicepayschedule" }o--|| "c_invoice" : references
    "ad_package_exp_detail" }o--|| "ad_val_rule" : references
    "c_invoicepayschedule" }o--|| "c_payschedule" : references
    "t_transaction" }o--|| "ad_pinstance" : references
    "pp_order_bomline" }o--|| "m_attributesetinstance" : references
    "c_currency_acct" }o--|| "c_currency" : references
    "c_taxdefinition" }o--|| "c_tax" : references
    "m_attributeinstance" }o--|| "m_attributevalue" : references
    "c_bpartner" }o--|| "m_discountschema" : references
    "pp_order_nodenext" }o--|| "pp_order" : references
    "dd_orderline" }o--|| "c_activity" : references
    "c_pospayment" }o--|| "c_postendertype" : references
    "c_commissionline" }o--|| "m_product" : references
    "m_matchinv" }o--|| "m_attributesetinstance" : references
    "c_country" }o--|| "ad_client" : references
    "ad_element_trl" }o--|| "ad_element" : references
    "ad_searchdefinition" }o--|| "ad_window" : references
    "ad_ref_list" }o--|| "ad_entitytype" : references
    "c_revenuerecog_service" }o--|| "ad_user" : references
    "c_contactactivity" }o--|| "ad_user" : references
    "pp_order_cost" }o--|| "m_attributesetinstance" : references
    "ad_broadcastmessage_trl" }o--|| "ad_org" : references
    "m_cost" }o--|| "m_attributesetinstance" : references
    "gl_journalgeneratorsource" }o--|| "c_elementvalue" : references
    "c_countrygroup_trl" }o--|| "ad_org" : references
    "ad_label_trl" }o--|| "ad_label" : references
    "c_pos" }o--|| "ad_user" : references
    "ad_chart_trl" }o--|| "ad_org" : references
    "c_ordertax" }o--|| "c_order" : references
    "m_requisitionline" }o--|| "m_requisition" : references
    "i_productplanning" }o--|| "ad_workflow" : references
    "m_inoutline" }o--|| "c_projecttask" : references
    "m_movementlinema" }o--|| "m_movementline" : references
    "fact_acct" }o--|| "c_uom" : references
    "ad_statuslineusedin" }o--|| "ad_tab" : references
    "m_costhistory" }o--|| "m_product" : references
    "c_invoice" }o--|| "c_project" : references
    "c_uom_trl" }o--|| "ad_language" : references
    "c_currency_trl" }o--|| "ad_language" : references
    "pp_order" }o--|| "s_resource" : references
    "ad_housekeeping" }o--|| "ad_table" : references
    "pp_product_bom_trl" }o--|| "ad_language" : references
    "pp_order_bomline" }o--|| "c_uom" : references
    "i_order" }o--|| "c_order" : references
    "c_greeting_trl" }o--|| "ad_language" : references
    "m_freight" }o--|| "c_region" : references
    "ad_replicationdocument" }o--|| "ad_table" : references
    "c_paymenttransaction" }o--|| "c_postendertype" : references
    "cm_newsitem" }o--|| "cm_newschannel" : references
    "m_storagereservation" }o--|| "m_warehouse" : references
    "m_product_category_trl" }o--|| "ad_client" : references
    "c_payment" }o--|| "ad_org" : references
    "ad_ldapaccess" }o--|| "ad_user" : references
    "ad_userdef_tab" }o--|| "ad_process" : references
    "c_orgassignment" }o--|| "ad_org" : references
    "gl_journalline" }o--|| "ad_client" : references
    "w_mailmsg_trl" }o--|| "w_mailmsg" : references
    "t_transaction" }o--|| "m_inoutline" : references
    "ad_labelcategory_trl" }o--|| "ad_client" : references
    "c_region_trl" }o--|| "ad_user" : references
    "c_cashplanline" }o--|| "ad_org" : references
    "ad_task" }o--|| "ad_org" : references
    "k_entry" }o--|| "k_topic" : references
    "hr_attribute" }o--|| "hr_concept" : references
    "ad_tab" }o--|| "ad_entitytype" : references
    "m_production" }o--|| "m_locator" : references
    "m_product_category" }o--|| "m_product_category" : references
    "ad_menu" }o--|| "ad_org" : references
    "i_fajournal" }o--|| "m_product" : references
    "i_bankstatement" }o--|| "c_currency" : references
    "i_gljournal" }o--|| "c_doctype" : references
    "c_taxpostal" }o--|| "c_tax" : references
    "c_allocationline" }o--|| "c_cashline" : references
    "r_request" }o--|| "r_requesttype" : references
    "ad_toolbarbutton" }o--|| "ad_tab" : references
    "ad_color" }o--|| "ad_image" : references
    "c_tax" }o--|| "c_countrygroup" : references
    "a_asset_addition" }o--|| "c_project" : references
    "ad_wf_node_para" }o--|| "ad_process_para" : references
    "i_gljournal" }o--|| "c_bpartner" : references
    "c_bp_edi" }o--|| "c_bpartner" : references
    "ad_treenodepr" }o--|| "ad_tree" : references
    "a_asset_split" }o--|| "a_asset" : references
    "i_inventory" }o--|| "c_charge" : references
    "c_projectissue" }o--|| "m_locator" : references
    "c_doctype" }o--|| "c_doctype" : references
    "a_asset_acct" }o--|| "a_depreciation_convention" : references
    "m_transaction" }o--|| "m_locator" : references
    "ad_verifymigration" }o--|| "ad_user" : references
    "c_projectphase" }o--|| "c_phase" : references
    "m_shippingtransaction" }o--|| "c_bpartner" : references
    "a_asset_group_acct" }o--|| "c_validcombination" : references
    "asp_window" }o--|| "ad_window" : references
    "ad_field" }o--|| "ad_entitytype" : references
    "c_revenuerecognition_run" }o--|| "c_revenuerecog_service" : references
    "cm_chatupdate" }o--|| "ad_user" : references
    "cm_chatentry" }o--|| "cm_chat" : references
    "pp_order_workflow" }o--|| "ad_wf_node" : references
    "ad_userdef_info_column" }o--|| "ad_userdef_info" : references
    "gl_journalline" }o--|| "c_salesregion" : references
    "c_addresstransaction" }o--|| "c_addressvalidation" : references
    "c_acctschema" }o--|| "c_period" : references
    "ws_webservicetype" }o--|| "ws_webservice" : references
    "c_bankaccount_processor" }o--|| "c_paymentprocessor" : references
    "ad_usermail" }o--|| "w_mailmsg" : references
    "m_distributionrunline" }o--|| "m_product" : references
    "pa_documentstatusaccess" }o--|| "ad_role" : references
    "m_transaction" }o--|| "m_inoutline" : references
    "ad_statuslineusedin" }o--|| "ad_window" : references
    "ad_wf_responsible" }o--|| "ad_role" : references
    "ad_clientinfo" }o--|| "c_bpartner" : references
    "fact_acct_summary" }o--|| "pa_reportcube" : references
    "c_chargetype_doctype" }o--|| "c_doctype" : references
    "ad_fieldsuggestion" }o--|| "ad_field" : references
    "i_inventory" }o--|| "c_doctype" : references
    "c_bpartner" }o--|| "c_1099box" : references
    "c_doctype_trl" }o--|| "c_doctype" : references
    "c_invoice" }o--|| "c_elementvalue" : references
    "gl_journalgeneratorline" }o--|| "c_elementvalue" : references
    "c_revenuerecognition_plan" }o--|| "c_validcombination" : references
    "a_fundingmode_acct" }o--|| "c_validcombination" : references
    "m_requisitionline" }o--|| "c_charge" : references
    "ad_wf_block" }o--|| "ad_workflow" : references
    "m_pricelist" }o--|| "c_currency" : references
    "cm_container_element" }o--|| "cm_container" : references
    "a_asset_addition" }o--|| "a_asset" : references
    "ad_role_orgaccess" }o--|| "ad_org" : references
    "ad_process" }o--|| "ad_printformat" : references
    "dd_order" }o--|| "c_order" : references
    "ad_tablevalrule" }o--|| "ad_client" : references
    "t_transaction" }o--|| "m_product" : references
    "c_cashplanline" }o--|| "c_projectphase" : references
    "cm_accessnewschannel" }o--|| "cm_accessprofile" : references
    "m_pricelist_trl" }o--|| "ad_user" : references
    "c_bpartner" }o--|| "c_invoiceschedule" : references
    "ad_workflow_trl" }o--|| "ad_language" : references
    "m_inoutline" }o--|| "c_project" : references
    "ad_archive" }o--|| "ad_storageprovider" : references
    "c_projectphase" }o--|| "c_order" : references
    "c_bankaccount" }o--|| "c_currency" : references
    "a_asset_change" }o--|| "c_validcombination" : references
    "fact_acct_summary" }o--|| "c_bpartner" : references
    "asp_clientlevel" }o--|| "asp_level" : references
    "ad_process" }o--|| "ad_ctxhelp" : references
    "a_asset_product" }o--|| "m_attributesetinstance" : references
    "exp_processorparameter" }o--|| "exp_processor" : references
    "m_pricelist_version_trl" }o--|| "ad_user" : references
    "i_gljournal" }o--|| "c_currency" : references
    "gl_distributionline" }o--|| "c_salesregion" : references
    "c_invoiceline" }o--|| "c_1099box" : references
    "c_bpartner" }o--|| "m_pricelist" : references
    "c_recurring_run" }o--|| "c_recurring" : references
    "ad_process" }o--|| "ad_reportview" : references
    "s_resource" }o--|| "ad_user" : references
    "m_product_acct" }o--|| "m_product" : references
    "c_countrygroup_trl" }o--|| "ad_client" : references
    "m_attribute" }o--|| "ad_val_rule" : references
    "ad_message_trl" }o--|| "ad_language" : references
    "ad_labelprinterfunction" }o--|| "ad_labelprinter" : references
    "a_depreciation_workfile" }o--|| "a_asset" : references
    "s_timeexpense" }o--|| "m_warehouse" : references
    "ad_process_para" }o--|| "ad_entitytype" : references
    "cm_container_element_trl" }o--|| "ad_language" : references
    "C_CountryGroupCountry" }o--|| "C_CountryGroup" : references
    "a_asset_transfer" }o--|| "c_period" : references
    "i_order" }o--|| "c_doctype" : references
    "i_pricelist" }o--|| "c_currency" : references
    "c_withholding_acct" }o--|| "c_validcombination" : references
    "c_location" }o--|| "ad_client" : references
    "a_depreciation_build" }o--|| "c_period" : references
    "asp_clientexception" }o--|| "ad_form" : references
    "c_commission" }o--|| "c_charge" : references
    "cm_cstage_element_trl" }o--|| "ad_language" : references
    "a_depreciation_entry" }o--|| "c_acctschema" : references
    "c_bankstatementline" }o--|| "c_depositbatch" : references
    "c_invoice" }o--|| "ad_org" : references
    "b_seller" }o--|| "ad_user" : references
    "b_topic" }o--|| "b_topictype" : references
    "ad_userdef_info" }o--|| "ad_user" : references
    "a_asset_change" }o--|| "c_bpartner_location" : references
    "ad_user_substitute" }o--|| "ad_user" : references
    "ad_attachment" }o--|| "ad_storageprovider" : references
    "ad_val_rule" }o--|| "ad_client" : references
    "c_invoiceline" }o--|| "ad_org" : references
    "pp_order_bom_trl" }o--|| "pp_order_bom" : references
    "c_rfqresponse" }o--|| "c_order" : references
    "c_elementvalue_trl" }o--|| "ad_language" : references
    "r_request" }o--|| "m_product" : references
    "i_conversion_rate" }o--|| "c_conversion_rate" : references
    "m_costdetail" }o--|| "m_productionline" : references
    "c_salesstage_trl" }o--|| "ad_client" : references
    "m_productionplan" }o--|| "m_product" : references
    "ad_statusline" }o--|| "ad_client" : references
    "m_pricelist_version_trl" }o--|| "ad_language" : references
    "c_recurringgroup" }o--|| "ad_client" : references
    "m_production" }o--|| "m_inoutline" : references
    "c_dunningrun" }o--|| "c_dunninglevel" : references
    "pa_documentstatus" }o--|| "c_project" : references
    "m_bp_price" }o--|| "c_currency" : references
    "m_costqueue" }o--|| "m_product" : references
    "ad_wf_process" }o--|| "ad_org" : references
    "ad_table_access" }o--|| "ad_org" : references
    "c_invoice" }o--|| "c_bpartner_location" : references
    "asp_clientexception" }o--|| "ad_task" : references
    "m_cost" }o--|| "m_product" : references
    "m_costdetail" }o--|| "ad_org" : references
    "m_storagereservationlog" }o--|| "ad_user" : references
    "w_counter" }o--|| "ad_user" : references
    "AD_Tree_Favorite_Node" }o--|| "AD_Tree_Favorite" : references
    "ad_workbenchwindow" }o--|| "ad_task" : references
    "AD_AuthorizationScopeProv" }o--|| "AD_AuthorizationProvider" : references
    "ad_clientinfo" }o--|| "ad_storageprovider" : references
    "i_asset" }o--|| "m_attributesetinstance" : references
    "m_shippingtransaction" }o--|| "m_inout" : references
    "c_commissionrun" }o--|| "c_commission" : references
    "pp_order_node_trl" }o--|| "pp_order_node" : references
    "t_invoicegl" }o--|| "c_doctype" : references
    "hr_year" }o--|| "hr_payroll" : references
    "test" }o--|| "ad_table" : references
    "m_warehouse_acct" }o--|| "c_validcombination" : references
    "ad_ldapaccess" }o--|| "ad_ldapprocessor" : references
    "r_request" }o--|| "r_mailtext" : references
    "pa_report" }o--|| "pa_reportlineset" : references
    "m_movement" }o--|| "m_shipper" : references
    "cm_ad_cat" }o--|| "cm_webproject" : references
    "c_campaign_trl" }o--|| "ad_client" : references
    "ad_userdef_field" }o--|| "ad_userdef_tab" : references
    "ad_statuslineusedin" }o--|| "ad_infowindow" : references
    "c_taxdeclarationline" }o--|| "c_tax" : references
    "k_categoryvalue" }o--|| "k_category" : references
    "fact_acct" }o--|| "ad_org" : references
    "AD_ImportTemplateAccess" }o--|| "AD_ImportTemplate" : references
    "r_requestaction" }o--|| "r_requesttype" : references
    "c_commissiondetail" }o--|| "c_orderline" : references
    "gl_journal" }o--|| "c_conversiontype" : references
    "gl_journal" }o--|| "c_doctype" : references
    "cm_containerttable" }o--|| "cm_templatetable" : references
    "AD_Process_DrillRule_Trl" }o--|| "AD_Process_DrillRule" : references
    "ad_wf_nextcondition" }o--|| "ad_wf_nodenext" : references
    "ad_infocolumn" }o--|| "ad_element" : references
    "ad_printcolor_trl" }o--|| "ad_language" : references
    "ad_printcolor_trl" }o--|| "ad_user" : references
    "pa_sla_goal" }o--|| "pa_sla_criteria" : references
    "c_orderline" }o--|| "pp_cost_collector" : references
    "c_uom" }o--|| "ad_org" : references
    "ad_process_drillrule" }o--|| "ad_table" : references
    "c_bankstatementline" }o--|| "c_payment" : references
    "pp_order_node_asset" }o--|| "pp_order_node" : references
    "m_productionline" }o--|| "m_product" : references
    "i_gljournal" }o--|| "c_activity" : references
    "ad_process_para_trl" }o--|| "ad_language" : references
    "m_lot" }o--|| "m_product" : references
    "ad_replication" }o--|| "ad_org" : references
    "ad_replicationtable" }o--|| "ad_table" : references
    "i_bpartner" }o--|| "c_bpartner_location" : references
    "i_movement" }o--|| "c_project" : references
    "ad_wf_activity" }o--|| "ad_workflow" : references
    "c_landedcost" }o--|| "m_inout" : references
    "pa_dashboardpreference" }o--|| "ad_role" : references
    "t_transaction" }o--|| "m_productionline" : references
    "hr_process" }o--|| "hr_period" : references
    "m_distributionrunline" }o--|| "m_distributionrun" : references
    "c_dunningrunline" }o--|| "c_invoicepayschedule" : references
    "m_shipper" }o--|| "c_bpartner" : references
    "c_ordertax" }o--|| "c_taxprovider" : references
    "c_rfqresponse" }o--|| "c_rfq" : references
    "ad_column" }o--|| "ad_client" : references
    "hr_process" }o--|| "ad_printformat" : references
    "ad_color_trl" }o--|| "ad_client" : references
    "i_payment" }o--|| "c_doctype" : references
    "ad_printlabelline" }o--|| "ad_column" : references
    "ad_label_trl" }o--|| "ad_language" : references
    "ad_labelcategory_trl" }o--|| "ad_language" : references
    "pa_measure" }o--|| "r_requesttype" : references
    "hr_period" }o--|| "c_period" : references
    "ad_reportview" }o--|| "ad_entitytype" : references
    "gl_journalbatch" }o--|| "c_period" : references
    "asp_clientlevel" }o--|| "asp_module" : references
    "m_perpetualinv" }o--|| "m_warehouse" : references
    "a_asset" }o--|| "m_attributesetinstance" : references
    "c_rfqresponse" }o--|| "ad_user" : references
    "ad_field" }o--|| "ad_org" : references
    "ad_userdef_proc_parameter" }o--|| "ad_fieldgroup" : references
    "ad_ctxhelpmsg_trl" }o--|| "ad_language" : references
    "ws_webservicefieldinput" }o--|| "ad_reference" : references
    "c_dunningrunentry" }o--|| "c_dunningrun" : references
    "c_payselectioncheck" }o--|| "c_bpartner" : references
    "pa_dashboardcontent_access" }o--|| "ad_role" : references
    "fact_acct_summary" }o--|| "c_location" : references
    "m_movementline" }o--|| "m_movementline" : references
    "pp_cost_collector" }o--|| "m_warehouse" : references
    "ad_labelcategorytable" }o--|| "ad_table" : references
    "pp_product_planning" }o--|| "dd_networkdistribution" : references
    "i_order" }o--|| "ad_user" : references
    "fact_acct" }o--|| "ad_client" : references
    "i_bpartner" }o--|| "c_country" : references
    "cm_chatentry" }o--|| "cm_chatentry" : references
    "i_gljournal" }o--|| "gl_journalbatch" : references
    "ad_process_drillrule_para" }o--|| "ad_process_para" : references
    "i_fixedasset" }o--|| "c_city" : references
    "m_packageline" }o--|| "m_packagemps" : references
    "ad_replication_run" }o--|| "ad_replication" : references
    "m_production" }o--|| "c_campaign" : references
    "c_cyclephase" }o--|| "c_phase" : references
    "t_aging" }o--|| "c_activity" : references
    "m_promotionline" }o--|| "m_promotiongroup" : references
    "c_invoiceline" }o--|| "m_inoutline" : references
    "m_productionplan" }o--|| "m_locator" : references
    "ad_attachmentnote" }o--|| "ad_attachment" : references
    "t_invoicegl" }o--|| "c_invoice" : references
    "C_DocBaseGroupLine" }o--|| "C_DocBaseGroup" : references
    "m_transactionallocation" }o--|| "m_product" : references
    "m_inventory" }o--|| "c_elementvalue" : references
    "ad_infoprocess" }o--|| "ad_entitytype" : references
    "pp_cost_collectorma" }o--|| "m_attributesetinstance" : references
    "a_asset" }o--|| "c_bpartner_location" : references
    "ad_task_trl" }o--|| "ad_task" : references
    "r_requestaction" }o--|| "c_activity" : references
    "c_bp_group_acct" }o--|| "c_bp_group" : references
    "i_movement" }o--|| "ad_org" : references
    "c_addressvalidation" }o--|| "ad_client" : references
    "ws_webservicefieldinput" }o--|| "ws_webservicetype" : references
    "ad_userdef_win" }o--|| "ad_window" : references
    "ad_user" }o--|| "c_bpartner_location" : references
    "m_discountschemaline" }o--|| "m_discountschema" : references
    "ad_userdef_theme_detail" }o--|| "ad_userdef_theme" : references
    "ad_userdef_tab" }o--|| "ad_tab" : references
    "ad_chart_trl" }o--|| "ad_chart" : references
    "c_countrygroup" }o--|| "ad_user" : references
    "t_distributionrundetail" }o--|| "c_bpartner" : references
    "c_bp_group_acct" }o--|| "c_validcombination" : references
    "i_invoice" }o--|| "ad_org" : references
    "k_index" }o--|| "r_requesttype" : references
    "c_invoicebatchline" }o--|| "c_invoice" : references
    "m_product" }o--|| "m_attributesetinstance" : references
    "ad_color_trl" }o--|| "ad_org" : references
    "a_depreciation_workfile" }o--|| "c_acctschema" : references
    "m_perpetualinv" }o--|| "m_product_category" : references
    "pp_product_bom_trl" }o--|| "pp_product_bom" : references
    "cm_cstage" }o--|| "cm_webproject" : references
    "m_package" }o--|| "c_bp_shippingacct" : references
    "c_task" }o--|| "m_product" : references
    "ad_scheduler_para" }o--|| "ad_process_para" : references
    "c_pos" }o--|| "m_warehouse" : references
    "ad_tab_customization" }o--|| "ad_user" : references
    "ad_ref_table" }o--|| "ad_infowindow" : references
    "pp_mrp" }o--|| "pp_order" : references
    "m_cost" }o--|| "m_costelement" : references
    "ad_recentitem" }o--|| "ad_table" : references
    "c_bp_customer_acct" }o--|| "c_validcombination" : references
    "cm_accesslistbpgroup" }o--|| "c_bp_group" : references
    "i_fixedasset" }o--|| "a_asset_group" : references
    "ad_reference_trl" }o--|| "ad_reference" : references
    "c_project" }o--|| "c_phase" : references
    "ad_treenodeu2" }o--|| "ad_tree" : references
    "cm_accesslistrole" }o--|| "ad_role" : references
    "pp_order_cost" }o--|| "c_acctschema" : references
    "c_phase" }o--|| "c_projecttype" : references
    "m_inout" }o--|| "c_campaign" : references
    "ad_rule" }o--|| "ad_entitytype" : references
    "m_productprice" }o--|| "m_pricelist_version" : references
    "i_gljournal" }o--|| "c_project" : references
    "c_landedcostallocation" }o--|| "m_product" : references
    "fact_acct_summary" }o--|| "c_period" : references
    "m_freight" }o--|| "m_freightcategory" : references
    "c_region" }o--|| "ad_org" : references
    "c_projecttask" }o--|| "m_product" : references
    "c_opportunity" }o--|| "c_bpartner" : references
    "r_request" }o--|| "m_changerequest" : references
    "pp_product_planning" }o--|| "m_warehouse" : references
    "m_matchpo" }o--|| "m_attributesetinstance" : references
    "a_asset_group_trl" }o--|| "ad_client" : references
    "ad_tab" }o--|| "ad_table" : references
    "m_product_po" }o--|| "c_uom" : references
    "c_cash" }o--|| "c_campaign" : references
    "ad_printform" }o--|| "ad_printformat" : references
    "c_cashplanline" }o--|| "c_charge" : references
    "m_attributesetexclude" }o--|| "ad_table" : references
    "testuu" }o--|| "ad_org" : references
    "c_salesstage_trl" }o--|| "ad_language" : references
    "ad_preference" }o--|| "ad_form" : references
    "dd_order" }o--|| "c_campaign" : references
    "ad_alertprocessor" }o--|| "ad_user" : references
    "r_requestaction" }o--|| "r_status" : references
    "fact_acct" }o--|| "c_projecttask" : references
    "ad_labelcategorytable" }o--|| "ad_labelcategory" : references
    "i_product" }o--|| "c_uom" : references
    "pp_product_bomline" }o--|| "c_uom" : references
    "ad_workflow_trl" }o--|| "ad_workflow" : references
    "c_countrygroupcountry" }o--|| "c_country" : references
    "m_inout" }o--|| "ad_user" : references
    "c_acctschema_default" }o--|| "c_acctschema" : references
    "ad_styleline" }o--|| "ad_entitytype" : references
    "ad_column_access" }o--|| "ad_role" : references
    "c_uom_trl" }o--|| "c_uom" : references
    "m_substitute" }o--|| "ad_org" : references
    "c_acctschema" }o--|| "m_costtype" : references
    "m_inout" }o--|| "m_warehouse" : references
    "ad_user" }o--|| "c_job" : references
    "ad_impformat_row" }o--|| "ad_column" : references
    "ad_workflow" }o--|| "ad_ctxhelp" : references
    "c_invoicebatchline" }o--|| "c_tax" : references
    "s_timeexpenseline" }o--|| "c_projecttask" : references
    "m_shipperpickuptypes" }o--|| "m_shipper" : references
    "ad_ref_table" }o--|| "ad_table" : references
    "pp_product_bomline" }o--|| "pp_product_bom" : references
    "t_distributionrundetail" }o--|| "m_distributionlist" : references
    "c_allocationline" }o--|| "c_banktransfer" : references
    "c_payment" }o--|| "c_conversiontype" : references
    "ad_reportview_column" }o--|| "ad_reportview" : references
    "s_training" }o--|| "m_product_category" : references
    "ad_issue" }o--|| "r_issueuser" : references
    "i_inventory" }o--|| "m_locator" : references
    "t_distributionrundetail" }o--|| "m_distributionrun" : references
    "testuudet" }o--|| "ad_client" : references
    "c_tax_acct" }o--|| "c_acctschema" : references
    "ad_postit" }o--|| "ad_table" : references
    "a_asset_use" }o--|| "a_asset" : references
    "ad_wf_nodenext" }o--|| "ad_org" : references
    "pp_order_node" }o--|| "ad_image" : references
    "ad_table_trl" }o--|| "ad_table" : references
    "ad_pinstance_log" }o--|| "ad_pinstance" : references
    "fact_acct" }o--|| "c_elementvalue" : references
    "ad_styleline" }o--|| "ad_style" : references
    "ad_infocolumn" }o--|| "ad_val_rule" : references
    "s_resourcetype" }o--|| "c_uom" : references
    "i_bpartner" }o--|| "c_region" : references
    "pp_product_bomline" }o--|| "m_changenotice" : references
    "s_timeexpenseline" }o--|| "m_product" : references
    "a_asset_acct" }o--|| "a_depreciation_table_header" : references
    "c_allocationline" }o--|| "c_bpartner" : references
    "m_pricelist_version" }o--|| "m_pricelist_version" : references
    "c_project" }o--|| "c_activity" : references
    "asp_clientexception" }o--|| "ad_workflow" : references
    "ad_package_exp_detail" }o--|| "ad_reference" : references
    "AD_StyleLine" }o--|| "AD_Style" : references
    "c_project" }o--|| "c_projecttype" : references
    "c_taxdefinition" }o--|| "c_taxtype" : references
    "c_acctschema" }o--|| "c_currency" : references
    "cm_chattypeupdate" }o--|| "cm_chattype" : references
    "m_matchpo" }o--|| "m_product" : references
    "i_product" }o--|| "c_currency" : references
    "ad_clientshare" }o--|| "ad_org" : references
    "t_report" }o--|| "ad_pinstance" : references
    "cm_media" }o--|| "ad_image" : references
    "c_project" }o--|| "c_bpartner" : references
    "m_productionline" }o--|| "m_productionplan" : references
    "c_activity_trl" }o--|| "ad_client" : references
    "c_invoicetax" }o--|| "c_invoice" : references
    "c_projectline" }o--|| "m_product" : references
    "testuudet" }o--|| "ad_org" : references
    "m_transactionallocation" }o--|| "m_inoutline" : references
    "ad_broadcastmessage" }o--|| "ad_user" : references
    "ad_authorizationscopeprov" }o--|| "ad_authorizationprovider" : references
    "i_gljournal" }o--|| "c_period" : references
    "m_promotionreward" }o--|| "m_promotion" : references
    "pa_dashboardcontent" }o--|| "ad_user" : references
    "ad_userdef_field" }o--|| "ad_style" : references
    "qm_specification" }o--|| "pp_product_bom" : references
    "ad_process_para" }o--|| "ad_val_rule" : references
    "pa_dashboardcontent_access" }o--|| "pa_dashboardcontent" : references
    "c_currency" }o--|| "ad_org" : references
    "c_region" }o--|| "c_country" : references
    "b_sellerfunds" }o--|| "c_payment" : references
    "dd_orderline" }o--|| "dd_order" : references
    "ad_issue" }o--|| "ad_form" : references
    "i_movement" }o--|| "c_bpartner" : references
    "ad_wf_eventaudit" }o--|| "ad_wf_process" : references
    "ad_window" }o--|| "ad_color" : references
    "a_asset_disposed" }o--|| "c_invoice" : references
    "c_payment" }o--|| "c_payment" : references
    "i_product" }o--|| "m_product" : references
    "pp_mrp" }o--|| "c_order" : references
    "c_cashplan" }o--|| "c_elementvalue" : references
    "c_invoiceline" }o--|| "a_asset_group" : references
    "c_projectphase" }o--|| "c_project" : references
    "c_bpartner_location" }o--|| "ad_client" : references
    "c_bankaccount_processor" }o--|| "c_bankaccount" : references
    "a_registrationattribute" }o--|| "ad_reference" : references
    "c_projectissue" }o--|| "m_product" : references
    "c_commissionamt" }o--|| "c_commissionrun" : references
    "c_projectissue" }o--|| "m_attributesetinstance" : references
    "ad_printformatitem" }o--|| "ad_column" : references
    "a_asset_acct" }o--|| "c_validcombination" : references
    "c_countrygroup_trl" }o--|| "ad_language" : references
    "t_inventoryvalue" }o--|| "m_pricelist_version" : references
    "ad_userdef_theme" }o--|| "ad_user" : references
    "a_asset_change" }o--|| "a_asset" : references
    "ad_tableindex" }o--|| "ad_entitytype" : references
    "i_hr_movement" }o--|| "hr_movement" : references
    "m_product" }o--|| "c_taxcategory" : references
    "ad_alertrecipient" }o--|| "ad_user" : references
    "ad_task" }o--|| "ad_entitytype" : references
    "a_asset" }o--|| "a_asset_group" : references
    "pp_cost_collectorma" }o--|| "pp_cost_collector" : references
    "asp_field" }o--|| "asp_tab" : references
    "c_taxdefinition" }o--|| "c_bp_group" : references
    "a_asset_change" }o--|| "c_acctschema" : references
    "m_transactionallocation" }o--|| "m_productionline" : references
    "ad_printlabel" }o--|| "ad_table" : references
    "ad_wf_process" }o--|| "ad_wf_responsible" : references
    "c_countrygroupcountry" }o--|| "ad_org" : references
    "a_asset_change_amt" }o--|| "c_acctschema" : references
    "ad_menu" }o--|| "ad_window" : references
    "pa_goal" }o--|| "ad_role" : references
    "pp_order_node" }o--|| "ad_form" : references
    "hr_process" }o--|| "hr_process" : references
    "ad_replicationstrategy" }o--|| "ad_entitytype" : references
    "i_productplanning" }o--|| "m_product" : references
    "c_bpartner_location" }o--|| "c_location" : references
    "m_inventory" }o--|| "m_warehouse" : references
    "fact_acct" }o--|| "c_projectphase" : references
    "i_invoice" }o--|| "c_country" : references
    "ad_table" }o--|| "ad_client" : references
    "hr_movement" }o--|| "c_project" : references
    "pa_goalrestriction" }o--|| "m_product" : references
    "cm_accessstage" }o--|| "cm_accessprofile" : references
    "m_movementconfirm" }o--|| "m_inventory" : references
    "ad_infowindow" }o--|| "ad_table" : references
    "c_rfq_topicsubscriberonly" }o--|| "c_rfq_topicsubscriber" : references
    "a_registration" }o--|| "ad_user" : references
    "m_requisitionline" }o--|| "c_uom" : references
    "i_gljournal" }o--|| "gl_category" : references
    "gl_journal" }o--|| "c_currency" : references
    "fact_acct" }o--|| "m_product" : references
    "c_ordertax" }o--|| "c_tax" : references
    "hr_movement" }o--|| "ad_org" : references
    "i_movement" }o--|| "c_doctype" : references
    "m_packageline" }o--|| "m_inoutline" : references
    "c_addresstransaction" }o--|| "ad_org" : references
    "ad_tab" }o--|| "ad_ctxhelp" : references
    "m_inoutline" }o--|| "c_elementvalue" : references
    "ad_infoprocess" }o--|| "ad_process" : references
    "i_reportline" }o--|| "c_elementvalue" : references
    "ad_pinstance" }o--|| "ad_session" : references
    "ad_wf_processdata" }o--|| "ad_wf_process" : references
    "ad_reference" }o--|| "ad_entitytype" : references
    "m_freight" }o--|| "c_currency" : references
    "i_productplanning" }o--|| "m_forecastline" : references
    "c_invoiceline" }o--|| "c_invoice" : references
    "ad_issue" }o--|| "r_issuesystem" : references
    "c_docbasegroupline" }o--|| "ad_org" : references
    "m_product" }o--|| "m_product_category" : references
    "i_bankstatement" }o--|| "c_bankstatementline" : references
    "ad_statuslineusedin" }o--|| "ad_statusline" : references
    "a_depreciation_exp" }o--|| "a_asset_disposed" : references
    "m_inoutlinema" }o--|| "m_inoutline" : references
    "asp_clientexception" }o--|| "ad_wf_node" : references
    "ad_preference" }o--|| "ad_user" : references
    "ad_postit" }o--|| "ad_org" : references
    "m_product" }o--|| "m_locator" : references
    "s_timeexpenseline" }o--|| "c_campaign" : references
    "c_withholding_acct" }o--|| "c_acctschema" : references
    "ad_modelgeneratortemplate" }o--|| "ad_client" : references
    "pa_documentstatus" }o--|| "ad_user" : references
    "pp_mrp" }o--|| "m_forecast" : references
    "c_rfqresponselineqty" }o--|| "c_rfqlineqty" : references
    "c_orderpayschedule" }o--|| "c_payschedule" : references
    "cm_webaccesslog" }o--|| "cm_broadcastserver" : references
    "ad_attribute" }o--|| "ad_reference" : references
    "m_demandline" }o--|| "m_product" : references
    "m_cost" }o--|| "c_acctschema" : references
    "pp_order_node_product" }o--|| "m_product" : references
    "ad_treenodecms" }o--|| "ad_tree" : references
    "s_timeexpenseline" }o--|| "s_timeexpense" : references
    "pp_order_node" }o--|| "ad_entitytype" : references
    "r_request" }o--|| "m_rma" : references
    "i_invoice" }o--|| "c_region" : references
    "c_invoicebatchline" }o--|| "c_doctype" : references
    "m_sernoctlexclude" }o--|| "m_sernoctl" : references
    "hr_payroll" }o--|| "c_charge" : references
    "c_payment" }o--|| "c_order" : references
    "a_asset_info_fin" }o--|| "c_bpartner" : references
    "s_timeexpenseline" }o--|| "c_projectphase" : references
    "c_activity_trl" }o--|| "ad_user" : references
    "t_transaction" }o--|| "m_transaction" : references
    "m_costqueue" }o--|| "m_costtype" : references
    "c_countrygroup_trl" }o--|| "ad_user" : references
    "c_charge_acct" }o--|| "c_acctschema" : references
    "c_country_trl" }o--|| "ad_language" : references
    "m_product_po" }o--|| "ad_client" : references
    "ad_orginfo" }o--|| "ad_orgtype" : references
    "i_invoice" }o--|| "c_1099box" : references
    "b_offer" }o--|| "b_sellerfunds" : references
    "m_shippingtransactionline" }o--|| "m_packagemps" : references
    "hr_period" }o--|| "c_year" : references
    "m_pricelist_trl" }o--|| "m_pricelist" : references
    "dd_orderline" }o--|| "m_attributesetinstance" : references
    "c_projectissuema" }o--|| "m_attributesetinstance" : references
    "pp_mrp" }o--|| "ad_user" : references
    "gl_journal" }o--|| "gl_journal" : references
    "ad_replicationtable" }o--|| "ad_entitytype" : references
    "c_orgassignment" }o--|| "ad_user" : references
    "i_order" }o--|| "ad_org" : references
    "ad_user" }o--|| "c_bpartner" : references
    "ad_registration" }o--|| "c_location" : references
    "ad_importtemplateaccess" }o--|| "ad_user" : references
    "hr_listversion" }o--|| "hr_list" : references
    "pp_order" }o--|| "c_elementvalue" : references
    "i_invoice" }o--|| "c_invoice" : references
    "m_promotiondistribution" }o--|| "m_promotion" : references
    "c_invoicebatch" }o--|| "c_currency" : references
    "ad_searchdefinition" }o--|| "ad_message" : references
    "ad_tab" }o--|| "ad_client" : references
    "r_request" }o--|| "c_bpartner" : references
    "ad_tab" }o--|| "ad_tab" : references
    "c_paymenttransaction" }o--|| "c_paymenttransaction" : references
    "c_opportunity" }o--|| "c_order" : references
    "c_acctschema_element" }o--|| "c_location" : references
    "m_movement" }o--|| "c_activity" : references
    "a_registrationvalue" }o--|| "a_registration" : references
    "t_spool" }o--|| "ad_pinstance" : references
    "k_indexstop" }o--|| "r_requesttype" : references
    "m_product_po" }o--|| "c_currency" : references
    "ad_clientinfo" }o--|| "m_product" : references
    "i_gljournal" }o--|| "c_elementvalue" : references
    "i_invoice" }o--|| "c_charge" : references
    "c_bankaccountdoc" }o--|| "c_bankaccount" : references
    "hr_movement" }o--|| "ad_rule" : references
    "c_salesregion_trl" }o--|| "ad_org" : references
    "c_bankstatement" }o--|| "c_bankaccount" : references
    "gl_journalline" }o--|| "c_elementvalue" : references
    "m_pricelist_version_trl" }o--|| "ad_client" : references
    "m_bomalternative" }o--|| "m_product" : references
    "i_fajournal" }o--|| "c_location" : references
    "ad_tree_favorite_node" }o--|| "ad_tree_favorite_node" : references
    "m_inout" }o--|| "c_activity" : references
    "m_product_po" }o--|| "c_bpartner" : references
    "i_gljournal" }o--|| "gl_budget" : references
    "r_request" }o--|| "r_resolution" : references
    "PA_DocumentStatus_Trl" }o--|| "pa_documentstatus" : references
    "c_depositbatch" }o--|| "c_bankaccount" : references
    "c_rfq_topicsubscriber" }o--|| "c_bpartner_location" : references
    "c_invoicetax" }o--|| "c_tax" : references
    "c_interorg_acct" }o--|| "ad_org" : references
    "pp_cost_collector" }o--|| "c_activity" : references
    "ad_modelvalidator" }o--|| "ad_entitytype" : references
    "ad_toolbarbutton" }o--|| "ad_entitytype" : references
    "ad_field" }o--|| "ad_chart" : references
    "i_fixedasset" }o--|| "c_uom" : references
    "m_inout" }o--|| "c_project" : references
    "gl_distribution" }o--|| "m_product" : references
    "c_acctschema_gl" }o--|| "c_acctschema" : references
    "ad_schedulerrecipient" }o--|| "ad_scheduler" : references
    "m_rmatax" }o--|| "m_rma" : references
    "c_orderline" }o--|| "c_activity" : references
    "ad_table_access" }o--|| "ad_client" : references
    "ad_form_trl" }o--|| "ad_language" : references
    "m_demandline" }o--|| "m_demand" : references
    "m_matchinv" }o--|| "c_invoiceline" : references
    "r_requestaction" }o--|| "m_rma" : references
    "hr_concept_acct" }o--|| "c_elementvalue" : references
    "i_asset" }o--|| "a_asset_group" : references
    "c_dunningrunentry" }o--|| "c_bpartner_location" : references
    "i_fajournal" }o--|| "gl_journalline" : references
    "ad_package_exp_detail" }o--|| "ad_entitytype" : references
    "hr_attribute" }o--|| "c_validcombination" : references
    "t_invoicegl" }o--|| "fact_acct" : references
    "r_requestprocessor_route" }o--|| "r_requestprocessor" : references
    "ad_language" }o--|| "ad_client" : references
    "c_acctschema_element" }o--|| "c_activity" : references
    "pa_reportcolumn" }o--|| "pa_reportcolumn" : references
    "ad_reportview_col" }o--|| "ad_column" : references
    "m_pricelist" }o--|| "m_pricelist" : references
    "r_request" }o--|| "c_invoice" : references
    "c_commissionline" }o--|| "c_bpartner" : references
    "m_inventory" }o--|| "c_doctype" : references
    "fact_acct" }o--|| "c_activity" : references
    "c_servicelevel" }o--|| "m_product" : references
    "m_inventory" }o--|| "c_conversiontype" : references
    "hr_movement" }o--|| "hr_process" : references
    "pp_order_cost" }o--|| "m_costtype" : references
    "ad_wf_node" }o--|| "r_mailtext" : references
    "ad_window" }o--|| "ad_entitytype" : references
    "c_payselectioncheck" }o--|| "c_payselection" : references
    "a_depreciation_entry" }o--|| "gl_category" : references
    "r_request" }o--|| "c_activity" : references
    "m_movementline" }o--|| "m_attributesetinstance" : references
    "s_expensetype" }o--|| "m_product_category" : references
    "m_warehouse_acct" }o--|| "m_warehouse" : references
    "cm_cstage_element" }o--|| "cm_cstage" : references
    "ad_chartdatasource" }o--|| "ad_entitytype" : references
    "a_asset_addition" }o--|| "i_fixedasset" : references
    "ad_label_trl" }o--|| "ad_org" : references
    "fact_acct_summary" }o--|| "c_subacct" : references
    "c_rfq_topicsubscriber" }o--|| "c_rfq_topic" : references
    "ad_window_access" }o--|| "ad_client" : references
    "pp_order_bom" }o--|| "m_changenotice" : references
    "i_order" }o--|| "c_tax" : references
    "fact_acct_summary" }o--|| "c_campaign" : references
    "hr_concept_acct" }o--|| "c_validcombination" : references
    "b_buyerfunds" }o--|| "ad_user" : references
    "m_productpricevendorbreak" }o--|| "m_pricelist_version" : references
    "ad_recentitem" }o--|| "ad_tab" : references
    "ad_userdef_proc" }o--|| "ad_user" : references
    "m_costdetail" }o--|| "m_matchinv" : references
    "i_fixedasset" }o--|| "a_asset_type" : references
    "c_nonbusinessday" }o--|| "c_calendar" : references
    "ad_note" }o--|| "ad_user" : references
    "asp_clientexception" }o--|| "ad_process_para" : references
    "c_taxprovider" }o--|| "ad_client" : references
    "c_orderline" }o--|| "ad_org" : references
    "ad_wf_eventaudit" }o--|| "ad_user" : references
    "cm_accesscontainer" }o--|| "cm_container" : references
    "c_period" }o--|| "ad_org" : references
    "c_bp_edi" }o--|| "m_warehouse" : references
    "dd_orderline" }o--|| "ad_org" : references
    "ws_webservicetypeaccess" }o--|| "ws_webservicetype" : references
    "i_asset" }o--|| "c_location" : references
    "ad_column" }o--|| "ad_element" : references
    "gl_journalgeneratorline" }o--|| "gl_journalgenerator" : references
    "pp_cost_collector" }o--|| "m_product" : references
    "c_salesstage_trl" }o--|| "ad_user" : references
    "c_order" }o--|| "m_freightcategory" : references
    "r_request" }o--|| "ad_table" : references
    "gl_journal" }o--|| "gl_budget" : references
    "c_cycle" }o--|| "c_currency" : references
    "c_rfqresponselineqty" }o--|| "c_rfqresponseline" : references
    "pa_dashboardcontent" }o--|| "pa_goal" : references
    "c_pos" }o--|| "m_pricelist" : references
    "i_bpartner" }o--|| "r_interestarea" : references
    "b_topic" }o--|| "b_topiccategory" : references
    "c_orderline" }o--|| "c_bpartner_location" : references
    "ad_wf_responsible" }o--|| "ad_entitytype" : references
    "ad_orgtype" }o--|| "ad_printcolor" : references
    "ad_treebar" }o--|| "ad_tree" : references
    "ad_record_access" }o--|| "ad_table" : references
    "m_product" }o--|| "ad_client" : references
    "c_allocationhdr" }o--|| "c_allocationhdr" : references
    "cm_container_trl" }o--|| "ad_language" : references
    "pp_order_workflow_trl" }o--|| "ad_language" : references
    "m_movementline" }o--|| "dd_orderline" : references
    "r_requestprocessor" }o--|| "ad_schedule" : references
    "cm_container" }o--|| "cm_webproject" : references
    "ad_wf_node" }o--|| "ad_workflow" : references
    "pa_measurecalc" }o--|| "ad_entitytype" : references
    "ad_wf_process" }o--|| "ad_wf_process" : references
    "i_product" }o--|| "m_product_category" : references
    "pp_order_bom" }o--|| "m_attributesetinstance" : references
    "asp_ref_list" }o--|| "asp_level" : references
    "a_depreciation_exp" }o--|| "a_asset" : references
    "fact_acct" }o--|| "c_bpartner" : references
    "fact_acct" }o--|| "gl_budget" : references
    "r_requesttypeupdates" }o--|| "ad_user" : references
    "c_cashplan" }o--|| "ad_org" : references
    "c_taxdefinition" }o--|| "c_taxcategory" : references
    "r_requestupdate" }o--|| "r_request" : references
    "ad_userdef_theme" }o--|| "ad_role" : references
    "m_rmaline" }o--|| "m_inoutline" : references
    "a_asset_change_amt" }o--|| "a_asset_change" : references
    "c_allocationline" }o--|| "c_payment" : references
    "hr_movement" }o--|| "hr_job" : references
    "c_invoicebatchline" }o--|| "c_bpartner_location" : references
    "c_commissionamt" }o--|| "c_commissionline" : references
    "i_fixedasset" }o--|| "m_product" : references
    "ad_statuslineusedin" }o--|| "ad_entitytype" : references
    "cm_media" }o--|| "cm_webproject" : references
    "m_productpricevendorbreak" }o--|| "c_bpartner" : references
    "ad_chartdatasource_trl" }o--|| "ad_chartdatasource" : references
    "ad_desktop_trl" }o--|| "ad_language" : references
    "fact_acct_summary" }o--|| "c_salesregion" : references
    "gl_distributionline" }o--|| "c_bpartner" : references
    "m_storagereservationlog" }o--|| "m_attributesetinstance" : references
    "ad_printformat" }o--|| "ad_printcolor" : references
    "r_requestaction" }o--|| "c_invoice" : references
    "pa_reportcolumn" }o--|| "m_product" : references
    "i_invoice" }o--|| "c_bpartner" : references
    "i_order" }o--|| "c_project" : references
    "a_asset_delivery" }o--|| "m_productdownload" : references
    "ad_column" }o--|| "ad_reference" : references
    "i_gljournal" }o--|| "ad_org" : references
    "c_servicelevelline" }o--|| "c_servicelevel" : references
    "m_product" }o--|| "m_attributeset" : references
    "ad_tablepartition" }o--|| "ad_column" : references
    "c_rfq" }o--|| "c_bpartner" : references
    "a_depreciation_exp" }o--|| "a_asset_addition" : references
    "c_invoiceline" }o--|| "c_elementvalue" : references
    "hr_movement" }o--|| "c_activity" : references
    "m_attributeinstanceline" }o--|| "ad_client" : references
    "gl_journalbatch" }o--|| "c_currency" : references
    "c_projectissue" }o--|| "c_project" : references
    "ad_workbench_trl" }o--|| "ad_workbench" : references
    "ad_workflow" }o--|| "ad_table" : references
    "pa_reportsource" }o--|| "c_bpartner" : references
    "c_payment" }o--|| "c_bankaccount" : references
    "a_asset_retirement" }o--|| "c_invoiceline" : references
    "dd_orderline" }o--|| "c_uom" : references
    "c_acctschema_element" }o--|| "c_campaign" : references
    "hr_contract" }o--|| "c_project" : references
    "ad_printformat" }o--|| "ad_printheaderfooter" : references
    "m_inventory" }o--|| "c_project" : references
    "ad_tab" }o--|| "ad_image" : references
    "c_rfq_topic" }o--|| "ad_printformat" : references
    "ad_usermail" }o--|| "ad_user" : references
    "ad_printgraph" }o--|| "ad_printformatitem" : references
    "i_invoice" }o--|| "c_paymentterm" : references
    "pp_product_bom" }o--|| "m_changenotice" : references
    "c_bp_withholding" }o--|| "c_bpartner" : references
    "pp_order_bom" }o--|| "m_product" : references
    "m_rma" }o--|| "c_doctype" : references
    "t_distributionrundetail" }o--|| "m_distributionlistline" : references
    "asp_ref_list" }o--|| "ad_ref_list" : references
    "ad_package_imp" }o--|| "ad_package_imp_proc" : references
    "ad_userdef_proc_parameter" }o--|| "ad_userdef_proc" : references
    "c_recurring" }o--|| "gl_journalbatch" : references
    "c_elementvalue" }o--|| "c_currency" : references
    "c_salesregion_trl" }o--|| "ad_user" : references
    "m_attributeset" }o--|| "m_lotctl" : references
    "a_asset_change" }o--|| "a_asset_retirement" : references
    "i_pricelist" }o--|| "m_pricelist_version" : references
    "pa_report" }o--|| "ad_org" : references
    "ad_printformat" }o--|| "ad_printfont" : references
    "gl_journalgenerator" }o--|| "c_doctype" : references
    "c_campaign_trl" }o--|| "ad_language" : references
    "c_acctschema_element" }o--|| "c_acctschema" : references
    "ad_printcolor_trl" }o--|| "ad_printcolor" : references
    "c_region_trl" }o--|| "c_region" : references
    "ad_preference" }o--|| "ad_process" : references
    "c_paymenttransaction" }o--|| "c_campaign" : references
    "k_index" }o--|| "cm_webproject" : references
    "i_fajournal" }o--|| "c_salesregion" : references
    "hr_movement" }o--|| "pp_cost_collector" : references
    "ws_webservicetypeaccess" }o--|| "ad_role" : references
    "m_commodityshipment" }o--|| "m_product" : references
    "c_bp_vendor_acct" }o--|| "c_acctschema" : references
    "c_location" }o--|| "ad_org" : references
    "c_payselectionline" }o--|| "c_invoice" : references
    "m_pricelist_version_trl" }o--|| "ad_org" : references
    "fact_acct_summary" }o--|| "c_acctschema" : references
    "i_invoice" }o--|| "c_tax" : references
    "gl_journalgenerator" }o--|| "c_acctschema" : references
    "ad_searchdefinition" }o--|| "ad_table" : references
    "c_invoiceline" }o--|| "s_resourceassignment" : references
    "c_commissiondetail" }o--|| "c_invoiceline" : references
    "i_asset" }o--|| "c_validcombination" : references
    "fact_acct" }o--|| "c_campaign" : references
    "dd_networkdistribution" }o--|| "m_changenotice" : references
    "pp_order" }o--|| "m_warehouse" : references
    "ad_user" }o--|| "c_campaign" : references
    "c_paymenttransaction" }o--|| "c_charge" : references
    "m_inoutline" }o--|| "c_orderline" : references
    "ad_form_access" }o--|| "ad_role" : references
    "pp_order_workflow_trl" }o--|| "pp_order_workflow" : references
    "ad_tab" }o--|| "ad_org" : references
    "hr_job" }o--|| "ad_user" : references
    "ad_process_access" }o--|| "ad_org" : references
    "i_inventory" }o--|| "m_warehouse" : references
    "c_depositbatchline" }o--|| "c_depositbatch" : references
    "i_conversion_rate" }o--|| "c_currency" : references
    "ad_process_para" }o--|| "ad_process" : references
    "b_topiccategory" }o--|| "b_topictype" : references
    "c_poskey" }o--|| "m_product" : references
    "cm_chat" }o--|| "cm_chattype" : references
    "ad_clientinfo" }o--|| "c_uom" : references
    "cm_ad" }o--|| "cm_media" : references
    "ad_infoprocess" }o--|| "ad_infocolumn" : references
    "gl_distribution" }o--|| "c_acctschema" : references
    "fact_acct" }o--|| "c_period" : references
    "a_asset_group_acct" }o--|| "c_acctschema" : references
    "t_replenish" }o--|| "m_warehouse" : references
    "ad_document_action_access" }o--|| "ad_role" : references
    "m_qualitytestresult" }o--|| "m_qualitytest" : references
    "m_movementline" }o--|| "m_product" : references
    "fact_acct" }o--|| "c_project" : references
    "ad_wf_process" }o--|| "ad_workflow" : references
    "ad_user" }o--|| "ad_client" : references
    "i_inventory" }o--|| "m_inventory" : references
    "m_requisitionline" }o--|| "m_attributesetinstance" : references
    "r_requestaction" }o--|| "ad_role" : references
    "i_inventory" }o--|| "m_product" : references
    "c_invoicebatchline" }o--|| "c_bpartner" : references
    "m_product_qualitytest" }o--|| "m_qualitytest" : references
    "c_bpartner" }o--|| "c_bp_group" : references
    "ad_reference" }o--|| "ad_element" : references
    "s_expensetype" }o--|| "c_taxcategory" : references
    "c_country" }o--|| "c_currency" : references
    "ad_package_imp_detail" }o--|| "ad_table" : references
    "u_posterminal" }o--|| "c_cashbook" : references
    "a_depreciation_forecast" }o--|| "a_asset" : references
    "c_campaign" }o--|| "c_channel" : references
    "dd_order" }o--|| "ad_org" : references
    "c_docbasegroupline" }o--|| "ad_user" : references
    "pa_sla_measure" }o--|| "pa_sla_goal" : references
    "a_asset_addition" }o--|| "m_locator" : references
    "c_dunninglevel" }o--|| "ad_printformat" : references
    "ad_scheduler" }o--|| "ad_user" : references
    "c_cashline" }o--|| "c_charge" : references
    "c_bp_bankaccount" }o--|| "c_bpartner" : references
    "ad_user" }o--|| "c_greeting" : references
    "m_costhistory" }o--|| "m_costelement" : references
    "pp_order" }o--|| "c_campaign" : references
    "c_uom_conversion" }o--|| "ad_org" : references
    "r_requestupdates" }o--|| "r_request" : references
    "a_registration" }o--|| "c_bpartner" : references
    "c_order" }o--|| "c_bpartner_location" : references
    "m_product_bom_old" }o--|| "m_product" : references
    "pp_order" }o--|| "c_orderline" : references
    "c_orderline" }o--|| "m_warehouse" : references
    "a_asset" }o--|| "a_asset" : references
    "m_bomproduct" }o--|| "m_bom" : references
    "c_acctprocessor" }o--|| "ad_schedule" : references
    "testuu_trl" }o--|| "ad_client" : references
    "pa_goal" }o--|| "pa_measure" : references
    "pp_order_node" }o--|| "pp_order" : references
    "m_promotion" }o--|| "c_campaign" : references
    "ad_image" }o--|| "ad_storageprovider" : references
    "m_warehouse" }o--|| "m_locator" : references
    "ad_field_trl" }o--|| "ad_language" : references
    "i_asset" }o--|| "c_acctschema" : references
    "a_asset_acct" }o--|| "a_depreciation_method" : references
    "ad_private_access" }o--|| "ad_user" : references
    "ad_inforelated" }o--|| "ad_infowindow" : references
    "m_locator" }o--|| "ad_client" : references
    "pp_cost_collector" }o--|| "pp_order" : references
    "ad_labelcategory" }o--|| "ad_style" : references
    "hr_list" }o--|| "hr_payroll" : references
    "k_indexstop" }o--|| "c_doctype" : references
    "AD_UserDef_Proc_Parameter" }o--|| "AD_UserDef_Proc" : references
    "i_fajournal" }o--|| "c_project" : references
    "ad_searchdefinition" }o--|| "ad_style" : references
    "pp_mrp" }o--|| "m_requisitionline" : references
    "i_gljournal" }o--|| "c_validcombination" : references
    "r_issueproject" }o--|| "a_asset" : references
    "c_doctype" }o--|| "ad_printformat" : references
    "ad_table" }o--|| "ad_entitytype" : references
    "ad_workbenchwindow" }o--|| "ad_form" : references
    "ad_userdef_proc" }o--|| "ad_language" : references
    "pp_order_bomline" }o--|| "pp_order" : references
    "ad_printgraph" }o--|| "ad_printformat" : references
    "m_shippingtransaction" }o--|| "c_bp_shippingacct" : references
    "a_asset" }o--|| "c_bpartner" : references
    "c_paymenttransaction" }o--|| "c_bp_bankaccount" : references
    "gl_distributionline" }o--|| "c_activity" : references
    "hr_attribute" }o--|| "hr_employee" : references
    "gl_distributionline" }o--|| "c_elementvalue" : references
    "cm_accessmedia" }o--|| "cm_accessprofile" : references
    "m_costhistory" }o--|| "m_attributesetinstance" : references
    "m_product_category_acct" }o--|| "c_validcombination" : references
    "ad_treenodeu1" }o--|| "ad_tree" : references
    "pp_cost_collector" }o--|| "c_project" : references
    "ad_package_exp_detail" }o--|| "ad_infowindow" : references
    "ad_userdef_theme_detail" }o--|| "ad_client" : references
    "c_project_acct" }o--|| "c_project" : references
    "c_bpartner" }o--|| "ad_user" : references
    "i_productplanning" }o--|| "ad_user" : references
    "c_recurring" }o--|| "c_payment" : references
    "ad_recentitem" }o--|| "ad_user" : references
    "c_bp_relation" }o--|| "c_bpartner" : references
    "testuudet" }o--|| "ad_user" : references
    "C_CountryGroup_Trl" }o--|| "C_CountryGroup" : references
    "c_acctschema_gl" }o--|| "c_validcombination" : references
    "i_movement" }o--|| "m_movementline" : references
    "hr_process" }o--|| "hr_job" : references
    "gl_journalline" }o--|| "c_conversiontype" : references
    "m_inoutlineconfirm" }o--|| "c_invoiceline" : references
    "asp_form" }o--|| "ad_form" : references
    "r_requestaction" }o--|| "m_product" : references
    "a_asset_retirement" }o--|| "a_asset" : references
    "pa_report" }o--|| "c_acctschema" : references
    "c_bankstatement" }o--|| "c_doctype" : references
    "w_mailmsg" }o--|| "w_store" : references
    "ad_userdef_proc_parameter" }o--|| "ad_val_rule" : references
    "m_shippingtransaction" }o--|| "m_shipperlabels" : references
    "m_movementconfirm" }o--|| "m_movement" : references
    "gl_journal" }o--|| "c_period" : references
    "m_pricelist_version" }o--|| "m_discountschema" : references
    "pp_order_node_asset" }o--|| "pp_order_workflow" : references
    "m_discountschemaline" }o--|| "c_conversiontype" : references
    "hr_employee" }o--|| "hr_job" : references
    "m_costhistory" }o--|| "m_costtype" : references
    "ad_column" }o--|| "ad_org" : references
    "m_shipperlabels" }o--|| "m_shipper" : references
    "c_invoice" }o--|| "c_payment" : references
    "ad_field" }o--|| "ad_style" : references
    "m_movementlineconfirm" }o--|| "m_movementline" : references
    "c_charge_acct" }o--|| "c_validcombination" : references
    "c_invoiceline" }o--|| "c_projectphase" : references
    "c_invoice" }o--|| "c_currency" : references
    "hr_concept_acct" }o--|| "c_acctschema" : references
    "ad_inforelated" }o--|| "ad_client" : references
    "pa_dashboardpreference" }o--|| "pa_dashboardcontent" : references
    "m_promotionprecondition" }o--|| "m_promotion" : references
    "w_counter" }o--|| "w_countercount" : references
    "ad_clientinfo" }o--|| "ad_image" : references
    "m_production" }o--|| "c_projectphase" : references
    "pa_dashboardcontent" }o--|| "ad_statusline" : references
    "c_taxdeclarationline" }o--|| "c_currency" : references
    "c_order" }o--|| "c_order" : references
    "c_opportunity" }o--|| "c_campaign" : references
    "ad_viewcomponent" }o--|| "ad_entitytype" : references
    "i_bpartner" }o--|| "c_bp_group" : references
    "C_TaxProvider" }o--|| "C_TaxProviderCfg" : references
    "gl_journalgenerator" }o--|| "gl_category" : references
    "t_aging" }o--|| "c_bp_group" : references
    "ad_table_access" }o--|| "ad_table" : references
    "pp_mrp" }o--|| "c_bpartner" : references
    "fact_acct" }o--|| "m_locator" : references
    "m_movement" }o--|| "ad_user" : references
    "ad_statusline" }o--|| "ad_style" : references
    "cm_templatetable" }o--|| "cm_template" : references
    "r_request" }o--|| "m_changenotice" : references
    "s_timeexpenseline" }o--|| "c_invoiceline" : references
    "c_order" }o--|| "c_opportunity" : references
    "c_rfq_topicsubscriber" }o--|| "ad_user" : references
    "ad_user_orgaccess" }o--|| "ad_org" : references
    "a_registrationvalue" }o--|| "a_registrationattribute" : references
    "c_location" }o--|| "c_city" : references
    "cm_accessmedia" }o--|| "cm_media" : references
    "k_comment" }o--|| "k_entry" : references
    "hr_payrollconcept" }o--|| "ad_rule" : references
    "r_mailtext_trl" }o--|| "r_mailtext" : references
    "c_paymenttransaction" }o--|| "c_bpartner" : references
    "t_aging" }o--|| "c_campaign" : references
    "c_landedcost" }o--|| "m_costelement" : references
    "c_order" }o--|| "c_payment" : references
    "dd_orderline" }o--|| "m_product" : references
    "pp_order_nodenext" }o--|| "ad_wf_node" : references
    "ad_form" }o--|| "ad_ctxhelp" : references
    "c_pos" }o--|| "c_bankaccount" : references
    "ad_relationtype" }o--|| "ad_entitytype" : references
    "m_package" }o--|| "c_bpartner_location" : references
    "ws_webservicefieldinput" }o--|| "ad_column" : references
    "m_inventoryline" }o--|| "m_attributesetinstance" : references
    "c_subscription" }o--|| "m_product" : references
    "m_inventory" }o--|| "c_currency" : references
    "ad_postit" }o--|| "ad_user" : references
    "i_productplanning" }o--|| "m_forecast" : references
    "ad_attachmentnote" }o--|| "ad_user" : references
    "AD_UserDef_Info_Column" }o--|| "AD_UserDef_Info" : references
    "ad_ref_table" }o--|| "ad_column" : references
    "ad_authorizationcredential" }o--|| "ad_authorizationprovider" : references
    "s_timeexpense" }o--|| "c_bpartner" : references
    "t_report" }o--|| "pa_reportline" : references
    "m_shippingtransaction" }o--|| "c_invoice" : references
    "c_validcombination" }o--|| "c_campaign" : references
    "b_bidcomment" }o--|| "ad_user" : references
    "m_rmatax" }o--|| "c_taxprovider" : references
    "ad_process_trl" }o--|| "ad_process" : references
    "m_promotionreward" }o--|| "c_charge" : references
    "c_userremuneration" }o--|| "ad_user" : references
    "pp_order" }o--|| "c_uom" : references
    "pp_order_node" }o--|| "ad_wf_block" : references
    "ad_workflow" }o--|| "ad_wf_node" : references
    "c_invoiceline" }o--|| "c_project" : references
    "ad_workflow_access" }o--|| "ad_role" : references
    "c_bpartner_product" }o--|| "c_bpartner" : references
    "c_invoice" }o--|| "c_cashline" : references
    "c_taxdefinition" }o--|| "m_product_category" : references
    "ad_printformat" }o--|| "ad_printtableformat" : references
    "ad_wf_activity" }o--|| "ad_user" : references
    "dd_order" }o--|| "c_activity" : references
    "m_product_category_trl" }o--|| "ad_language" : references
    "ad_package_exp_common" }o--|| "ad_table" : references
    "c_bankstatementline" }o--|| "c_bankstatement" : references
    "a_asset_group_acct" }o--|| "a_asset_group" : references
    "c_jobremuneration" }o--|| "c_remuneration" : references
    "hr_movement" }o--|| "hr_concept" : references
    "cm_webproject_domain" }o--|| "cm_container" : references
    "m_inoutline" }o--|| "m_inoutline" : references
    "m_warehouse" }o--|| "ad_client" : references
    "c_bp_customer_acct" }o--|| "c_acctschema" : references
    "pa_reportcolumn_trl" }o--|| "pa_reportcolumn" : references
    "k_synonym" }o--|| "ad_language" : references
    "c_salesregion_trl" }o--|| "ad_language" : references
    "pp_order_bomline" }o--|| "m_product" : references
    "c_validcombination" }o--|| "c_project" : references
    "a_depreciation_entry" }o--|| "c_period" : references
    "ad_user_roles" }o--|| "ad_org" : references
    "c_periodcontrol" }o--|| "c_period" : references
    "c_commissionline" }o--|| "c_bp_group" : references
    "c_projectline" }o--|| "c_project" : references
    "r_request" }o--|| "m_inout" : references
    "i_fixedasset" }o--|| "m_locator" : references
    "m_rma" }o--|| "c_order" : references
    "dd_order" }o--|| "c_doctype" : references
    "asp_field" }o--|| "ad_field" : references
    "ad_tablevalrule" }o--|| "ad_role" : references
    "c_orderlandedcostallocation" }o--|| "c_orderlandedcost" : references
    "c_paymentterm_trl" }o--|| "ad_language" : references
    "c_acctschema_element" }o--|| "ad_org" : references
    "c_commissionrun" }o--|| "c_invoice" : references
    "c_country_trl" }o--|| "c_country" : references
    "mfa_method" }o--|| "r_mailtext" : references
    "m_product" }o--|| "c_uom" : references
    "m_locator" }o--|| "m_warehouse" : references
    "c_project" }o--|| "m_pricelist_version" : references
    "ad_wf_node" }o--|| "ad_ctxhelp" : references
    "MFA_Rule" }o--|| "MFA_Method" : references
    "i_reportline" }o--|| "pa_reportlineset" : references
    "i_order" }o--|| "m_pricelist" : references
    "cm_chattype" }o--|| "ad_table" : references
    "c_cashplan" }o--|| "c_bpartner" : references
    "pa_reportsource" }o--|| "ad_org" : references
    "ad_tree" }o--|| "ad_table" : references
    "c_countrygroup_trl" }o--|| "c_countrygroup" : references
    "c_invoiceline" }o--|| "c_uom" : references
    "c_landedcost" }o--|| "m_inoutline" : references
    "pa_documentstatus" }o--|| "ad_role" : references
    "c_opportunity" }o--|| "c_salesstage" : references
    "hr_employee" }o--|| "c_bpartner" : references
    "ad_ctxhelpmsg" }o--|| "ad_ctxhelp" : references
    "c_dunningrunentry" }o--|| "c_bpartner" : references
    "i_gljournal" }o--|| "c_uom" : references
    "ad_userpreference" }o--|| "ad_user" : references
    "c_allocationline" }o--|| "c_order" : references
    "m_costdetail" }o--|| "m_inoutline" : references
    "pp_order_node_product" }o--|| "pp_order_node" : references
    "c_docbasegroup" }o--|| "ad_client" : references
    "ad_user_roles" }o--|| "ad_user" : references
    "m_inout" }o--|| "m_rma" : references
    "m_requisitionline" }o--|| "c_bpartner" : references
    "pa_dashboardcontent_access" }o--|| "ad_client" : references
    "pp_mrp" }o--|| "s_resource" : references
    "m_inventory" }o--|| "ad_org" : references
    "cm_cstagettable" }o--|| "cm_cstage" : references
    "ad_attribute_value" }o--|| "ad_attribute" : references
    "c_orderlandedcost" }o--|| "m_costelement" : references
    "ad_viewcomponent" }o--|| "ad_table" : references
    "ad_labelcategory_trl" }o--|| "ad_user" : references
    "gl_distribution" }o--|| "c_salesregion" : references
    "pp_product_planning" }o--|| "s_resource" : references
    "b_offer" }o--|| "ad_user" : references
    "c_banktransfer" }o--|| "c_bpartner" : references
    "ad_statusline" }o--|| "ad_entitytype" : references
    "i_movement" }o--|| "m_shipper" : references
    "c_taxdefinition" }o--|| "m_product" : references
    "c_project" }o--|| "ad_org" : references
    "ad_wf_nextcondition" }o--|| "ad_column" : references
    "m_warehouse" }o--|| "ad_org" : references
    "ad_user_roles" }o--|| "ad_role" : references
    "c_orderline" }o--|| "c_bpartner" : references
    "gl_journalgeneratorsource" }o--|| "gl_journalgeneratorline" : references
    "i_fajournal" }o--|| "c_period" : references
    "w_store_trl" }o--|| "w_store" : references
    "ad_message" }o--|| "ad_org" : references
    "hr_concept" }o--|| "hr_payroll" : references
    "a_depreciation_build" }o--|| "a_asset" : references
    "c_orderlandedcostallocation" }o--|| "c_orderline" : references
    "c_cashplan" }o--|| "c_campaign" : references
    "cm_chatentry" }o--|| "ad_user" : references
    "ad_schedulerrecipient" }o--|| "ad_user" : references
    "fact_acct" }o--|| "c_subacct" : references
    "ad_wlistbox_customization" }o--|| "ad_user" : references
    "w_store" }o--|| "m_pricelist" : references
    "a_asset_addition" }o--|| "c_invoice" : references
    "gl_distributionline" }o--|| "gl_distribution" : references
    "b_buyerfunds" }o--|| "c_payment" : references
    "c_depositbatch" }o--|| "c_currency" : references
    "gl_distribution" }o--|| "c_bpartner" : references
    "ad_issue" }o--|| "r_issueknown" : references
    "c_projecttask" }o--|| "c_task" : references
    "c_order" }o--|| "c_elementvalue" : references
    "ad_userdef_theme" }o--|| "ad_client" : references
    "pp_order_node_asset" }o--|| "pp_order" : references
    "pa_reportcolumn" }o--|| "ad_org" : references
    "m_storagereservationlog" }o--|| "ad_client" : references
    "c_taxdeclarationline" }o--|| "c_invoice" : references
    "ad_infocolumn" }o--|| "ad_reference" : references
    "ad_labelassignment" }o--|| "ad_table" : references
    "m_productionline" }o--|| "m_production" : references
    "ad_issue" }o--|| "r_issueproject" : references
    "c_order" }o--|| "m_warehouse" : references
    "ad_process" }o--|| "ad_workflow" : references
    "ad_attribute" }o--|| "ad_table" : references
    "ad_window" }o--|| "ad_image" : references
    "c_taxdefinition" }o--|| "c_bpartner" : references
    "pa_reportcolumn_trl" }o--|| "ad_language" : references
    "b_offer" }o--|| "b_seller" : references
    "c_docbasegroupline" }o--|| "ad_client" : references
    "hr_process" }o--|| "hr_payroll" : references
    "ws_webservicefieldoutput" }o--|| "ad_column" : references
    "dd_order" }o--|| "c_bpartner_location" : references
    "ad_note" }o--|| "ad_message" : references
    "ad_user" }o--|| "ad_user" : references
    "ad_wf_node" }o--|| "ad_form" : references
    "ws_webservicemethod" }o--|| "ws_webservice" : references
    "hr_process" }o--|| "c_doctype" : references
    "c_orderline" }o--|| "m_product" : references
    "pp_cost_collector" }o--|| "m_locator" : references
    "m_forecast" }o--|| "m_pricelist" : references
    "c_ordersource" }o--|| "ad_client" : references
    "ad_infowindow_trl" }o--|| "ad_infowindow" : references
    "ad_fieldgroup" }o--|| "ad_entitytype" : references
    "m_inout" }o--|| "m_shipper" : references
    "ad_task_access" }o--|| "ad_role" : references
    "m_inoutlineconfirm" }o--|| "m_inoutline" : references
    "i_inoutlineconfirm" }o--|| "m_inoutlineconfirm" : references
    "i_order" }o--|| "m_product" : references
    "ad_printcolor_trl" }o--|| "ad_org" : references
    "pa_achievement" }o--|| "pa_measure" : references
    "c_paymenttransaction" }o--|| "c_order" : references
    "c_order" }o--|| "c_charge" : references
    "r_category" }o--|| "m_product" : references
    "a_asset_acct" }o--|| "a_asset_spread" : references
    "m_shippingtransaction" }o--|| "m_shipperpickuptypes" : references
    "cm_containerttable" }o--|| "cm_container" : references
    "pa_documentstatusaccess" }o--|| "pa_documentstatus" : references
    "m_shipperpackaging" }o--|| "m_shipper" : references
    "a_asset_disposed" }o--|| "c_period" : references
    "s_resourcetype" }o--|| "m_product_category" : references
    "ad_fieldgroup_trl" }o--|| "ad_language" : references
    "i_order" }o--|| "c_orderline" : references
    "m_forecastline" }o--|| "m_warehouse" : references
    "cm_accessnewschannel" }o--|| "cm_newschannel" : references
    "m_shippingtransaction" }o--|| "c_uom" : references
    "ad_clientinfo" }o--|| "c_charge" : references
    "c_taxdeclarationline" }o--|| "c_bpartner" : references
    "ad_package_exp_detail" }o--|| "ad_role" : references
    "c_cashline" }o--|| "c_cash" : references
    "u_posterminal" }o--|| "c_bpartner" : references
    "ad_ldapprocessorlog" }o--|| "ad_ldapprocessor" : references
    "ad_issue" }o--|| "ad_window" : references
    "c_allocationline" }o--|| "c_allocationhdr" : references
    "cm_webproject" }o--|| "ad_tree" : references
    "c_project_acct" }o--|| "c_validcombination" : references
    "m_package" }o--|| "m_shipper" : references
    "pa_documentstatus" }o--|| "ad_entitytype" : references
    "c_elementvalue_trl" }o--|| "c_elementvalue" : references
    "c_acctschema" }o--|| "ad_org" : references
    "r_request" }o--|| "r_category" : references
    "c_invoiceline" }o--|| "c_charge" : references
    "ad_treenodecmt" }o--|| "ad_tree" : references
    "pp_order" }o--|| "ad_workflow" : references
    "m_product_category_trl" }o--|| "ad_user" : references
    "ad_wf_nodenext" }o--|| "ad_wf_node" : references
    "m_attributeset" }o--|| "m_sernoctl" : references
    "c_country" }o--|| "ad_language" : references
    "pp_mrp" }o--|| "m_warehouse" : references
    "m_matchpo" }o--|| "m_matchpo" : references
    "gl_journal" }o--|| "c_acctschema" : references
    "c_pospayment" }o--|| "c_order" : references
    "gl_fund" }o--|| "c_acctschema" : references
    "b_topictype" }o--|| "m_product" : references
    "ad_statusline" }o--|| "ad_user" : references
    "c_recurring" }o--|| "c_invoice" : references
    "pp_order_bomline" }o--|| "m_locator" : references
    "dd_orderline" }o--|| "c_campaign" : references
    "m_pricelist_trl" }o--|| "ad_org" : references
    "t_distributionrundetail" }o--|| "c_bpartner_location" : references
    "ad_wf_nodenext" }o--|| "ad_entitytype" : references
    "a_asset_group_acct" }o--|| "a_depreciation" : references
    "pa_documentstatus" }o--|| "ad_table" : references
    "c_nonbusinessday" }o--|| "ad_client" : references
    "ad_userquery" }o--|| "ad_table" : references
    "c_banktransfer" }o--|| "c_conversiontype" : references
    "m_production" }o--|| "c_activity" : references
    "gl_journalbatch" }o--|| "gl_category" : references
    "c_recurringgroup" }o--|| "ad_org" : references
    "i_fajournal" }o--|| "gl_budget" : references
    "ad_user" }o--|| "c_location" : references
    "c_city" }o--|| "ad_client" : references
    "c_orderline" }o--|| "c_project" : references
    "c_orderline" }o--|| "m_attributesetinstance" : references
    "fact_acct_summary" }o--|| "c_elementvalue" : references
    "r_requestaction" }o--|| "r_category" : references
    "ad_ref_table" }o--|| "ad_window" : references
    "c_pos" }o--|| "c_cashbook" : references
    "r_request" }o--|| "a_asset" : references
    "gl_fundrestriction" }o--|| "gl_fund" : references
    "m_shipper" }o--|| "m_shippercfg" : references
    "m_promotionreward" }o--|| "m_promotiondistribution" : references
    "pp_order_node" }o--|| "pp_order_workflow" : references
    "m_inout" }o--|| "ad_org" : references
    "ad_pinstance_log" }o--|| "ad_table" : references
    "t_invoicegl" }o--|| "c_conversiontype" : references
    "pa_reportline_trl" }o--|| "ad_language" : references
    "i_pricelist" }o--|| "c_uom" : references
    "cm_container" }o--|| "cm_template" : references
    "c_invoice" }o--|| "c_paymentterm" : references
    "a_asset_change" }o--|| "ad_user" : references
    "gl_budgetcontrol" }o--|| "gl_budget" : references
    "c_paymenttransaction" }o--|| "c_conversiontype" : references
    "gl_category_trl" }o--|| "ad_org" : references
    "c_element" }o--|| "ad_org" : references
    "c_invoicebatchline" }o--|| "c_invoiceline" : references
    "r_categoryupdates" }o--|| "r_category" : references
    "gl_journalline" }o--|| "ad_org" : references
    "m_bomproduct" }o--|| "m_attributesetinstance" : references
    "b_bid" }o--|| "ad_user" : references
    "c_nonbusinessday" }o--|| "ad_org" : references
    "r_requestaction" }o--|| "m_inout" : references
    "pp_order_workflow" }o--|| "ad_table" : references
    "ad_label_trl" }o--|| "ad_client" : references
    "ad_wf_node_trl" }o--|| "ad_language" : references
    "m_shippingtransaction" }o--|| "m_package" : references
    "ad_searchdefinition" }o--|| "ad_entitytype" : references
    "m_demanddetail" }o--|| "m_requisitionline" : references
    "ad_column" }o--|| "ad_table" : references
    "ad_message" }o--|| "ad_entitytype" : references
    "c_orderlandedcost" }o--|| "c_order" : references
    "c_cashplanline" }o--|| "c_activity" : references
    "ad_archive" }o--|| "ad_table" : references
    "m_inventorylinema" }o--|| "m_attributesetinstance" : references
    "c_invoice" }o--|| "c_bpartner" : references
    "i_gljournal" }o--|| "c_campaign" : references
    "ad_sequence" }o--|| "ad_org" : references
    "ad_userdef_info_column" }o--|| "ad_val_rule" : references
    "r_requesttype" }o--|| "r_statuscategory" : references
    "a_asset" }o--|| "a_asset_type" : references
    "gl_journalline" }o--|| "m_product" : references
    "s_resourceunavailable" }o--|| "s_resource" : references
    "c_project" }o--|| "c_currency" : references
    "ad_wf_activityapprover" }o--|| "ad_user" : references
    "dd_order" }o--|| "c_charge" : references
    "i_asset" }o--|| "m_product" : references
    "s_timeexpenseline" }o--|| "s_timetype" : references
    "k_topic" }o--|| "k_type" : references
    "ad_userdef_field" }o--|| "pa_dashboardcontent" : references
    "ad_importtemplate" }o--|| "ad_user" : references
    "i_hr_movement" }o--|| "hr_concept" : references
    "m_inout" }o--|| "c_bpartner_location" : references
    "ad_package_exp_detail" }o--|| "ad_process" : references
    "c_region_trl" }o--|| "ad_client" : references
    "a_asset_group_trl" }o--|| "ad_language" : references
    "gl_distributionline" }o--|| "c_campaign" : references
    "ad_color_trl" }o--|| "ad_user" : references
    "c_validcombination" }o--|| "c_elementvalue" : references
    "c_taxdefinition" }o--|| "c_taxgroup" : references
    "m_product" }o--|| "ad_org" : references
    "c_payment" }o--|| "c_banktransfer" : references
    "c_validcombination" }o--|| "c_subacct" : references
    "gl_journalline" }o--|| "c_location" : references
    "c_dunningrunline" }o--|| "c_dunningrunentry" : references
    "c_interorg_acct" }o--|| "c_validcombination" : references
    "ad_document_action_access" }o--|| "c_doctype" : references
    "i_invoice" }o--|| "c_location" : references
    "i_order" }o--|| "c_currency" : references
    "m_sernoctlexclude" }o--|| "ad_table" : references
    "c_rfq" }o--|| "c_bpartner_location" : references
    "m_inoutlineconfirm" }o--|| "m_inoutconfirm" : references
    "c_invoice" }o--|| "m_pricelist" : references
    "c_servicelevel" }o--|| "c_revenuerecognition_plan" : references
    "AD_Label_Trl" }o--|| "AD_Label" : references
    "asp_workflow" }o--|| "ad_workflow" : references
    "pa_reportline" }o--|| "pa_reportlineset" : references
    "pp_cost_collector" }o--|| "pp_order_workflow" : references
    "ad_ref_list" }o--|| "ad_org" : references
    "m_promotionprecondition" }o--|| "m_pricelist" : references
    "hr_list" }o--|| "hr_department" : references
    "ad_package_exp_detail" }o--|| "ad_printformat" : references
    "i_movement" }o--|| "m_locator" : references
    "ad_workbenchwindow" }o--|| "ad_workbench" : references
    "m_requisitionline" }o--|| "c_orderline" : references
    "i_product" }o--|| "m_attributeset" : references
    "ad_preference" }o--|| "ad_org" : references
    "r_issueproject" }o--|| "c_project" : references
    "pp_order_node_trl" }o--|| "ad_language" : references
    "m_cost" }o--|| "m_costtype" : references
    "c_paymenttransaction" }o--|| "c_paymentprocessor" : references
    "pa_dashboardcontent" }o--|| "ad_window" : references
    "a_asset_delivery" }o--|| "a_asset" : references
    "m_relatedproduct" }o--|| "m_product" : references
    "c_cashbook" }o--|| "c_currency" : references
    "m_replenish" }o--|| "m_locator" : references
    "pp_wf_node_asset" }o--|| "ad_wf_node" : references
    "i_fajournal" }o--|| "gl_journal" : references
    "ad_broadcastmessage" }o--|| "ad_client" : references
    "ad_package_exp_detail" }o--|| "ad_workbench" : references
    "pp_order_node" }o--|| "c_bpartner" : references
    "qm_specification" }o--|| "ad_workflow" : references
    "ad_searchdefinition" }o--|| "ad_column" : references
    "c_rfq_topicsubscriberonly" }o--|| "m_product_category" : references
    "c_elementvalue" }o--|| "c_bankaccount" : references
    "pp_wf_node_asset" }o--|| "a_asset" : references
    "c_interorg_acct" }o--|| "c_acctschema" : references
    "ad_reportview_col" }o--|| "ad_reportview" : references
    "ad_importtemplateaccess" }o--|| "ad_org" : references
    "t_trialbalance" }o--|| "ad_pinstance" : references
    "m_forecastline" }o--|| "ad_user" : references
    "asp_clientexception" }o--|| "ad_field" : references
    "i_fixedasset" }o--|| "c_acctschema" : references
    "m_movement" }o--|| "c_bpartner_location" : references
    "ad_fieldsuggestion" }o--|| "ad_language" : references
    "ws_webservicetype" }o--|| "ad_table" : references
    "i_fixedasset" }o--|| "a_asset" : references
    "c_paymentbatch" }o--|| "c_paymentprocessor" : references
    "c_invoice" }o--|| "m_rma" : references
    "ad_orginfo" }o--|| "ad_user" : references
    "hr_concept" }o--|| "hr_concept_category" : references
    "r_mailtext_trl" }o--|| "ad_language" : references
    "c_opportunity" }o--|| "ad_user" : references
    "m_storagereservation" }o--|| "m_product" : references
    "test" }o--|| "c_validcombination" : references
    "c_invoice" }o--|| "c_doctype" : references
    "qm_specification" }o--|| "m_product" : references
    "c_uom_conversion" }o--|| "ad_client" : references
    "c_orderline" }o--|| "c_orderline" : references
    "m_attributesetinstance" }o--|| "m_attributeset" : references
    "c_bankstatementline" }o--|| "c_charge" : references
    "ad_workbenchwindow" }o--|| "ad_window" : references
    "r_requestprocessor" }o--|| "ad_user" : references
    "ad_package_exp_detail" }o--|| "ad_workflow" : references
    "i_invoice" }o--|| "c_project" : references
    "hr_process" }o--|| "c_payselection" : references
    "m_locator" }o--|| "m_locatortype" : references
    "c_rfqline" }o--|| "m_attributesetinstance" : references
    "ad_sequence_no" }o--|| "ad_org" : references
    "m_transaction" }o--|| "m_movementline" : references
    "ad_tablevalrule" }o--|| "ad_table" : references
    "c_projectline" }o--|| "c_projecttask" : references
    "m_rmaline" }o--|| "m_rma" : references
    "pp_order_bom" }o--|| "c_uom" : references
    "c_revenuerecog_service" }o--|| "ad_org" : references
    "ad_tableindex" }o--|| "ad_table" : references
    "ad_printlabel" }o--|| "ad_labelprinter" : references
    "m_inoutline" }o--|| "m_product" : references
    "c_paymentallocate" }o--|| "c_invoice" : references
    "c_payment" }o--|| "c_paymentprocessor" : references
    "ad_column" }o--|| "ad_message" : references
    "i_invoice" }o--|| "c_campaign" : references
    "pa_reportline_trl" }o--|| "pa_reportline" : references
    "m_storagereservationlog" }o--|| "ad_org" : references
    "m_productionline" }o--|| "m_locator" : references
    "ad_registration" }o--|| "c_currency" : references
    "ad_broadcastmessage_trl" }o--|| "ad_language" : references
    "c_taxdeclarationline" }o--|| "c_invoiceline" : references
    "m_distributionrun" }o--|| "c_bpartner" : references
    "m_lot" }o--|| "m_lotctl" : references
    "ad_ref_table" }o--|| "ad_client" : references
    "ad_table" }o--|| "ad_org" : references
    "r_groupupdates" }o--|| "ad_user" : references
    "ad_workbench" }o--|| "ad_color" : references
    "m_matchinv" }o--|| "m_inoutline" : references
    "ad_role" }o--|| "c_currency" : references
    "m_costdetail" }o--|| "m_movementline" : references
    "pa_measure" }o--|| "pa_ratio" : references
    "c_taxprovider" }o--|| "ad_org" : references
    "ad_printlabelline" }o--|| "ad_labelprinterfunction" : references
    "i_invoice" }o--|| "c_currency" : references
    "c_chargetype_doctype" }o--|| "c_chargetype" : references
    "ad_printformatitem_trl" }o--|| "ad_language" : references
    "ad_infoprocess" }o--|| "ad_infowindow" : references
    "c_paymenttransaction" }o--|| "c_invoice" : references
    "pa_goalrestriction" }o--|| "m_product_category" : references
    "m_bp_price" }o--|| "m_product" : references
    "c_payselectionline" }o--|| "c_payselection" : references
    "pa_reportcolumn" }o--|| "gl_budget" : references
    "m_costdetail" }o--|| "m_inventoryline" : references
    "t_transaction" }o--|| "m_locator" : references
    "i_gljournal" }o--|| "gl_journalline" : references
    "ad_package_imp_backup" }o--|| "ad_column" : references
    "gl_distribution" }o--|| "c_elementvalue" : references
    "hr_list" }o--|| "hr_listtype" : references
    "gl_distribution" }o--|| "c_project" : references
    "s_timeexpenseline" }o--|| "c_orderline" : references
    "m_inout" }o--|| "c_charge" : references
    "ad_printformat" }o--|| "ad_process" : references
    "ad_alertrule" }o--|| "ad_table" : references
    "m_rmatax" }o--|| "c_tax" : references
    "i_invoice" }o--|| "c_doctype" : references
    "ad_process_trl" }o--|| "ad_language" : references
    "gl_journalgeneratorline" }o--|| "c_bpartner" : references
    "pa_ratio" }o--|| "c_acctschema" : references
    "m_distributionrun" }o--|| "c_bpartner_location" : references
    "k_indexstop" }o--|| "cm_webproject" : references
    "c_order" }o--|| "ad_user" : references
    "a_asset" }o--|| "m_inoutline" : references
    "m_attributesetinstance" }o--|| "m_lot" : references
    "a_asset_group" }o--|| "a_asset_class" : references
    "ad_wf_node" }o--|| "ad_wf_responsible" : references
    "ad_printtableformat" }o--|| "ad_image" : references
    "r_requestupdate" }o--|| "m_product" : references
    "pa_documentstatus" }o--|| "ad_printcolor" : references
    "r_requestaction" }o--|| "r_resolution" : references
    "w_clickcount" }o--|| "c_bpartner" : references
    "ad_table_access" }o--|| "ad_role" : references
    "gl_journalgenerator" }o--|| "c_elementvalue" : references
    "c_recurring" }o--|| "c_order" : references
    "cm_accessstage" }o--|| "cm_cstage" : references
    "m_inout" }o--|| "c_order" : references
    "cm_cstage_element_trl" }o--|| "cm_cstage_element" : references
    "pp_cost_collector" }o--|| "pp_order_node" : references
    "c_dunningrun" }o--|| "c_dunning" : references
    "pp_order_node" }o--|| "ad_wf_responsible" : references
    "ad_infowindow" }o--|| "ad_entitytype" : references
    "i_bpartner" }o--|| "c_bpartner" : references
    "ad_column" }o--|| "ad_val_rule" : references
    "m_shipperpackagingcfg" }o--|| "m_shippercfg" : references
    "c_task" }o--|| "c_phase" : references
    "r_requestaction" }o--|| "ad_user" : references
    "m_product_acct" }o--|| "c_acctschema" : references
    "i_order" }o--|| "c_paymentterm" : references
    "ad_userdef_theme" }o--|| "ad_org" : references
    "ad_verifymigration" }o--|| "ad_client" : references
    "pa_measure" }o--|| "c_projecttype" : references
    "t_aging" }o--|| "ad_pinstance" : references
    "ad_message" }o--|| "ad_client" : references
    "c_salesstage_trl" }o--|| "ad_org" : references
    "ad_fieldsuggestion" }o--|| "ad_client" : references
    "c_rfq_topicsubscriber" }o--|| "c_bpartner" : references
    "m_production" }o--|| "m_product" : references
    "ad_wf_node" }o--|| "ad_client" : references
    "hr_listline" }o--|| "hr_listversion" : references
    "ad_task" }o--|| "ad_ctxhelp" : references
    "pp_cost_collector" }o--|| "c_uom" : references
    "c_subscription" }o--|| "c_bpartner" : references
    "ad_wf_node" }o--|| "s_resource" : references
    "c_acctschema_element" }o--|| "m_product" : references
    "m_matchpo" }o--|| "c_orderline" : references
    "m_package" }o--|| "m_inout" : references
    "ad_replicationdocument" }o--|| "c_doctype" : references
    "c_payselection" }o--|| "c_bankaccount" : references
    "m_promotionprecondition" }o--|| "c_activity" : references
    "pa_hierarchy" }o--|| "ad_tree" : references
    "i_productplanning" }o--|| "dd_networkdistribution" : references
    "c_invoicebatchline" }o--|| "c_elementvalue" : references
    "c_bp_shippingacct" }o--|| "c_bpartner" : references
    "c_projectline" }o--|| "c_projectissue" : references
    "m_product" }o--|| "ad_user" : references
    "m_pricelist_trl" }o--|| "ad_client" : references
    "ad_wf_responsible" }o--|| "ad_user" : references
    "m_storageonhand" }o--|| "m_locator" : references
    "pp_order_node" }o--|| "ad_window" : references
    "m_inout" }o--|| "c_bpartner" : references
    "i_order" }o--|| "c_bpartner" : references
    "m_product" }o--|| "m_parttype" : references
    "c_currency_acct" }o--|| "c_acctschema" : references
    "c_bankstatementloader" }o--|| "c_bankaccount" : references
    "cm_cstagettable" }o--|| "cm_templatetable" : references
    "m_movement" }o--|| "c_project" : references
    "i_invoice" }o--|| "c_activity" : references
    "c_poskey" }o--|| "ad_printfont" : references
    "c_acctschema_element" }o--|| "c_salesregion" : references
    "c_commission" }o--|| "c_currency" : references
    "hr_movement" }o--|| "hr_department" : references
    "m_transaction" }o--|| "pp_cost_collector" : references
    "r_request" }o--|| "c_order" : references
    "imp_processorlog" }o--|| "imp_processor" : references
    "t_replenish" }o--|| "m_product" : references
    "ad_package_exp_detail" }o--|| "ad_modelvalidator" : references
    "ad_statusline" }o--|| "ad_org" : references
    "a_asset_addition" }o--|| "c_currency" : references
    "ad_desktopworkbench" }o--|| "ad_workbench" : references
    "m_production" }o--|| "m_production" : references
    "m_costdetail" }o--|| "c_orderline" : references
    "m_movement" }o--|| "c_doctype" : references
    "asp_process" }o--|| "asp_level" : references
    "ad_indexcolumn" }o--|| "ad_column" : references
    "c_invoicetax" }o--|| "c_taxprovider" : references
    "m_bomproduct" }o--|| "m_productoperation" : references
    "i_gljournal" }o--|| "c_salesregion" : references
    "ad_postit" }o--|| "ad_client" : references
    "gl_journalline" }o--|| "a_asset" : references
    "c_allocationhdr" }o--|| "c_currency" : references
    "cm_template" }o--|| "cm_webproject" : references
    "m_movementlineconfirm" }o--|| "m_inventoryline" : references
    "m_demandline" }o--|| "c_period" : references
    "m_matchinv" }o--|| "m_matchinv" : references
    "cm_container_url" }o--|| "cm_container" : references
    "c_salesstage_trl" }o--|| "c_salesstage" : references
    "ad_userdef_win" }o--|| "ad_role" : references
    "m_warehouse_acct" }o--|| "c_acctschema" : references
    "ad_labelcategory_trl" }o--|| "ad_labelcategory" : references
    "ad_ctxhelpsuggestion" }o--|| "ad_user" : references
    "c_invoice" }o--|| "c_invoice" : references
    "ad_wf_activity" }o--|| "ad_wf_node" : references
    "pp_wf_node_product" }o--|| "m_product" : references
    "s_timeexpenseline" }o--|| "c_activity" : references
    "asp_tab" }o--|| "ad_tab" : references
    "ad_wf_node" }o--|| "ad_process" : references
    "asp_process_para" }o--|| "ad_process_para" : references
    "pa_measure" }o--|| "pa_measurecalc" : references
    "hr_department" }o--|| "c_activity" : references
    "c_bpartner" }o--|| "ad_language" : references
    "ad_package_exp_detail" }o--|| "ad_menu" : references
    "gl_journalline" }o--|| "c_bpartner" : references
    "ad_infocolumn_trl" }o--|| "ad_infocolumn" : references
    "pa_reportline" }o--|| "pa_reportline" : references
    "m_requisitionline" }o--|| "m_product" : references
    "t_aging" }o--|| "c_currency" : references
    "ad_package_exp_detail" }o--|| "ad_form" : references
    "m_shipperlabelscfg" }o--|| "m_shippercfg" : references
    "dd_networkdistributionline" }o--|| "dd_networkdistribution" : references
    "asp_tab" }o--|| "asp_window" : references
    "m_inventoryline" }o--|| "m_product" : references
    "ad_alert" }o--|| "ad_alertprocessor" : references
    "c_bp_withholding" }o--|| "c_withholding" : references
    "ad_userquery" }o--|| "ad_user" : references
    "hr_concept_category" }o--|| "c_validcombination" : references
    "t_inventoryvalue" }o--|| "m_costelement" : references
    "ad_importtemplate" }o--|| "ad_tab" : references
    "m_product" }o--|| "m_freightcategory" : references
    "c_paymentterm_trl" }o--|| "c_paymentterm" : references
    "ad_userpreference" }o--|| "ad_org" : references
    "cm_mediadeploy" }o--|| "cm_media_server" : references
    "a_asset_group_trl" }o--|| "a_asset_group" : references
    "c_projectissue" }o--|| "m_inoutline" : references
    "a_asset_info_lic" }o--|| "a_asset" : references
    "exp_format" }o--|| "ad_table" : references
    "ad_printformat" }o--|| "ad_table" : references
    "pa_report" }o--|| "c_calendar" : references
    "pa_report" }o--|| "pa_reportcube" : references
    "ad_userdef_field" }o--|| "ad_chart" : references
    "w_advertisement" }o--|| "w_clickcount" : references
    "m_locatortype" }o--|| "ad_client" : references
    "c_dunninglevel" }o--|| "c_paymentterm" : references
    "t_replenish" }o--|| "ad_pinstance" : references
    "ad_color_trl" }o--|| "ad_language" : references
    "ad_window_trl" }o--|| "ad_window" : references
    "s_timeexpenseline" }o--|| "c_bpartner" : references
    "c_region_trl" }o--|| "ad_org" : references
    "ad_importtemplate" }o--|| "ad_client" : references
    "a_asset" }o--|| "m_locator" : references
    "i_elementvalue" }o--|| "c_elementvalue" : references
    "c_commissionline" }o--|| "c_commission" : references
    "m_transactionallocation" }o--|| "m_inventoryline" : references
    "pp_order_workflow" }o--|| "s_resource" : references
    "c_addresstransaction" }o--|| "ad_user" : references
    "C_AddressTransaction" }o--|| "C_AddressValidation" : references
    "dd_order" }o--|| "m_shipper" : references
    "i_bankstatement" }o--|| "c_bankaccount" : references
    "ad_alertrule" }o--|| "ad_alert" : references
    "ad_pinstance" }o--|| "ad_table" : references
    "c_orderline" }o--|| "c_currency" : references
    "pa_sla_goal" }o--|| "c_bpartner" : references
    "t_transaction" }o--|| "m_inventoryline" : references
    "c_countrygroup" }o--|| "ad_client" : references
    "m_requisition" }o--|| "m_warehouse" : references
    "ad_ldapaccess" }o--|| "r_interestarea" : references
    "m_edi" }o--|| "m_warehouse" : references
    "AD_LabelCategoryTable" }o--|| "AD_LabelCategory" : references
    "c_charge" }o--|| "c_taxcategory" : references
    "ad_column" }o--|| "ad_process" : references
    "fact_acct" }o--|| "c_currency" : references
    "i_order" }o--|| "c_bpartner_location" : references
    "ad_preference" }o--|| "ad_infowindow" : references
    "ad_val_rule" }o--|| "ad_entitytype" : references
    "c_invoiceline" }o--|| "m_product" : references
    "pp_product_bomline" }o--|| "m_product" : references
    "cm_cstage_trl" }o--|| "cm_cstage" : references
    "a_asset_delivery" }o--|| "ad_user" : references
    "c_taxprovidercfg" }o--|| "ad_org" : references
    "ad_schedulerrecipient" }o--|| "ad_role" : references
    "ad_pinstance" }o--|| "ad_process" : references
    "c_payment" }o--|| "c_cashbook" : references
    "ad_inforelated" }o--|| "ad_user" : references
    "m_packageline" }o--|| "m_package" : references
    "m_rmaline" }o--|| "m_product" : references
    "ad_pinstance" }o--|| "ad_language" : references
    "fact_acct_summary" }o--|| "c_projecttask" : references
    "m_attributeuse" }o--|| "m_attribute" : references
    "b_bidcomment" }o--|| "b_topic" : references
    "hr_job" }o--|| "hr_department" : references
    "ad_wf_process" }o--|| "ad_table" : references
    "i_productplanning" }o--|| "m_warehouse" : references
    "pa_reportline" }o--|| "gl_budget" : references
    "ad_wf_nodenext" }o--|| "ad_client" : references
    "ad_table_scriptvalidator" }o--|| "ad_table" : references
    "ad_zoomcondition" }o--|| "ad_window" : references
    "hr_movement" }o--|| "c_projecttask" : references
    "m_productoperation" }o--|| "m_product" : references
    "m_attributeinstance" }o--|| "m_attribute" : references
    "m_shippingtransactionline" }o--|| "m_shippingtransaction" : references
    "dd_orderline" }o--|| "m_shipper" : references
    "cm_ad" }o--|| "cm_ad_cat" : references
    "c_acctprocessor" }o--|| "ad_user" : references
    "pp_order_node" }o--|| "ad_task" : references
    "ad_reference" }o--|| "ad_client" : references
    "c_orderline" }o--|| "s_resourceassignment" : references
    "ad_treenodemm" }o--|| "ad_tree" : references
    "r_groupupdates" }o--|| "r_group" : references
    "c_invoicebatchline" }o--|| "ad_org" : references
    "ad_org" }o--|| "ad_client" : references
    "c_order" }o--|| "m_pricelist" : references
    "k_entrycategory" }o--|| "k_categoryvalue" : references
    "m_substitute" }o--|| "m_product" : references
    "pa_report" }o--|| "pa_reportcolumnset" : references
    "testuu_trl" }o--|| "ad_org" : references
    "a_asset_reval_entry" }o--|| "gl_category" : references
    "pp_cost_collector" }o--|| "ad_org" : references
    "ad_wf_node" }o--|| "ad_entitytype" : references
    "a_asset_reval_entry" }o--|| "c_currency" : references
    "m_costdetail" }o--|| "pp_cost_collector" : references
    "hr_employee" }o--|| "hr_payroll" : references
    "m_transaction" }o--|| "m_attributesetinstance" : references
    "c_rfqlineqty" }o--|| "c_rfqline" : references
    "w_advertisement" }o--|| "ad_user" : references
    "ad_wf_nextcondition" }o--|| "ad_entitytype" : references
    "c_bp_group" }o--|| "ad_printcolor" : references
    "pp_order_bom_trl" }o--|| "ad_language" : references
    "c_onlinetrxhistory" }o--|| "ad_table" : references
    "c_bankaccount_processor" }o--|| "c_currency" : references
    "c_subscription_delivery" }o--|| "c_subscription" : references
    "m_costdetail" }o--|| "ad_client" : references
    "i_fixedasset" }o--|| "c_bpartner" : references
    "pa_dashboardcontent" }o--|| "ad_chart" : references
    "m_promotionprecondition" }o--|| "m_warehouse" : references
    "pa_reportsource" }o--|| "c_salesregion" : references
    "m_shipperlabels" }o--|| "m_shipperlabelscfg" : references
    "c_location" }o--|| "c_addressvalidation" : references
    "m_matchinv" }o--|| "m_product" : references
    "c_banktransfer" }o--|| "ad_org" : references
    "m_shippingprocessor" }o--|| "m_shippingprocessorcfg" : references
    "m_packagemps" }o--|| "m_package" : references
    "c_bpartner" }o--|| "c_dunning" : references
    "c_taxdeclarationacct" }o--|| "c_taxdeclaration" : references
    "c_cyclestep" }o--|| "c_cycle" : references
    "c_bpartner" }o--|| "c_greeting" : references
    "c_calendar" }o--|| "ad_org" : references
    "m_shippingtransaction" }o--|| "c_order" : references
    "r_group" }o--|| "m_changenotice" : references
    "c_poskey" }o--|| "c_poskeylayout" : references
    "gl_journalline" }o--|| "c_campaign" : references
    "ad_desktop" }o--|| "ad_color" : references
    "gl_journalbatch" }o--|| "gl_journalbatch" : references
    "gl_distribution" }o--|| "c_campaign" : references
    "m_inoutline" }o--|| "c_projectphase" : references
    "hr_attribute" }o--|| "hr_payroll" : references
    "a_asset_group_acct" }o--|| "a_depreciation_convention" : references
    "t_inventoryvalue" }o--|| "c_currency" : references
    "pa_measure" }o--|| "pa_hierarchy" : references
    "i_gljournal" }o--|| "c_conversiontype" : references
    "m_attributesetexclude" }o--|| "m_attributeset" : references
    "hr_employee" }o--|| "hr_department" : references
    "ad_userdef_proc_parameter" }o--|| "ad_reference" : references
    "c_revenuerecog_service" }o--|| "ad_client" : references
    "m_rma" }o--|| "m_rmatype" : references
    "m_promotiongroupline" }o--|| "m_product" : references
    "c_region" }o--|| "ad_client" : references
    "c_rfq" }o--|| "c_order" : references
    "a_depreciation_entry" }o--|| "c_doctype" : references
    "ad_orginfo" }o--|| "ad_org" : references
    "pa_report" }o--|| "ad_printformat" : references
    "ad_tab_customization" }o--|| "ad_tab" : references
    "c_acctprocessor" }o--|| "ad_table" : references
    "m_commodityshipment" }o--|| "c_country" : references
    "pp_cost_collector" }o--|| "s_resource" : references
    "c_countrygroupcountry" }o--|| "ad_client" : references
    "ad_statuslineusedin" }o--|| "ad_user" : references
    "ws_webservicetype" }o--|| "ws_webservicemethod" : references
    "ad_process_para" }o--|| "ad_reference" : references
    "m_inventory" }o--|| "c_activity" : references
    "pp_order_node" }o--|| "ad_workflow" : references
    "m_inventoryline" }o--|| "m_locator" : references
    "exp_formatline" }o--|| "ad_column" : references
    "ad_wf_node" }o--|| "ad_infowindow" : references
    "i_productplanning" }o--|| "c_bpartner" : references
    "ad_modelgeneratortemplate" }o--|| "ad_org" : references
    "pa_documentstatus_trl" }o--|| "pa_documentstatus" : references
    "ad_orginfo" }o--|| "c_location" : references
    "ad_workflow" }o--|| "ad_entitytype" : references
    "m_shippingtransaction" }o--|| "m_shipper" : references
    "ad_replication_log" }o--|| "ad_replicationtable" : references
    "c_allocationline" }o--|| "c_charge" : references
    "hr_payroll" }o--|| "ad_printformat" : references
    "m_rma" }o--|| "c_bpartner" : references
    "m_production" }o--|| "c_elementvalue" : references
    "pp_order" }o--|| "ad_org" : references
    "pa_reportcolumn" }o--|| "c_project" : references
    "m_production" }o--|| "c_bpartner" : references
    "m_attributeinstance" }o--|| "m_attributesetinstance" : references
    "k_index" }o--|| "c_doctype" : references
    "m_product_acct" }o--|| "c_validcombination" : references
    "a_depreciation_exp" }o--|| "a_depreciation_entry" : references
    "fact_acct_summary" }o--|| "c_activity" : references
    "ad_userdef_field" }o--|| "ad_fieldgroup" : references
    "hr_list" }o--|| "hr_employee" : references
    "ad_registration" }o--|| "ad_system" : references
    "ad_package_exp_common" }o--|| "ad_process" : references
    "a_registrationproduct" }o--|| "m_product" : references
    "i_bankstatement" }o--|| "c_bankstatement" : references
    "m_movementline" }o--|| "m_locator" : references
    "pa_measurecalc" }o--|| "ad_table" : references
    "ad_clientinfo" }o--|| "ad_client" : references
    "ad_verifymigration" }o--|| "ad_table" : references
    "i_order" }o--|| "c_activity" : references
    "i_bpartner" }o--|| "c_greeting" : references
    "ad_scheduler_para" }o--|| "ad_scheduler" : references
    "gl_category_trl" }o--|| "gl_category" : references
    "ad_workbenchwindow" }o--|| "ad_process" : references
    "pp_cost_collector" }o--|| "pp_order_bomline" : references
    "m_warehouse" }o--|| "m_warehouse" : references
    "pa_goalrestriction" }o--|| "c_bpartner" : references
    "gl_journalgeneratorsource" }o--|| "gl_category" : references
    "dd_order" }o--|| "ad_user" : references
    "c_taxprovidercfg" }o--|| "ad_user" : references
    "i_order" }o--|| "c_uom" : references
    "w_click" }o--|| "w_clickcount" : references
    "pp_product_bomline" }o--|| "m_attributesetinstance" : references
    "b_buyer" }o--|| "ad_user" : references
    "ad_label" }o--|| "ad_labelcategory" : references
    "m_inventoryline" }o--|| "m_inventory" : references
    "AD_UserDef_Info_Related" }o--|| "AD_UserDef_Info" : references
    "ad_toolbarbuttonrestrict" }o--|| "ad_role" : references
    "pa_reportsource" }o--|| "m_product" : references
    "ad_ref_list_trl" }o--|| "ad_language" : references
    "m_costqueue" }o--|| "c_acctschema" : references
    "i_invoice" }o--|| "m_pricelist" : references
    "hr_payrollconcept" }o--|| "hr_payroll" : references
    "c_order" }o--|| "c_pos" : references
    "ad_attachment" }o--|| "ad_table" : references
    "b_topictype" }o--|| "m_pricelist" : references
    "ad_infocolumn" }o--|| "ad_infowindow" : references
    "ad_menu" }o--|| "ad_process" : references
    "ad_package_imp_detail" }o--|| "ad_package_imp" : references
    "c_payment" }o--|| "c_currency" : references
    "i_pricelist" }o--|| "m_product" : references
    "r_status" }o--|| "r_statuscategory" : references
    "ad_password_history" }o--|| "ad_client" : references
    "pa_documentstatusaccess" }o--|| "ad_user" : references
    "ad_menu_trl" }o--|| "ad_menu" : references
    "ad_printformatitem" }o--|| "ad_printfont" : references
    "ad_user_roles" }o--|| "ad_client" : references
    "a_asset" }o--|| "m_product" : references
    "ad_reportview_column" }o--|| "ad_column" : references
    "ad_menu" }o--|| "ad_client" : references
    "m_distributionlistline" }o--|| "m_distributionlist" : references
    "c_charge_trl" }o--|| "ad_language" : references
    "m_costqueue" }o--|| "m_costelement" : references
    "c_order" }o--|| "c_activity" : references
    "i_bankstatement" }o--|| "c_bpartner" : references
    "ad_indexcolumn" }o--|| "ad_tableindex" : references
    "pa_ratioelement" }o--|| "pa_ratio" : references
    "hr_movement" }o--|| "c_bpartner" : references
    "i_movement" }o--|| "ad_user" : references
    "m_movement" }o--|| "c_elementvalue" : references
    "r_group" }o--|| "m_bom" : references
    "pa_reportcolumn" }o--|| "c_currency" : references
    "c_cashplanline" }o--|| "c_cashplan" : references
    "c_cashbook_acct" }o--|| "c_acctschema" : references
    "m_product" }o--|| "c_revenuerecognition" : references
    "m_productdownload" }o--|| "m_product" : references
    "u_posterminal" }o--|| "m_pricelist" : references
    "ad_wf_process" }o--|| "ad_user" : references
    "ad_userdef_info_related" }o--|| "ad_inforelated" : references
    "c_addressvalidationcfg" }o--|| "ad_user" : references
    "c_countrygroupcountry" }o--|| "c_countrygroup" : references
    "c_bankstatementline" }o--|| "c_bpartner" : references
    "a_registration" }o--|| "a_asset" : references
    "c_project_acct" }o--|| "c_acctschema" : references
    "c_uom_conversion" }o--|| "m_product" : references
    "m_requisition" }o--|| "m_pricelist" : references
    "ad_menu_trl" }o--|| "ad_language" : references
```

## Dependency Graph

### Calls

```mermaid
graph TD
    nb87e894ea4a952aab4fb10c4031c697b["generate_uuid"]
    n04373765e961552d9d450262992a8808["adempiere.uuid_generate_v4"]
    nb87e894ea4a952aab4fb10c4031c697b -->|Calls| n04373765e961552d9d450262992a8808
    n74f7b3482daa5466b0005d1c3b8c52dc["generate_uuid"]
    n74f7b3482daa5466b0005d1c3b8c52dc -->|Calls| n04373765e961552d9d450262992a8808
    ndcac90ad7c4854098707c8b9fb7b4ddf["adempiere.generate_uuid"]
    ndcac90ad7c4854098707c8b9fb7b4ddf -->|Calls| n04373765e961552d9d450262992a8808
    nb8cd711b26065c729b600193dc5de3a4["AD_Synchronize"]
    ndd37587c5334555cbc099c83a070ddf3["AD_Sequence_Next"]
    nb8cd711b26065c729b600193dc5de3a4 -->|Calls| ndd37587c5334555cbc099c83a070ddf3
```
[Calls Dependency Graph diagram (SVG)](../../architecture/application/dependency-graph-calls.svg)

### Changes

_28914 `Changes` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- modify_column C_PAYMENTTRANSACTION.IBAN → C_PaymentTransaction
- modify_column i_productplanning.created → I_ProductPlanning
- add_constraint C_BankTransfer.ToDocType_CBankTransfer → C_BankTransfer
- modify_column C_BANKSTATEMENTMATCHER.CLASSNAME → c_bankstatementmatcher
- modify_column AD_UserDef_Info_Column.SeqNo → AD_UserDef_Info_Column
- modify_column AD_USERDEF_PROC.NAME → AD_UserDef_Proc
- modify_column W_COUNTERCOUNT.W_COUNTERCOUNT_UU → w_countercount
- modify_column AD_AuthorizationScopeProv.ScopeURL → AD_AuthorizationScopeProv
- add_column K_CATEGORY.tmp_col_3_tmp → k_category
- modify_column C_BANK.NAME → c_bank
- add_constraint M_INOUTLINECONFIRM.MINOUTLINE_MINOUTCONFIRM → m_inoutlineconfirm
- add_column PA_DocumentStatus.AD_FieldGroup_ID → pa_documentstatus
- add_constraint AD_MENU_TRL.AD_MENUTRL → ad_menu_trl
- modify_column U_WEBMENU.MODULE → U_WebMenu
- drop_constraint AD_FIELD.AD_TAB_FIELD → ad_field

### Contains

_92415 `Contains` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- BOMQtyOnHandForReservation#23 → BOMQtyOnHandForReservation#24
- ImportInventory → getImportTableName
- MInvoice → copyFrom
- 2021-12-05T16:45 IDEMPIERE-5075 (oracle) → drop_constraint HR_PROCESS.CDOCTYPE_HRPROCESS
- migration/iD11/oracle/202405151228_IDEMPIERE-5728.sql → 2024-05-15T12:28 IDEMPIERE-5728 (oracle)
- 2020-08-04T01:00 IDEMPIERE-3862 (oracle) → modify_column AD_REPORTVIEW.WHERECLAUSE
- org.adempiere.base/src/org/compiere/model/X_C_Tax_Acct.java → X_C_Tax_Acct
- 2020-08-04T01:00 IDEMPIERE-3862 (oracle) → modify_column AD_PRINTPAPER.CODE
- 2020-08-04T01:00 IDEMPIERE-3862 (oracle) → modify_column DD_NETWORKDISTRIBUTION.REVISION
- WTabEditorForm → setVisible
- WEMailDialog → setUserTo
- 2022-06-28T20:00 IDEMPIERE-5295 (oracle) → drop_index T_TRIALBALANCE_KEY
- MWorkflowAccess → setInitialDefaults
- 2014-04-17T15:00 IDEMPIERE-709 (oracle) → modify_column m_shipperpackagingcfg.created
- 2020-08-04T01:00 IDEMPIERE-3862 (oracle) → add_column PA_RATIOELEMENT.tmp_col_1_tmp

### CoupledWith

_44377 `CoupledWith` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- org.adempiere.base/src/org/compiere/model/I_AD_Tree_Favorite.java → org.adempiere.base/src/org/compiere/model/MToolBarButtonRestrict.java
- unknown → unknown
- org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WImageEditor.java → org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WStringEditor.java
- unknown → unknown
- unknown → unknown
- unknown → unknown
- unknown → unknown
- org.adempiere.base/plugin.xml → unknown
- unknown → unknown
- org.idempiere.p2.targetplatform/org.idempiere.p2.targetplatform.target → unknown
- org.adempiere.base.process/src/org/compiere/process/DunningPrint.java → org.adempiere.base.process/src/org/compiere/process/ImportInvoice.java
- unknown → unknown
- unknown → unknown
- org.adempiere.report.jasper-feature/feature.xml → org.adempiere.report.jasper.library/build.properties
- unknown → unknown

### DependsOn

_30318 `DependsOn` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- pp_order_bom_header_vt → ad_orginfo
- InfoOrderPanel → MLookup
- c_order_linetax_vt → c_charge
- c_invoice_header_v → ad_orginfo
- HandleSetupConfigurationPdfExport → ProcessInfo
- address → KeyEvents
- rv_m_transaction → m_product_po
- ad_field_vt → ad_field
- GridTabRowRenderer → ZKUpdateUtil
- I_C_InvoiceBatchLine → KeyNamePair
- ChangePasswordPanel → Login
- InOutGenerateRMA → DocAction
- DPFavourites → MTreeFavoriteNode
- c_invoice_linetax_vt → m_attributesetinstance
- MReportTree → MRole

### Describes

_902 `Describes` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- c_orderline → c_orderline
- m_rma → m_rma
- c_acctschema_element → c_acctschema_element
- m_inout → m_inout
- m_locator → m_locator
- c_payschedule → c_payschedule
- c_bpartner → c_bpartner
- m_productionplan → m_productionplan
- c_salesregion → c_salesregion
- m_pricelist_version_trl → m_pricelist_version_trl
- c_orderpayschedule → c_orderpayschedule
- c_uom_conversion → c_uom_conversion
- imp_processorparameter → imp_processorparameter
- cm_chatentry → cm_chatentry
- gl_budgetcontrol → gl_budgetcontrol

### Disputes

_440 `Disputes` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- gl_distribution.columns.C_Employee_ID → gl_distribution
- ad_workbench.model_class → ad_workbench
- c_banktransfer.columns.To_DocType_ID → c_banktransfer
- pp_order.columns.C_CostCenter_ID → pp_order
- pp_order_bomline_trl.model_class → pp_order_bomline_trl
- ad_system.columns.Version.nullable → ad_system
- k_comment.model_class → k_comment
- pa_goal.columns.RelativeWeight.nullable → pa_goal
- k_topic.model_class → k_topic
- m_matchpo.columns.DateAcct.nullable → m_matchpo
- ad_userquery.columns.AD_Tab_ID.nullable → ad_userquery
- i_inoutlineconfirm.columns.DifferenceQty.nullable → i_inoutlineconfirm
- t_selection2.model_class → t_selection2
- ad_printlabelline_trl.model_class → ad_printlabelline_trl
- ad_desktopworkbench.model_class → ad_desktopworkbench

### Extends

_2518 `Extends` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- FinStatement → SvrProcess
- GraphElement → PrintElement
- TabDelimitedReportRenderer → DelimitedReportRenderer
- MAcctProcessor → X_C_AcctProcessor
- InfoWindowValidate → SvrProcess
- LandedCostDistribute → SvrProcess
- MRegistrationValue → X_A_RegistrationValue
- X_C_TaxPostal → PO
- PP_Dummy → PaymentProcessor
- CalloutTest → AbstractTestCase
- MDiscountSchemaLine → X_M_DiscountSchemaLine
- MyAfterProcessDelegate → ProcessEventDelegate
- X_M_DistributionRun → PO
- DecimalExpressionContext → ExpressionContext
- GetBOMFunctionsTest → AbstractTestCase

### ForeignKey

_3128 `ForeignKey` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- b_bid → b_buyer
- c_projectissue → s_timeexpenseline
- MFA_Registration → MFA_Method
- c_orderline → m_promotion
- ad_importtemplateaccess → ad_importtemplate
- w_basket → m_pricelist
- dd_orderline → c_elementvalue
- pp_order → c_activity
- c_bpartner_location → c_bpartner
- t_inventoryvalue → ad_pinstance
- c_cyclephase → c_cyclestep
- c_projectline → m_production
- ad_userdef_field → ad_field
- i_asset → a_depreciation_table_header
- pa_reportcolumn → c_location

### Implements

_2471 `Implements` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- X_AD_AllClients_V → I_AD_AllClients_V
- X_M_AttributeSetExclude → I_Persistent
- X_M_FreightCategory → I_M_FreightCategory
- PrintDataEvaluatee → Evaluatee
- MInfoColumn → IInfoColumn
- MInterestArea → ImmutablePOSupport
- X_C_ConversionType → I_Persistent
- X_C_1099Box → I_C_1099Box
- WEditor → IInputValidator
- X_M_AttributeSet → I_M_AttributeSet
- CreditManagerOrder → ICreditManager
- q → Printable
- X_AD_SchedulerLog → I_AD_SchedulerLog
- ChartRendererServiceImpl → IChartRendererService
- GridTabXLSXExporter → IGridTabExporter

### Models

_2043 `Models` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- X_B_Seller → B_Seller
- X_PP_Order_Node → PP_Order_Node
- X_AD_Reference → AD_Reference
- X_C_TaxDeclaration → C_TaxDeclaration
- MPasswordResetToken → AD_PasswordResetToken
- MAcctProcessorLog → C_AcctProcessorLog
- I_AD_LdapProcessorLog → AD_LdapProcessorLog
- I_A_Asset_Group → A_Asset_Group
- X_C_Activity → C_Activity
- X_C_DunningLevel → C_DunningLevel
- I_AD_ViewColumn → AD_ViewColumn
- X_A_Asset_Type → A_Asset_Type
- X_T_Transaction → T_Transaction
- I_M_LotCtlExclude → M_LotCtlExclude
- MCountry → C_Country

### OwnedBy

_16260 `OwnedBy` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- unknown → Carlos Ruiz
- unknown → Carlos Ruiz
- unknown → Carlos Ruiz
- unknown → Carlos Ruiz
- unknown → Redhuan D. Oon
- unknown → Nicolas Micoud
- unknown → hieplq
- unknown → Heng Sin Low
- unknown → Carlos Ruiz
- unknown → hengsin
- unknown → tsvikruha
- unknown → Heng Sin Low
- unknown → Carlos Ruiz
- unknown → Nicolas Micoud
- unknown → Carlos Ruiz

### ReadsFrom

_8760 `ReadsFrom` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- torecordid#0 → ad_column
- migration/iD12/postgresql/202310061103_IDEMPIERE-3989.sql#6:17 → ad_val_rule
- migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#1:3 → c_dunninglevel_trl
- migration-historic/352a-353a/postgresql/354_OrderDistributionDetail.sql#1:3 → c_bpartner
- save → C_BPartner
- migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#66:0 → fact_acct
- migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#13:0 → c_project
- migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#41:9 → c_paymentterm_trl
- createMissingValues → A_RegistrationProduct
- getFormAccess → ASP_Level
- getAttributeList → M_AttributeValue
- get1099bucket#0 → c_doctype
- Bomqtyonhand#17 → m_product
- getNotFullyMatchedToReceipt → C_InvoiceLine
- Bomqtyordered#4 → m_locator

### References

_3446 `References` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- EXP_Format → AD_Table
- AD_Process_Para → AD_FieldGroup
- HR_Job → HR_Department
- Concentration risk: IMiniTable → IMiniTable
- C_Project → C_Currency
- PP_Order_Workflow → AD_Table
- Concentration risk: MProductCategory → MProductCategory
- R_Request → R_Category
- AD_AttachmentNote → AD_User
- AD_Package_Imp_Backup → AD_Column
- Concentration risk: IntPOCopyCache → IntPOCopyCache
- M_Package → M_ShippingProcessor
- AD_Process_DrillRule → AD_Process_Para
- M_InOutLine → C_Charge
- HR_Attribute → C_BPartner

### SameAs

```mermaid
graph TD
    n7462d7e44e9255f997706d6231f45253["Peter Takács"]
    nf2fc000bdab3555981806076f8221fb9["PeterTakacs300"]
    n7462d7e44e9255f997706d6231f45253 -->|SameAs| nf2fc000bdab3555981806076f8221fb9
    n1300ad54e3b8513ba5900f3b1601096f["Heng Sin Low"]
    n27c5be034d8e5efdb02ed8f0e42c5dd6["hengsin"]
    n1300ad54e3b8513ba5900f3b1601096f -->|SameAs| n27c5be034d8e5efdb02ed8f0e42c5dd6
    n632b69d2d2585ec68dd3cd4941376b72["mark_o"]
    n7ad97f393b94586f9d22b0b511f06616["markus_bozem"]
    n632b69d2d2585ec68dd3cd4941376b72 -->|SameAs| n7ad97f393b94586f9d22b0b511f06616
    n3842b459e2225df38c3733744d8f21c2["Murilo Habermann Torquato"]
    nfb452efb4c015b5aaa80199af29925bc["muriloht"]
    n3842b459e2225df38c3733744d8f21c2 -->|SameAs| nfb452efb4c015b5aaa80199af29925bc
    nbb486a08b92457a0b70667e95909aac8["Anozi Mada"]
    n40fb0457d55c57e8884ffb50fb490bf6["anozimada"]
    nbb486a08b92457a0b70667e95909aac8 -->|SameAs| n40fb0457d55c57e8884ffb50fb490bf6
    nde158ae15ef05c96a0e3b9236731f64f["hieplq"]
    ncd90fb9c853b5d2f9b2c69e798196994["hieplq@hasuvimex.vn"]
    nde158ae15ef05c96a0e3b9236731f64f -->|SameAs| ncd90fb9c853b5d2f9b2c69e798196994
    n50c2aebc86f15e74b68f362736e5fe20["matheus-marcelinux"]
    nd373641b59e25d46a00f13489e791748["matheus.marcelino"]
    n50c2aebc86f15e74b68f362736e5fe20 -->|SameAs| nd373641b59e25d46a00f13489e791748
    nd8449a7b95205646adf4dd0136b75fba["gabrielke"]
    n250f84489356596786e606400a244169["Gabriel S Schneider"]
    nd8449a7b95205646adf4dd0136b75fba -->|SameAs| n250f84489356596786e606400a244169
    nd92e02d79db95353b8d025427dbff102["HideakiHagiwara"]
    ne94ec2441c7c5f9195d41ba414121f3b["Hideaki Hagiwara"]
    nd92e02d79db95353b8d025427dbff102 -->|SameAs| ne94ec2441c7c5f9195d41ba414121f3b
```
[SameAs Dependency Graph diagram (SVG)](../../architecture/application/dependency-graph-sameas.svg)

### TicketFor

_3501 `TicketFor` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- IDEMPIERE-6471 → 2025-04-14T14:28 IDEMPIERE-6471 (oracle)
- IDEMPIERE-6196 → 2024-10-07T14:12 IDEMPIERE-6196 (oracle)
- IDEMPIERE-385 → 2012-12-03T15:01 IDEMPIERE-385 (postgres)
- IDEMPIERE-955 → 2013-05-23T12:00 IDEMPIERE-955 (postgres)
- IDEMPIERE-1010 → 2013-06-02T11:50 IDEMPIERE-1010 (postgres)
- IDEMPIERE-454 → GridTable
- IDEMPIERE-165 → processIt
- IDEMPIERE-3639 → 2018-02-15T10:00 IDEMPIERE-3639 (oracle)
- IDEMPIERE-4084 → 2020-02-10T19:11 IDEMPIERE-4084 (oracle)
- IDEMPIERE-1084 → 2013-06-20T17:23 IDEMPIERE-1084 (postgres)
- IDEMPIERE-1160 → 2013-08-27T16:18 IDEMPIERE-1160 (oracle)
- IDEMPIERE-6890 → 2026-03-03T16:54 IDEMPIERE-6890 (oracle)
- IDEMPIERE-4127 → testAllocateInvoicePaymentPosting_9
- IDEMPIERE-4567 → 2020-11-26T09:36 IDEMPIERE-4567 (postgres)
- IDEMPIERE-722 → 2013-04-23T10:00 IDEMPIERE-722 (oracle)

### Touches

_25045 `Touches` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- IDEMPIERE-4130 → org.adempiere.base/src/org/compiere/model/GridTab.java
- IDEMPIERE-812 → org.adempiere.ui/src/org/compiere/apps/AbstractProcessCtl.java
- IDEMPIERE-2968 → unknown
- IDEMPIERE-4905 → org.adempiere.pipo.handlers/src/org/adempiere/pipo2/handler/ReportViewColumnElementHandler.java
- IDEMPIERE-375 → unknown
- IDEMPIERE-1153 → org.adempiere.pipo/src/org/adempiere/pipo2/AbstractElementHandler.java
- IDEMPIERE-4723 → org.adempiere.base/src/org/compiere/model/MProductPO.java
- IDEMPIERE-385 → org.adempiere.base/src/org/compiere/model/I_M_StorageOnHand.java
- IDEMPIERE-4199 → unknown
- IDEMPIERE-1900 → org.adempiere.server-feature/utils.unix/unix/DebianInstaller/DEBIAN/preinst
- IDEMPIERE-4072 → org.idempiere.hazelcast.service/META-INF/MANIFEST.MF
- IDEMPIERE-1334 → org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/desktop/DefaultDesktop.java
- IDEMPIERE-6248 → migration/iD11/oracle/202409231821_IDEMPIERE-6248_DelSysConfig.sql
- IDEMPIERE-5148 → org.adempiere.pipo.handlers/src/org/adempiere/pipo2/handler/GenericPOElementHandler.java
- IDEMPIERE-5288 → migration/i9/oracle/202205101725_IDEMPIERE-5288.sql

### WritesTo

_542 `WritesTo` relationships compiled — diagram omitted, too large to render usefully. First 15 shown below; every object's own detail page (linked) lists its full relationship set._

- doIt → AD_Role_OrgAccess
- insertDetailsDistributionDemand → T_DistributionRunDetail
- updatePrintFormatHeader → AD_PrintFormatItem
- doIt → T_InvoiceGL
- doIt → AD_PrintFormat
- nextID#10 → ad_sequence
- AD_Synchronize#26 → ad_element_trl
- beforeDelete → C_CashPlanLine
- checkTableSequences → AD_Sequence
- AD_Synchronize#57 → ad_process_para
- testPaySelect → C_Invoice
- configureAcctSchema → C_AcctSchema
- updateHeaderTax → C_Order
- afterSave → AD_InfoColumn
- deleteNode → AD_TreeNodeMM


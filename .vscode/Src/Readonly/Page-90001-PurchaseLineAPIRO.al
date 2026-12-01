// =============================================
// Purchase Order Lines API
// =============================================
page 90001 "API Purchase Order Lines RO"
{
    PageType = API;
    APIPublisher = 'microsoft';
    APIGroup = 'mes';
    APIVersion = 'v1.0';
    EntityName = 'purchaseOrderLineRO';
    EntitySetName = 'purchaseOrderLinesRO';
    SourceTable = "Purchase Line";

    DelayedInsert = true;
    ODataKeyFields = SystemId;
    Extensible = false;

    SourceTableView = where("Document Type" = const(Order));
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(systemId; Rec.SystemId) { }
                field(documentNo; Rec."Document No.") { }
                field(lineNo; Rec."Line No.") { }
                field(type; Rec.Type) { }
                field(no; Rec."No.") { }
                field(description; Rec.Description) { }
                field(locationCode; Rec."Location Code") { }
                field(unitOfMeasure; Rec."Unit of Measure") { }
                field(quantity; Rec.Quantity) { }
                field(directUnitCost; Rec."Direct Unit Cost") { }
                field(amount; Rec.Amount) { }
                field(expectedReceiptDate; Rec."Expected Receipt Date") { }
                field(postingDate; Rec."Posting Date") { }
                field(unitPrice; Rec."Unit Price (LCY)") { }
                field(amountIncludingVat; Rec."Amount Including VAT") { }
                field(unitPriceLcy; Rec."Unit Price (LCY)") { }
                field(allowInvoiceDisc; Rec."Allow Invoice Disc.") { }
                field(grossWeight; Rec."Gross Weight") { }
                field(netWeight; Rec."Net Weight") { }
                field(unitsPerParcel; Rec."Units per Parcel") { }
                field(unitVolume; Rec."Unit Volume") { }
                field(applToItemEntry; Rec."Appl.-to Item Entry") { }
                field(shortcutDimension1Code; Rec."Shortcut Dimension 1 Code") { }
                field(shortcutDimension2Code; Rec."Shortcut Dimension 2 Code") { }
                field(jobNo; Rec."Job No.") { }
                field(indirectCostPercent; Rec."Indirect Cost %") { }
                field(recalculateInvoiceDisc; Rec."Recalculate Invoice Disc.") { }
                field(outstandingAmount; Rec."Outstanding Amount") { }
                field(qtyRcdNotInvoiced; Rec."Qty. Rcd. Not Invoiced") { }
                field(amtRcdNotInvoiced; Rec."Amt. Rcd. Not Invoiced") { }
                field(quantityReceived; Rec."Quantity Received") { }
                field(quantityInvoiced; Rec."Quantity Invoiced") { }
                field(receiptNo; Rec."Receipt No.") { }
                field(receiptLineNo; Rec."Receipt Line No.") { }
                field(orderNo; Rec."Order No.") { }
                field(orderLineNo; Rec."Order Line No.") { }
                field(profitPercent; Rec."Profit %") { }
                field(payToVendorNo; Rec."Pay-to Vendor No.") { }
                field(vendorItemNo; Rec."Vendor Item No.") { }
                field(salesOrderNo; Rec."Sales Order No.") { }
                field(salesOrderLineNo; Rec."Sales Order Line No.") { }
                field(dropShipment; Rec."Drop Shipment") { }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group") { }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group") { }
                field(vatCalculationType; Rec."VAT Calculation Type") { }
                field(transactionType; Rec."Transaction Type") { }
                field(transportMethod; Rec."Transport Method") { }
                field(attachedToLineNo; Rec."Attached to Line No.") { }
                field(entryPoint; Rec."Entry Point") { }
                field("Area"; Rec."Area") { }
                field(transactionSpecification; Rec."Transaction Specification") { }
                field(taxAreaCode; Rec."Tax Area Code") { }
                field(taxLiable; Rec."Tax Liable") { }
                field(taxGroupCode; Rec."Tax Group Code") { }
                field(useTax; Rec."Use Tax") { }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group") { }
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group") { }
                field(currencyCode; Rec."Currency Code") { }
                field(outstandingAmountLcy; Rec."Outstanding Amount (LCY)") { }
                field(amtRcdNotInvoicedLcy; Rec."Amt. Rcd. Not Invoiced (LCY)") { }
                field(reservedQuantity; Rec."Reserved Quantity") { }
                field(blanketOrderNo; Rec."Blanket Order No.") { }
                field(blanketOrderLineNo; Rec."Blanket Order Line No.") { }
                field(vatBaseAmount; Rec."VAT Base Amount") { }
                field(unitCost; Rec."Unit Cost") { }
                field(systemCreatedEntry; Rec."System-Created Entry") { }
                field(lineAmount; Rec."Line Amount") { }
                field(vatDifference; Rec."VAT Difference") { }
                field(invDiscAmountToInvoice; Rec."Inv. Disc. Amount to Invoice") { }
                field(vatIdentifier; Rec."VAT Identifier") { }
                field(icPartnerRefType; Rec."IC Partner Ref. Type") { }
                field(icPartnerReference; Rec."IC Partner Reference") { }
                field(prepaymentPercent; Rec."Prepayment %") { }
                field(prepmtLineAmount; Rec."Prepmt. Line Amount") { }
                field(prepmtAmtInv; Rec."Prepmt. Amt. Inv.") { }
                field(prepmtAmtInclVat; Rec."Prepmt. Amt. Incl. VAT") { }
                field(prepaymentAmount; Rec."Prepayment Amount") { }
                field(prepmtVatBaseAmt; Rec."Prepmt. VAT Base Amt.") { }
                field(prepmtVatCalcType; Rec."Prepmt. VAT Calc. Type") { }
                field(prepmtAmtInvInclVat; Rec."Prepmt. Amount Inv. Incl. VAT") { }
                field(prepmtAmtInvLcy; Rec."Prepmt. Amount Inv. (LCY)") { }
                field(icPartnerCode; Rec."IC Partner Code") { }
                field(prepmtVatAmountInvLcy; Rec."Prepmt. VAT Amount Inv. (LCY)") { }
                field(prepmtVatDiffToDeduct; Rec."Prepmt VAT Diff. to Deduct") { }
                field(prepmtVatDiffDeducted; Rec."Prepmt VAT Diff. Deducted") { }
                field(icItemReferenceNo; Rec."IC Item Reference No.") { }
                field(outstandingAmtExVatLcy; Rec."Outstanding Amt. Ex. VAT (LCY)") { }
                field(aRcdNotInvExVatLcy; Rec."A. Rcd. Not Inv. Ex. VAT (LCY)") { }
                field(pmtDiscountAmount; Rec."Pmt. Discount Amount") { }
                field(prepmtPmtDiscountAmount; Rec."Prepmt. Pmt. Discount Amount") { }
                field(dimensionSetId; Rec."Dimension Set ID") { }
                field(jobTaskNo; Rec."Job Task No.") { }
                field(jobLineType; Rec."Job Line Type") { }
                field("JobUnitPrice"; Rec."Job Unit Price") { }
                field("JobTotalPrice"; Rec."Job Total Price") { }
                field("JobLineAmount"; Rec."Job Line Amount") { }
                field("JobLineDiscountAmount"; Rec."Job Line Discount Amount") { }
                field("JobLineDiscountPercent"; Rec."Job Line Discount %") { }
                field("JobUnitPriceLcy"; Rec."Job Unit Price (LCY)") { }
                field("JobTotalPriceLcy"; Rec."Job Total Price (LCY)") { }
                field("JobLineAmountLcy"; Rec."Job Line Amount (LCY)") { }
                field("JobLineDiscAmountLcy"; Rec."Job Line Disc. Amount (LCY)") { }
                field("JobCurrencyFactor"; Rec."Job Currency Factor") { }
                field("JobCurrencyCode"; Rec."Job Currency Code") { }
                field("JobPlanningLineNo"; Rec."Job Planning Line No.") { }
                field("JobRemainingQty"; Rec."Job Remaining Qty.") { }
                field("JobRemainingQtyBase"; Rec."Job Remaining Qty. (Base)") { }
                field("DeferralCode"; Rec."Deferral Code") { }
                field("ReturnsDeferralStartDate"; Rec."Returns Deferral Start Date") { }
                field("SelectedAllocAccountNo"; Rec."Selected Alloc. Account No.") { }
                field("AllocAccModifiedByUser"; Rec."Alloc. Acc. Modified by User") { }
                field("AllocationAccountNo"; Rec."Allocation Account No.") { }
                field("AllocPurchLineSystemId"; Rec."Alloc. Purch. Line SystemId") { }
                field("InvoicingFromLineNoSystemId"; Rec."Invoicing From Line SystemId") { }
                field("MatchedOrderLines"; Rec."Matched Order Lines") { }
                field("MatchedInvCrMemoLines"; Rec."Matched Inv./Cr. Memo Lines") { }
                field("VariantCode"; Rec."Variant Code") { }
                field("BinCode"; Rec."Bin Code") { }
                field("QtyPerUnitOfMeasure"; Rec."Qty. per Unit of Measure") { }
                field("QtyRoundingPrecision"; Rec."Qty. Rounding Precision") { }
                field("QtyRoundingPrecisionBase"; Rec."Qty. Rounding Precision (Base)") { }
                field("UnitOfMeasureCode"; Rec."Unit of Measure Code") { }
                field("QuantityBase"; Rec."Quantity (Base)") { }
                field("OutstandingQtyBase"; Rec."Outstanding Qty. (Base)") { }
                field("QtyToInvoiceBase"; Rec."Qty. to Invoice (Base)") { }
                field("QtyToReceiveBase"; Rec."Qty. to Receive (Base)") { }
                field("QtyRcdNotInvoicedBase"; Rec."Qty. Rcd. Not Invoiced (Base)") { }
                field("QtyReceivedBase"; Rec."Qty. Received (Base)") { }
                field("QtyInvoicedBase"; Rec."Qty. Invoiced (Base)") { }
                field("ReservedQtyBase"; Rec."Reserved Qty. (Base)") { }
                field("FAPostingDate"; Rec."FA Posting Date") { }
                field("FAPostingType"; Rec."FA Posting Type") { }
                field("DepreciationBookCode"; Rec."Depreciation Book Code") { }
                field("SalvageValue"; Rec."Salvage Value") { }
                field("DeprUntilFAPostingDate"; Rec."Depr. until FA Posting Date") { }
                field("DeprAcquisitionCost"; Rec."Depr. Acquisition Cost") { }
                field("MaintenanceCode"; Rec."Maintenance Code") { }
                field("InsuranceNo"; Rec."Insurance No.") { }
                field("BudgetedFANo"; Rec."Budgeted FA No.") { }
                field("DuplicateInDepreciationBook"; Rec."Duplicate in Depreciation Book") { }
                field("UseDuplicationList"; Rec."Use Duplication List") { }
                field("ResponsibilityCenter"; Rec."Responsibility Center") { }
                field("ItemCategoryCode"; Rec."Item Category Code") { }
                field("Nonstock"; Rec.Nonstock) { }
                field("PurchasingCode"; Rec."Purchasing Code") { }
                field("SpecialOrder"; Rec."Special Order") { }
                field("SpecialOrderSalesNo"; Rec."Special Order Sales No.") { }
                field("SpecialOrderSalesLineNo"; Rec."Special Order Sales Line No.") { }
                field("ItemReferenceNo"; Rec."Item Reference No.") { }
                field("ItemReferenceUnitOfMeasure"; Rec."Item Reference Unit of Measure") { }
                field("ItemReferenceType"; Rec."Item Reference Type") { }
                field("ItemReferenceTypeNo"; Rec."Item Reference Type No.") { }
                field("WhseOutstandingQtyBase"; Rec."Whse. Outstanding Qty. (Base)") { }
                field("CompletelyReceived"; Rec."Completely Received") { }
                field("RequestedReceiptDate"; Rec."Requested Receipt Date") { }
                field("PromisedReceiptDate"; Rec."Promised Receipt Date") { }
                field("LeadTimeCalculation"; Rec."Lead Time Calculation") { }
                field("InboundWhseHandlingTime"; Rec."Inbound Whse. Handling Time") { }
                field("PlannedReceiptDate"; Rec."Planned Receipt Date") { }
                field("OrderDate"; Rec."Order Date") { }
                field("AllowItemChargeAssignment"; Rec."Allow Item Charge Assignment") { }
                field("OverReceiptQuantity"; Rec."Over-Receipt Quantity") { }
                field("OverReceiptCode"; Rec."Over-Receipt Code") { }
                field("OverReceiptApprovalStatus"; Rec."Over-Receipt Approval Status") { }
                field("BuyFromVendorName"; Rec."Buy-from Vendor Name") { }
                field("NoOfFixedAssetCards"; Rec."No. of Fixed Asset Cards") { }
                field("OverheadRate"; Rec."Overhead Rate") { }
                field("MPSOrder"; Rec."MPS Order") { }
                field("PlanningFlexibility"; Rec."Planning Flexibility") { }
                field("SafetyLeadTime"; Rec."Safety Lead Time") { }
                field("WorkTaxNatureOfDeduction"; Rec."Work Tax Nature Of Deduction") { }
                field("StateCode"; Rec."State Code") { }
                field("TDSSectionCode"; Rec."TDS Section Code") { }
                field("NatureOfRemittance"; Rec."Nature of Remittance") { }
                field("ActApplicable"; Rec."Act Applicable") { }
                field("GSTGroupCode"; Rec."GST Group Code") { }
                field("GSTGroupType"; Rec."GST Group Type") { }
                field("Exempted"; Rec.Exempted) { }
                field("GSTJurisdictionType"; Rec."GST Jurisdiction Type") { }
                field("CustomDutyAmount"; Rec."Custom Duty Amount") { }
                field("GSTReverseCharge"; Rec."GST Reverse Charge") { }
                field("GSTAssessableValue"; Rec."GST Assessable Value") { }
                field("OrderAddressCode"; Rec."Order Address Code") { }
                field("BuyFromGSTRegistrationNo"; Rec."Buy-From GST Registration No") { }
                field("GSTRoundingLine"; Rec."GST Rounding Line") { }
                field("BillToLocationPOS"; Rec."Bill to-Location(POS)") { }
                field("NonGSTLine"; Rec."Non-GST Line") { }
                field("Supplementary"; Rec.Supplementary) { }
                field("SourceDocumentType"; Rec."Source Document Type") { }
                field("SourceDocumentNo"; Rec."Source Document No.") { }
                field("GSTCredit"; Rec."GST Credit") { }
                field("HSNSACCode"; Rec."HSN/SAC Code") { }
                field("Subcontracting"; Rec.Subcontracting) { }
                field("SubconOrderNo"; Rec."Subcon. Order No.") { }
                field("SubconOrderLineNo"; Rec."Subcon. Order Line No.") { }
                field("SubConSend"; Rec.SubConSend) { }
                field("DeliveryChallanPosted"; Rec."Delivery Challan Posted") { }
                field("QtyToRejectRework"; Rec."Qty. to Reject (Rework)") { }
                field("QtyRejectedRework"; Rec."Qty. Rejected (Rework)") { }
                field("SendForRework"; Rec.SendForRework) { }
                field("QtyToRejectCE"; Rec."Qty. to Reject (C.E.)") { }
                field("QtyToRejectVE"; Rec."Qty. to Reject (V.E.)") { }
                field("QtyRejectedCE"; Rec."Qty. Rejected (C.E.)") { }
                field("QtyRejectedVE"; Rec."Qty. Rejected (V.E.)") { }
                field("DeliverCompFor"; Rec."Deliver Comp. For") { }
                field("SubConReceive"; Rec.SubConReceive) { }
                field("ComponentItemNo"; Rec."Component Item No.") { }
                field("Status"; Rec.Status) { }
                field("VendorShipmentNo"; Rec."Vendor Shipment No.") { }
                field("ReleasedProductionOrder"; Rec."Released Production Order") { }
                field("AppliesToIDDelivery"; Rec."Applies-to ID (Delivery)") { }
                field("AppliesToIDReceipt"; Rec."Applies-to ID (Receipt)") { }
                field("DeliveryChallanDate"; Rec."Delivery Challan Date") { }
                field("SubconReceiving"; Rec."Subcon. Receiving") { }
                field("FOC"; Rec.FOC) { }
                field("GSTVendorType"; Rec."GST Vendor Type") { }
                field("IncludedInGateEntry"; Rec."Included In GateEntry") { }
                field("GateEntryNo"; Rec."Gate Entry No.") { }
                field("GateEntryLineNo"; Rec."Gate Entry Line No.") { }
                field("TempWarehouseReciptNo"; Rec."Temp Warehouse Recipt No.") { }
                field("AlternateItemNo"; Rec."Alternate Item No.") { }
                field("AlternateItemDescription"; Rec."Alternate Item Description") { }
                field("Bin"; Rec.Bin) { }
                field("PurchStatus"; Rec."Purch-Status") { }
                field("RackNo"; Rec."Rack No.") { }
                field("RequisitionType"; Rec."Requisition Type") { }
                field("RequisitionNo"; Rec."Requisition No.") { }
                field("RequisitionLineNo"; Rec."Requisition Line No") { }
                field("RequisitionConfirmed"; Rec."Requisition Confirmed") { }
                field("AmendedQuantity"; Rec."Amended Quantity") { }
                field("ShortCloseQuantity"; Rec."ShortClose Quantity") { }
                field("LastPurchasePrice"; Rec."Last Purchase Price") { }
                field("OriginalQty"; Rec."Original Qty.") { }
                field("VATJobNo"; Rec."VAT Job No.") { }
                field("VATJobTaskNo"; Rec."VAT Job Task No.") { }
                field("VATJobLineNo"; Rec."VAT Job Line No.") { }
                field("ProjectBudget"; Rec."Project Budget") { }
                field("PlannedDeliveryDate"; Rec."Planned Delivery Date") { }
                field("ShortClosedQuantity"; Rec."Short Closed Quantity") { }
                field("InStockMeters"; Rec."In Stock Meters") { }
                field("MPN"; Rec.MPN) { }
                field("DrawingNumber"; Rec."Drawing Number") { }
                field("Make"; Rec.Make) { }
                field("VehicleNo"; Rec."Vehicle No") { }
                field("LRRRNo"; Rec."LR / RR No.") { }
                field("ShortQty"; Rec."Short Qty") { }
                field("ExcessQty"; Rec."Excess Qty") { }
                field("ExcessShort"; Rec."Excess/Short") { }
                field("PostedShortQty"; Rec."Posted Short Qty") { }
                field("StoredShortQty"; Rec."Stored Short Qty.") { }
                field("TotalReceivedQty"; Rec."Total Received Qty.") { }
                field("DocumentDate"; Rec."Document Date") { }
                field("IsBudgetApprovalRequired"; Rec."Is Budget Approval Required") { }
                field("IsBudgetApproved"; Rec."Is Budget Approved") { }
                field("GLAccountNo"; Rec."GL Account No.") { }
                field("GSTAssessableValueINR"; Rec."GST assessable value (INR)") { }
                field("CustomDutyINR"; Rec."Custom Duty(INR)") { }
                field("ScopeOfWork"; Rec."Scope of Work") { }
                field("SalesInvoiceNo"; Rec."Sales Invoice No.") { }
                field("ItemType"; Rec."Item Type") { }
                field("QualityOrderCreated"; Rec."Quality Order Created") { }
                field("QualityOrderPosted"; Rec."Quality Order Posted") { }
                field("AcceptedQuantity"; Rec."Accepted Quantity") { }
                field("RejectedQuantity"; Rec."Rejected Quantity") { }
                field("ConsumedSampleQuantity"; Rec."Consumed Sample Quantity") { }
                field("PostedPurchaseInvoiceNo"; Rec."Posted Purchase Invoice No.") { }
                field("VendorInvoiceNoSubCon"; Rec."Vendor Invoice No. Sub Con") { }
                field("EwayBillNo"; Rec."Eway Bill No") { }
                field("EwayBillDate"; Rec."Eway Bill Date") { }
                field(SystemModifiedAt; Rec.SystemModifiedAt) { }
            }
        }
    }
}
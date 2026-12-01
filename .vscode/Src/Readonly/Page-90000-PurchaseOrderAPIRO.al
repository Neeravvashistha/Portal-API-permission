// =============================================
// Purchase Order Header API
// =============================================
page 90000 "API Purchase Order Header RO"
{
    PageType = API;
    APIPublisher = 'microsoft';
    APIGroup = 'mes';
    APIVersion = 'v1.0';
    EntityName = 'purchaseOrderHeaderRO';
    EntitySetName = 'purchaseOrderHeadersRO';
    SourceTable = "Purchase Header";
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
                field(documentNo; Rec."No.") { }
                field(documentType; Rec."Document Type") { }
                field(buyFromVendorNo; Rec."Buy-from Vendor No.") { }
                field(no; Rec."No.") { }
                field(payToVendorNo; Rec."Pay-to Vendor No.") { }
                field(payToName; Rec."Pay-to Name") { }
                field(payToName2; Rec."Pay-to Name 2") { }
                field(payToAddress; Rec."Pay-to Address") { }
                field(payToAddress2; Rec."Pay-to Address 2") { }
                field(payToCity; Rec."Pay-to City") { }
                field(payToContact; Rec."Pay-to Contact") { }
                field(yourReference; Rec."Your Reference") { }
                field(shipToCode; Rec."Ship-to Code") { }
                field(shipToName; Rec."Ship-to Name") { }
                field(shipToName2; Rec."Ship-to Name 2") { }
                field(shipToAddress; Rec."Ship-to Address") { }
                field(shipToAddress2; Rec."Ship-to Address 2") { }
                field(shipToCity; Rec."Ship-to City") { }
                field(shipToContact; Rec."Ship-to Contact") { }
                field(orderDate; Rec."Order Date") { }
                field(postingDate; Rec."Posting Date") { }
                field(expectedReceiptDate; Rec."Expected Receipt Date") { }
                field(postingDescription; Rec."Posting Description") { }
                field(paymentTermsCode; Rec."Payment Terms Code") { }
                field(dueDate; Rec."Due Date") { }
                field(paymentDiscount; Rec."Payment Discount %") { }
                field(paymentDiscountDate; Rec."Pmt. Discount Date") { }
                field(shipmentMethodCode; Rec."Shipment Method Code") { }
                field(locationCode; Rec."Location Code") { }
                field(shortcutDimension1Code; Rec."Shortcut Dimension 1 Code") { }
                field(shortcutDimension2Code; Rec."Shortcut Dimension 2 Code") { }
                field(vendorPostingGroup; Rec."Vendor Posting Group") { }
                field(currencyCode; Rec."Currency Code") { }
                field(currencyFactor; Rec."Currency Factor") { }
                field(pricesIncludingVAT; Rec."Prices Including VAT") { }
                field(invoiceDiscCode; Rec."Invoice Disc. Code") { }
                field(languageCode; Rec."Language Code") { }
                field(formatRegion; Rec."Format Region") { }
                field(purchaserCode; Rec."Purchaser Code") { }
                field(orderClass; Rec."Order Class") { }
                field(comment; Rec.Comment) { }
                field(noPrinted; Rec."No. Printed") { }
                field(onHold; Rec."On Hold") { }
                field(appliesToDocType; Rec."Applies-to Doc. Type") { }
                field(appliesToDocNo; Rec."Applies-to Doc. No.") { }
                field(balAccountNo; Rec."Bal. Account No.") { }
                field(recalculateInvoiceDisc; Rec."Recalculate Invoice Disc.") { }
                field(receive; Rec.Receive) { }
                field(invoice; Rec.Invoice) { }
                field(printPostedDocuments; Rec."Print Posted Documents") { }
                field(amount; Rec.Amount) { }
                field(amountIncludingVAT; Rec."Amount Including VAT") { }
                field(receivingNo; Rec."Receiving No.") { }
                field(postingNo; Rec."Posting No.") { }
                field(lastReceivingNo; Rec."Last Receiving No.") { }
                field(lastPostingNo; Rec."Last Posting No.") { }
                field(vendorOrderNo; Rec."Vendor Order No.") { }
                field(vendorShipmentNo; Rec."Vendor Shipment No.") { }
                field(vendorInvoiceNo; Rec."Vendor Invoice No.") { }
                field(vendorCrMemoNo; Rec."Vendor Cr. Memo No.") { }
                field(vatRegistrationNo; Rec."VAT Registration No.") { }
                field(sellToCustomerNo; Rec."Sell-to Customer No.") { }
                field(reasonCode; Rec."Reason Code") { }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group") { }
                field(transactionType; Rec."Transaction Type") { }
                field(transportMethod; Rec."Transport Method") { }
                field(vatCountryRegionCode; Rec."VAT Country/Region Code") { }
                field(buyFromVendorName; Rec."Buy-from Vendor Name") { }
                field(buyFromVendorName2; Rec."Buy-from Vendor Name 2") { }
                field(buyFromAddress; Rec."Buy-from Address") { }
                field(buyFromAddress2; Rec."Buy-from Address 2") { }
                field(buyFromCity; Rec."Buy-from City") { }
                field(buyFromContact; Rec."Buy-from Contact") { }
                field(payToPostCode; Rec."Pay-to Post Code") { }
                field(payToCounty; Rec."Pay-to County") { }
                field(payToCountryRegionCode; Rec."Pay-to Country/Region Code") { }
                field(buyFromPostCode; Rec."Buy-from Post Code") { }
                field(buyFromCounty; Rec."Buy-from County") { }
                field(buyFromCountryRegionCode; Rec."Buy-from Country/Region Code") { }
                field(shipToPostCode; Rec."Ship-to Post Code") { }
                field(shipToCounty; Rec."Ship-to County") { }
                field(shipToCountryRegionCode; Rec."Ship-to Country/Region Code") { }
                field(balAccountType; Rec."Bal. Account Type") { }
                field(orderAddressCode; Rec."Order Address Code") { }
                field(entryPoint; Rec."Entry Point") { }
                field(correction; Rec.Correction) { }
                field(documentDate; Rec."Document Date") { }
                field(transactionSpecification; Rec."Transaction Specification") { }
                field(paymentMethodCode; Rec."Payment Method Code") { }
                field(noSeries; Rec."No. Series") { }
                field(postingNoSeries; Rec."Posting No. Series") { }
                field(receivingNoSeries; Rec."Receiving No. Series") { }
                field(taxAreaCode; Rec."Tax Area Code") { }
                field(taxLiable; Rec."Tax Liable") { }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group") { }
                field(appliesToId; Rec."Applies-to ID") { }
                field(vatBaseDiscountPercent; Rec."VAT Base Discount %") { }
                field(status; Rec.Status) { }
                field(invoiceDiscountCalculation; Rec."Invoice Discount Calculation") { }
                field(invoiceDiscountValue; Rec."Invoice Discount Value") { }
                field(sendICDocument; Rec."Send IC Document") { }
                field(icStatus; Rec."IC Status") { }
                field(buyFromICPartnerCode; Rec."Buy-from IC Partner Code") { }
                field(payToICPartnerCode; Rec."Pay-to IC Partner Code") { }
                field(icReferenceDocumentNo; Rec."IC Reference Document No.") { }
                field(icDirection; Rec."IC Direction") { }
                field(prepaymentNo; Rec."Prepayment No.") { }
                field(lastPrepaymentNo; Rec."Last Prepayment No.") { }
                field(prepmtCrMemoNo; Rec."Prepmt. Cr. Memo No.") { }
                field(lastPrepmtCrMemoNo; Rec."Last Prepmt. Cr. Memo No.") { }
                field(prepaymentPercentage; Rec."Prepayment %") { }
                field(prepaymentNoSeries; Rec."Prepayment No. Series") { }
                field(compressPrepayment; Rec."Compress Prepayment") { }
                field(prepaymentDueDate; Rec."Prepayment Due Date") { }
                field(prepmtCrMemoNoSeries; Rec."Prepmt. Cr. Memo No. Series") { }
                field(prepmtPostingDescription; Rec."Prepmt. Posting Description") { }
                field(prepmtPmtDiscountDate; Rec."Prepmt. Pmt. Discount Date") { }
                field(prepmtPaymentTermsCode; Rec."Prepmt. Payment Terms Code") { }
                field(prepmtPaymentDiscountPercentage; Rec."Prepmt. Payment Discount %") { }
                field(quoteNo; Rec."Quote No.") { }
                field(jobQueueStatus; Rec."Job Queue Status") { }
                field(jobQueueEntryId; Rec."Job Queue Entry ID") { }
                field(incomingDocumentEntryNo; Rec."Incoming Document Entry No.") { }
                field(creditorNo; Rec."Creditor No.") { }
                field(paymentReference; Rec."Payment Reference") { }
                field(invoiceReceivedDate; Rec."Invoice Received Date") { }
                field(journalTemplateName; Rec."Journal Templ. Name") { }
                field(vatReportingDate; Rec."VAT Reporting Date") { }
                field(selfBillingInvoice; Rec."Self-Billing Invoice") { }
                field(shipToPhoneNo; Rec."Ship-to Phone No.") { }
                field(aRcdNotInvExVatLcy; Rec."A. Rcd. Not Inv. Ex. VAT (LCY)") { }
                field(amtRcdNotInvLcy; Rec."Amt. Rcd. Not Invoiced (LCY)") { }
                field(dimensionSetId; Rec."Dimension Set ID") { }
                field(remitToCode; Rec."Remit-to Code") { }
                field(invoiceDiscountAmount; Rec."Invoice Discount Amount") { }
                field(noOfArchivedVersions; Rec."No. of Archived Versions") { }
                field(docNoOccurrence; Rec."Doc. No. Occurrence") { }
                field(campaignNo; Rec."Campaign No.") { }
                field(buyFromContactNo; Rec."Buy-from Contact No.") { }
                field(payToContactNo; Rec."Pay-to Contact No.") { }
                field(buyFromVendorTemplCode; Rec."Buy-from Vendor Templ. Code") { }
                field(payToVendorTemplCode; Rec."Pay-to Vendor Templ. Code") { }
                field(responsibilityCenter; Rec."Responsibility Center") { }
                field(partiallyInvoiced; Rec."Partially Invoiced") { }
                field(completelyReceived; Rec."Completely Received") { }
                field(postingFromWhseRef; Rec."Posting from Whse. Ref.") { }
                field(receivedNotInvoiced; Rec."Received Not Invoiced") { }
                field(requestedReceiptDate; Rec."Requested Receipt Date") { }
                field(promisedReceiptDate; Rec."Promised Receipt Date") { }
                field(leadTimeCalculation; Rec."Lead Time Calculation") { }
                field(inboundWhseHandlingTime; Rec."Inbound Whse. Handling Time") { }
                field(vendorAuthorizationNo; Rec."Vendor Authorization No.") { }
                field(returnShipmentNo; Rec."Return Shipment No.") { }
                field(returnShipmentNoSeries; Rec."Return Shipment No. Series") { }
                field(ship; Rec.Ship) { }
                field(lastReturnShipmentNo; Rec."Last Return Shipment No.") { }
                field(receiptOnInvoice; Rec."Receipt on Invoice") { }
                field(priceCalculationMethod; Rec."Price Calculation Method") { }
                field(assignedUserId; Rec."Assigned User ID") { }
                field(pendingApprovals; Rec."Pending Approvals") { }
                field(docAmountInclVat; Rec."Doc. Amount Incl. VAT") { }
                field(docAmountVat; Rec."Doc. Amount VAT") { }
                field(state; Rec."State") { }
                field(includeGSTinTDSBase; Rec."Include GST in TDS Base") { }
                field(remainingTDSCertValue; Rec."Remaining TDS Cert. Value") { }
                field(natureOfSupply; Rec."Nature of Supply") { }
                field(gstVendorType; Rec."GST Vendor Type") { }
                field(associatedEnterprises; Rec."Associated Enterprises") { }
                field(invoiceType; Rec."Invoice Type") { }
                field(gstInvRoundingPrecision; Rec."GST Inv. Rounding Precision") { }
                field(gstInvRoundingType; Rec."GST Inv. Rounding Type") { }
                field(supplyFinishDate; Rec."Supply Finish Date") { }
                field(paymentDate; Rec."Payment Date") { }
                field(rateChangeApplicable; Rec."Rate Change Applicable") { }
                field(gstReasonType; Rec."GST Reason Type") { }
                field(gstInputServiceDistribution; Rec."GST Input Service Distribution") { }
                field(rcmExempt; Rec."RCM Exempt") { }
                field(gstOrderAddressState; Rec."GST Order Address State") { }
                field(vendorGSTRegNo; Rec."Vendor GST Reg. No.") { }
                field(locationStateCode; Rec."Location State Code") { }
                field(locationGSTRegNo; Rec."Location GST Reg. No.") { }
                field(orderAddressGSTRegNo; Rec."Order Address GST Reg. No.") { }
                field(billToLocationPOS; Rec."Bill to-Location(POS)") { }
                field(vehicleNo; Rec."Vehicle No.") { }
                field(shippingAgentCode; Rec."Shipping Agent Code") { }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code") { }
                field(distanceKm; Rec."Distance (Km)") { }
                field(vehicleType; Rec."Vehicle Type") { }
                field(referenceInvoiceNo; Rec."Reference Invoice No.") { }
                field(withoutBillOfEntry; Rec."Without Bill Of Entry") { }
                field(eWayBillNo; Rec."E-Way Bill No.") { }
                field(posAsVendorState; Rec."POS as Vendor State") { }
                field(posOutOfIndia; Rec."POS Out Of India") { }
                field(billOfEntryNo; Rec."Bill of Entry No.") { }
                field(billOfEntryDate; Rec."Bill of Entry Date") { }
                field(gstInvoice; Rec."GST Invoice") { }
                field(billOfEntryValue; Rec."Bill of Entry Value") { }
                field(trading; Rec.Trading) { }
                field(subcontracting; Rec.Subcontracting) { }
                field(subconOrderNo; Rec."Subcon. Order No.") { }
                field(subconOrderLineNo; Rec."Subcon. Order Line No.") { }
                field(subconMultipleReceipt; Rec."Subcon. Multiple Receipt") { }
                field(gateEntryNo; Rec."Gate Entry No.") { }
                field(requisitionNo; Rec."Requisition No.") { }
                field(amendedPO; Rec."Amended PO") { }
                field(shortClosedPO; Rec."Short Closed PO") { }
                field(refPONo; Rec."Ref. PO No.") { }
                field(totalShortClosedQuantity; Rec."Total Short Closed Quantity") { }
                field(totalOriginalQuantity; Rec."Total Original Quantity") { }
                field(salesOrderNo; Rec."Sales Order No.") { }
                field(productionOrderNo; Rec."Production Order No.") { }
                field(itemRequestNo; Rec."Item Request No.") { }
                field(projectNo; Rec."Project No.") { }
                field(departmentHOD; Rec."Department HOD") { }
                field(excessShort; Rec."Excess/Short") { }
                field(vendorType; Rec."Vendor Type") { }
                field(freight; Rec.Freight) { }
                field(packing; Rec.Packing) { }
                field(insurance; Rec.Insurance) { }
                field(partialDelivery; Rec."Partial Delivery") { }
                field(lcRequired; Rec."LC Required") { }
                field(lcNo; Rec."LC No.") { }
                field(lcIntimationSent; Rec."LC Intimation Sent") { }
                field(portCode; Rec."Port Code") { }
                field(description; Rec.Description) { }
                field(preparedBy; Rec."Prepared By") { }
                field(approvedBy; Rec."Approved By") { }
                field(vendorConfirmation; Rec."Vendor Confirmation") { }
                field(projectStandardBudget; Rec."Project Standard Budget") { }
                field(reopenRequestSent; Rec."Reopen Request Sent") { }
                field(alternateAddress; Rec."Alternate Address") { }
                field(productionOrder; Rec."Production Order") { }
                field(isBudgetApprovalRequired; Rec."Is Budget Approval Required") { }
                field(isBudgetApproved; Rec."Is Budget Approved") { }
                field(isBudgetApprovalSent; Rec."Is Budget Approval Sent") { }
                field(budgetExcessReason; Rec."Budget Excess Reason") { }
                field(budgetApproverRemarks; Rec."Budget Approver Remarks") { }
                field(advancePaymentPercentage; Rec."Advance Payment %") { }
                field(advancePaymentAmount; Rec."Advance Payment Amount") { }
                field(advancePaymentDate; Rec."Advance Payment Date") { }
                field(includeGSTinAdvance; Rec."Include GST/TDS in Advance") { }
                field(poRemarks; Rec."PO Remarks") { }
                field(orderStatus; Rec."Order Status") { }
                field(warrantyTerms; Rec."Warranty Terms") { }
                field(isTermAndConditions; Rec."Is Term & Conditions") { }
                field("Area"; Rec."Area") { }
                field(SystemModifiedAt; Rec.SystemModifiedAt) { }
            }
        }
    }
}
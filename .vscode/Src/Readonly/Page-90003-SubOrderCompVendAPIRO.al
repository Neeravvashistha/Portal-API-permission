page 90003 "Sub Order Comp. Vend API RO"
{
    PageType = API;
    Caption = 'Sub Order Comp. Vend API RO';
    APIPublisher = 'publisherName';
    APIGroup = 'groupName';
    // APIVersion = 'VersionList';
    EntityName = 'subOrderCompVendRO';
    EntitySetName = 'subOrderCompVendsRO';
    SourceTable = "Sub Order Comp. List Vend";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                // ============================================
                // Primary Key Fields
                // ============================================
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(documentLineNo; Rec."Document Line No.")
                {
                    Caption = 'Document Line No.';
                }
                field(parentItemNo; Rec."Parent Item No.")
                {
                    Caption = 'Parent Item No.';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }

                // ============================================
                // Item & Quantity Fields
                // ============================================
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                }
                field(expectedQuantity; Rec."Expected Quantity")
                {
                    Caption = 'Expected Quantity';
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(scrapPercent; Rec."Scrap %")
                {
                    Caption = 'Scrap %';
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                }
                field(quantityPer; Rec."Quantity per")
                {
                    Caption = 'Quantity per';
                }

                // ============================================
                // Location Fields
                // ============================================
                field(companyLocation; Rec."Company Location")
                {
                    Caption = 'Company Location';
                }
                field(vendorLocation; Rec."Vendor Location")
                {
                    Caption = 'Vendor Location';
                }

                // ============================================
                // Production Order Fields
                // ============================================
                field(productionOrderNo; Rec."Production Order No.")
                {
                    Caption = 'Production Order No.';
                }
                field(productionOrderLineNo; Rec."Production Order Line No.")
                {
                    Caption = 'Production Order Line No.';
                }
                field(lineType; Rec."Line Type")
                {
                    Caption = 'Line Type';
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                }

                // ============================================
                // Quantity Tracking Fields
                // ============================================
                field(quantityAtVendorLocation; Rec."Quantity at Vendor Location")
                {
                    Caption = 'Quantity at Vendor Location';
                }
                field(totalScrapQuantity; Rec."Total Scrap Quantity")
                {
                    Caption = 'Total Scrap Quantity';
                }
                field(qtyReceived; Rec."Qty. Received")
                {
                    Caption = 'Qty. Received';
                }
                field(qtyReceivedBase; Rec."Qty. Received (Base)")
                {
                    Caption = 'Qty. Received (Base)';
                }
                field(qtyToReceive; Rec."Qty. to Receive")
                {
                    Caption = 'Qty. to Receive';
                }
                field(qtyToConsume; Rec."Qty. to Consume")
                {
                    Caption = 'Qty. to Consume';
                }
                field(qtyToReturnCE; Rec."Qty. to Return (C.E.)")
                {
                    Caption = 'Qty. to Return (C.E.)';
                }
                field(qtyToReturnVE; Rec."Qty. To Return (V.E.)")
                {
                    Caption = 'Qty. To Return (V.E.)';
                }
                field(qtyConsumed; Rec."Qty. Consumed")
                {
                    Caption = 'Qty. Consumed';
                }

                // ============================================
                // Posting & Financial Fields
                // ============================================
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(quantityDispatched; Rec."Quantity Dispatched")
                {
                    Caption = 'Quantity Dispatched';
                }
                field(chargeRecoverable; Rec."Charge Recoverable")
                {
                    Caption = 'Charge Recoverable';
                }
                field(debitNoteAmount; Rec."Debit Note Amount")
                {
                    Caption = 'Debit Note Amount';
                }
                field(appliesToEntry; Rec."Applies-to Entry")
                {
                    Caption = 'Applies-to Entry';
                }
                field(appliedDeliveryChallanNo; Rec."Applied Delivery Challan No.")
                {
                    Caption = 'Applied Delivery Challan No.';
                }
                field(ssi; Rec.SSI)
                {
                    Caption = 'SSI';
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                }

                // ============================================
                // System Fields
                // ============================================
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(systemCreatedAt; Rec.SystemCreatedAt)
                {
                    Caption = 'SystemCreatedAt';
                }
                field(systemCreatedBy; Rec.SystemCreatedBy)
                {
                    Caption = 'SystemCreatedBy';
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
                field(systemModifiedBy; Rec.SystemModifiedBy)
                {
                    Caption = 'SystemModifiedBy';
                }
                // field(systemCreatedByUserName; Rec.SystemCreatedByUserName)
                // {
                //     Caption = 'SystemCreatedByUserName';
                // }
                // field(systemCreatedByFullName; Rec.SystemCreatedByFullName)
                // {
                //     Caption = 'SystemCreatedByFullName';
                // }
                // field(systemModifiedByUserName; Rec.SystemModifiedByUserName)
                // {
                //     Caption = 'SystemModifiedByUserName';
                // }
                // field(systemModifiedByFullName; Rec.SystemModifiedByFullName)
                // {
                //     Caption = 'SystemModifiedByFullName';
                // }
                field(systemRowVersion; Rec.SystemRowVersion)
                {
                    Caption = 'SystemRowVersion';
                }

                // ============================================
                // Custom Fields (Added in 'PolarisMart' by 'Vastin')
                // ============================================
                field(mpn; Rec.MPN)
                {
                    Caption = 'MPN';
                }
                field(make; Rec.Make)
                {
                    Caption = 'Make';
                }
                field(drawing; Rec.Drawing)
                {
                    Caption = 'Drawing';
                }
                field(hsn; Rec.HSN)
                {
                    Caption = 'HSN';
                }
                field(gstRate; Rec."GST Rate")
                {
                    Caption = 'GST Rate';
                }
                field(sgstAmount; Rec."SGST Amount")
                {
                    Caption = 'SGST Amount';
                }
                field(cgstPercent; Rec."CGST%")
                {
                    Caption = 'CGST%';
                }
                field(cgstAmount; Rec."CGST Amount")
                {
                    Caption = 'CGST Amount';
                }
                field(igstPercent; Rec."IGST%")
                {
                    Caption = 'IGST%';
                }
                field(igstAmount; Rec."IGST Amount")
                {
                    Caption = 'IGST Amount';
                }
                field(hsnSacCode; Rec."HSN/SAC Code")
                {
                    Caption = 'HSN/SAC Code';
                }
                field(sgstPercent; Rec."SGST%")
                {
                    Caption = 'SGST%';
                }
                field(gstGroupCode; Rec."GST Group Code")
                {
                    Caption = 'GST Group Code';
                }
                field(totalGstAmount; Rec."Total GST Amount")
                {
                    Caption = 'Total GST Amount';
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                }
                field(lineAmount; Rec."Line Amount")
                {
                    Caption = 'Line Amount';
                }
            }
        }
    }
}
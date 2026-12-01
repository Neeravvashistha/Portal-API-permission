page 90004 "Sub Order Comp. List API RO"
{
    PageType = API;
    Caption = 'Sub Order Component List API RO';
    APIPublisher = 'publisherName';
    APIGroup = 'groupName';
    // APIVersion = 'VersionList';
    EntityName = 'subOrderCompListRO';
    EntitySetName = 'subOrderCompListsRO';
    SourceTable = "Sub Order Component List";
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
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field(prodOrderQty; Rec."Prod. Order Qty.")
                {
                    Caption = 'Prod. Order Qty.';
                }
                field(quantityToSend; Rec."Quantity To Send")
                {
                    Caption = 'Quantity To Send';
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                }
                field(quantityToSendBase; Rec."Quantity To Send (Base)")
                {
                    Caption = 'Quantity To Send (Base)';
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
                // Quantity at Vendor Fields
                // ============================================
                field(totalQtyAtVendorLocation; Rec."Total Qty at Vendor Location")
                {
                    Caption = 'Total Qty at Vendor Location';
                }
                field(totalScrapQuantity; Rec."Total Scrap Quantity")
                {
                    Caption = 'Total Scrap Quantity';
                }
                field(qtyAtVendorLocation; Rec."Qty. at Vendor Location")
                {
                    Caption = 'Qty. at Vendor Location';
                }
                field(qtyForRework; Rec."Qty. for Rework")
                {
                    Caption = 'Qty. for Rework';
                }

                // ============================================
                // Posting & Tracking Fields
                // ============================================
                field(postingDate; Rec."Posting date")
                {
                    Caption = 'Posting date';
                }
                field(appliesToEntrySending; Rec."Applies-to Entry (Sending)")
                {
                    Caption = 'Applies-to Entry (Sending)';
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                }
                field(jobWorkReturnPeriod; Rec."Job Work Return Period")
                {
                    Caption = 'Job Work Return Period';
                }
                field(identificationMark; Rec."Identification Mark")
                {
                    Caption = 'Identification Mark';
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                }
                field(dimensionSetID; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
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
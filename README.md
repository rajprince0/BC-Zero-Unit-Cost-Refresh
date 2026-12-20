# Zero Unit Cost Refresh

![Business Central](https://img.shields.io/badge/Dynamics_365-Business_Central-0078D4)
![AL](https://img.shields.io/badge/Language-AL-00897B)
![Version](https://img.shields.io/badge/BC-26.0+-blue)
![Runtime](https://img.shields.io/badge/Runtime-15.0-green)

Refresh a sales order item line when its unit cost in local currency is zero and Business Central can now provide a positive cost.

## Build and installation

[Application manifest](app.json) · [AL source](src) · [Report an issue](https://github.com/rajprince0/BC-Zero-Unit-Cost-Refresh/issues)

1. Open the folder containing `app.json` in VS Code with the AL Language extension. The manifest targets Business Central 26.0 and AL runtime 15.0.
2. Configure your local sandbox connection, run **AL: Download Symbols** and build with **Ctrl+Shift+B**. Keep tenant details, credentials and generated packages out of Git.
3. Check for conflicting object and field IDs before publishing to an isolated sandbox. Assign the required permissions and use sample data.

## When this helps

An order is entered before tracking information is available. The line starts with a zero cost. When a lot is assigned, or just before the order is posted, the extension can ask Business Central to calculate the cost again.

## Configuration

Open **Sales & Receivables Setup**. The two switches work independently.

| Option | Trigger |
| --- | --- |
| Refresh Zero Unit Cost on Lot Assignment | A qualifying outbound sales order reservation entry with a lot number is inserted or modified. |
| Refresh Zero Unit Cost Before Posting | Sales order posting begins outside posting preview. |

Enable one option at a time during initial testing so you can identify which event changed the line.

## How it works

1. **BCR Sales Unit Cost Mgt.** checks the source document, line and setup.
2. A nonzero **Unit Cost (LCY)** is preserved.
3. For an eligible zero-cost line, the code calls `Sales Line.GetUnitCost` on a working copy.
4. If the returned LCY cost is positive, the code copies **Unit Cost** and **Unit Cost (LCY)** back to the line.

## Sandbox checks

| Scenario | Expected result |
| --- | --- |
| Both switches disabled | No refresh from this extension |
| Zero LCY cost and a positive recalculation | Both cost fields refreshed |
| Existing nonzero LCY cost | Existing cost retained |
| Recalculation returns zero | No replacement cost applied |
| Posting preview | The before-posting refresh is skipped |

Repeat with split lots, a modified reservation and a foreign-currency order. Compare the costs before and after each step.

**Scope:** Lot assignment triggers recalculation. The extension does not calculate actual lot costs from value entries, adjust inventory valuation or repair historical posted invoices.

## Author and resources

**Rajesh Gan** · Microsoft Certified Trainer (MCT)  
[Business Central with Raj](https://businesscentralwithraj.com/) · [More AL projects](https://github.com/rajprince0?tab=repositories) · [Business Central documentation](https://learn.microsoft.com/dynamics365/business-central/)

This educational sample requires validation against your Business Central version, installed extensions and business rules. The checks above are suggested tests, not a record of completed testing.

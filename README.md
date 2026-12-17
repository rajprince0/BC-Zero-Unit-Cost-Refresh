# Zero Unit Cost Refresh

Enable each Sales & Receivables Setup option separately. Test reservation insert and modification, nonzero cost, split lots and posting preview. The code invokes Sales Line.GetUnitCost and accepts a positive result. It does not calculate actual lot cost from value entries.

## Sandbox review

Open this folder in VS Code. The manifest assumes BC 26 and runtime 15 because the source manifest was absent. Match versions and IDs to the sandbox, download symbols, build and verify event signatures, permissions and page controls. Test with synthetic data in a clean company. Source draft only, no AL compilation or runtime tests performed.

Use one sample at a time. Some projects intentionally include the same supporting objects. Avoid installing over any existing application. Check redistribution rights for all adapted material before publication. No license is assumed.

## Object inventory

The sample permission set covers custom objects only. Existing Business Central permissions still apply. Review access to posting, email and update reports before assignment. Rebate setup data is read-only in this permission set.

| Type | ID | Name |
|---|---:|---|
| codeunit | 60523 | BCR Sales Unit Cost Mgt. |
| pageextension | 60547 | BCR Sales Setup |
| tableextension | 60537 | BCR Sales Setup |
| permissionset | 60913 | BCR ZUCR 60913 |

# Delphi Unit Initialization and Finalization Order

The standard program entry passes `System.PackageInfoTable` to `SysInit.@InitExe`. The table contains 471 `PackageUnitEntry` records with two fields: `Init` and `FInit`. `units.json` defines the unit order. The generator locates `Initialization` and `Finalization` procedures by qualified names in the IDR MAP, checks addresses in the working index, and verifies the unit count in `PACKAGEINFO`. The program module `cossacks` has no `Initialization` handler of its own.

The mixed build generates 3,776 table bytes and 1,884 bytes of corresponding `HIGHLOW` records. Fields and ordering are driven by unit names. Remaining boundaries include startup procedure implementations whose Pascal source has not yet been accepted and the standard RTL entry point. Those address bindings own only the placement of the table and its linker records.

To verify, run the command from a configured environment. It checks the actual pointer passed into `SysInit` and rebuilds the affected blocks after inverting all selected template bytes.

    python decomp/experiments/delphi-unit-startup-table-20261126/verify.py

Changing the order in `units.json` requires recomputing address bindings and verifying dependencies across all affected units. After building a modified EXE, game startup and shutdown must be tested in an isolated profile. These stages remain pending separate verification.

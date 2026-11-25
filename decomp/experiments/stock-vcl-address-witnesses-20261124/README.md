# Stock Delphi 7 bitmap construction and message boxes

The stock Graphics and Forms units provide 464 unique installed bytes. The
constructor's relocated Boolean operand is witnessed by the corresponding
VMT setter and the already installed `ReadDIB` access. The message-box proof
identifies the monitor pointer cells from the paired MultiMon initializer.
The named Windows calls are checked through their relocated import entries.
The constructor and message box retain these state and API dependencies. The
retained data and API entry points receive zero source bytes.

Run `verify.py` from the repository root with the recovery interpreter. For an
intentional edit, use the source path in `proof.json`, follow the
[editable build instructions](../../recovered/README.md), and exercise bitmap
construction or message-box focus restoration through the owning application
path. Source-edit and runtime stages are pending.

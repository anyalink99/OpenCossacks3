# Delphi SysUtils Error Tables

Two installed bodies from [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas) create I/O exceptions and select the Delphi exception model for a Windows exception.

A fresh build produces Pascal and MAP; verification closes the full CFG and replays bytes with relocations. The SysUtils resource setter is verified by control flow, pair size, and 29 assignments. Resource strings and module match for every entry. The I/O table is verified across seven numeric codes, and the class table relies on the previously accepted RTTI check and the same native address. Accepted bodies use the existing resource-loading ABI.

The manifest includes the bodies in the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Native classes, data, and the CreateAVObject handler currently retain their existing owners. Behavior-change tests remain pending.

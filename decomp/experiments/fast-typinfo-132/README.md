# TypInfo floating property source

The two original TypInfo bodies that take PPropInfo add 694 indexed Pascal
bytes. A fresh Delphi carrier compiles Pascal case statements into 80
compiler-generated table bytes outside the fixed index. The guarded dense-case
checker proves every table cell, branch target, address field and complete
control-flow extent. Link replay verifies the full bytes.

The original PPropInfo declarations and detailed MAP source-line ranges
disambiguate the overloads. The installed layer uses the existing linker's
pinned compiled-address path, with the complete compiler, source, MAP and
body hashes. The accepted GetTypeData boundary retains its proven code and
receives zero new credit.

Run the fresh module proof and the aggregate build:

```powershell
python decomp/experiments/fast-typinfo-132/verify.py
python decomp/decomp.py mixed build --project recovered
```

GetFloatProp and SetFloatProp use borrowed native object and RTTI pointers.
The native layout distinguishes fields, static methods and VMT offsets. A
new edit must preserve the original call and storage contracts. Exercise the
affected RTTI access in an owned setup using the edited full image.
Source-edit and runtime demonstrations are pending for the new layer.

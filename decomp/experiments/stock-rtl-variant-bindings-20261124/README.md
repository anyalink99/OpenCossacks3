# Stock Delphi Variants call boundaries and RTL accessors

The two custom string conversions use the previously accepted numeric
`FindCustomVariantType` overload. The verifier matches its complete masked
body and selects its MAP entry independently from the callers. The two
`VarIsArray` overloads use the fully replayed recursive array-info helper.
Their signatures and the complete bodies distinguish both overloads. The
helpers remain in their accepted slots.

The six installed bodies account for 396 unique bytes, including 29 bytes
outside historical chunks. The `VarType` and thread-counter slots each replace
a stock DCU body at the same interval through the standard replacement rule.
The caller owns the Variant and output strings. The SysUtils method updates the
caller-supplied thread record without taking ownership of the pointer.

Run `verify.py` from the repository root. Change the owning Pascal unit and
follow the [editable build instructions](../../recovered/README.md) to produce
the executable. Exercise custom ANSI and wide conversion and array access
through the owning application code. Source-edit and runtime stages are pending.

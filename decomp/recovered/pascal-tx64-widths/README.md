# TX64 scalar widths and address setup

Four installed Pascal bodies own220 bytes: **192 instruction bytes** in the
historical index and **28 compiler-generated inline jump-table bytes** outside
it. The table is included once in the82-byte WidthBytes body, not installed or
credited a second time as standalone data. No original bytes are embedded in
the Pascal source; the compiler generates every instruction and table entry.

`ScalarWidth` returns tag0 for zero,1 for byte,2 for word and3 for dword. Signed
mode checks `[-128,127]` then `[-32768,32767]`. Unsigned mode checks a Cardinal
byte threshold, then an **Integer** word threshold exactly as the original:
values in the upper half of Cardinal consequently take the word branch. This
is preserved, not a corrected unsigned-width algorithm.

`WidthBytes` masks its input with7F and maps tags1..6 to1,2,4,8,10,16 bytes;
other tags return0. Its seven-cell dense switch includes the default slot.
Every cell has a HIGHLOW relocation and an owned instruction target; the
existing strict dense-case checker verifies the guard, all cells and complete
code/data coverage. `ClampScale` preserves codes0..3 and maps other signed
integers to0. These services are used by the native encoder/relocator.

`ClearAddress` resets the two register references, displacement and scale in a
packed nine-byte `TMemoryAddress`. The layout agrees with the address fields
inside the accepted25-byte operand at offset4. Seven fresh real-type queries
check register/scalar/address sizes and field offsets. It reuses accepted
register and scalar clear bindings, without duplicate credit. All records are
unmanaged values; source declarations do not transfer ownership of native
operand/symbol objects or command buffers.

The native consumers now reach these source bodies through explicit manifest
bindings. Selector, relocation pass, command/mnemonic ownership and two rejected
ModRM/SIB packers remain native. [Proof and ownership](../../experiments/tx64-widths-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-widths-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured Python interpreter. For an intentional width-policy edit,
use a separate experimental project, compile its full EXE and exercise numeric
boundaries plus emitted displacement/immediate bytes using owned fixtures and
processes. The baseline path rejects changed bytes. Source-edit, CPU execution
and game runtime remain **pending**; this stage proves exact static output.

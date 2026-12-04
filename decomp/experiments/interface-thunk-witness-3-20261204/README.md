# Interface blocks of whole classes from the real unit's compile (interface-thunk-witness-3-20261204)

Wave 13 THUNK2, third interface thunk batch. Versioned copy of
[interface-thunk-witness-2-20261204](../interface-thunk-witness-2-20261204) (rules Q-THUNK-1 and Q-THUNK-2, extensions
of owner decision V1). The V1 operand gate and the layout gates are unchanged. This batch declares layout-only
classes: a class yields rows only when the compile of its real unit reproduces its whole interface block, and then
the int3 before its first thunk is a row as well (rule 3 of interface-thunk-witness-2). New: the `stock` layout
witness (coordinator extension Q-THUNK2-1, `.local/wave13/THUNK2/QUESTIONS.md`).

## Stock layout witness

TCustomVariantType's block (13 thunk bytes, 6 heads, IMT of 3 slots, IntfTable) is reproduced by no installed layer:
the accepted stock Variants source is compiled as the renamed unit `C3StockVariants`
(pascal-variant-source-probe-20261121), and that compile gives an int3 run of 2 after the last thunk (native 0),
which moves the IMT and the IntfTable (the run depends on the unit's own code stream; the renamed unit's stream
differs). Compiled under its own name, the same stock source reproduces the native block:

* source: [witness/stock/Variants.pas](witness/stock/Variants.pas), a byte copy of
  `decomp/reference/delphi7/Source/Rtl/Sys/Variants.pas` (stock.json pins both; `-text` keeps the CRLF bytes);
* command: the Delphi 7 RTL makefile's (`dcc32 -q sys\variants -z $(RTLDEBUG) -u$(LIB) -r$(LIB) -n$(LIB)`, with
  `-$D-`) run by the pinned Delphi 7.1 DCC32 and library (the game's compiler), then
  [witness/VariantsLayoutWitness.dpr](witness/VariantsLayoutWitness.dpr) is linked against the fresh DCU (search
  path: the fresh DCU first; no `-B`, the unit is not recompiled);
* the class must have its only VMT in the `Variants` code segment of the detailed MAP.

Measured (lab, THUNK2): the Delphi 7.0 and 7.1 compilers both reproduce all 13 interface roles and the bytes before
the first thunk (`ff c3 90 cc`); a marker procedure called from the unit's initialization appears in the linked MAP,
so the link uses the fresh DCU and not the library's Variants.dcu.

## Layer layout witnesses (complete blocks, lead int3 only)

The rest of these blocks is already owned; only the int3 that DCC32 emits before the class's first thunk is new.

| Class (VMT) | layer (settings variant pinned in layers.json) | roles reproduced |
| --- | --- | ---: |
| TComponent (0x4233F4) | pascal-fast-rtl-123 (Classes.pas) | 24/24 |
| TWinHelpViewer (0x46E508) | pascal-vcl-142#f97902be3489 (WinHelpViewer.pas; 151 of 153 installed copies) | 48/48 |
| TServerEventDispatch (0x8E6B28) | pascal-vcl-142#f97902be3489 (OleServer.pas) | 24/24 |
| TOleServer (0x8E6BDC) | pascal-vcl-142#f97902be3489 (OleServer.pas) | 11/11 |

## Selection (guarded inventory v6 of main 3f63066a5, C:/Temp/integ10/inv-itw1): 73 B, 15 fields

| Class | rows | bytes |
| --- | --- | ---: |
| TCustomVariantType (0x418CBC) | QueryInterface dispatch body, 2 heads, 3 IMT slots, IntfTable (count, GUID, IMT, IOffset, getter) | 69 |
| TComponent, TWinHelpViewer, TServerEventDispatch, TOleServer | lead int3 | 4 |

TCustomVariantType's jmp operands and lead int3 belong to interface-thunk-witness-2 (V1 rows); discover.py never
selects a row of the earlier batches (their selection.json), whatever the inventory.

## Not selected (reasons)

* TWinHelpViewer's 5 jmp operands: its three interfaces share one IMT; any method resolution clause (V1) makes DCC32
  build one IMT per interface (measured: 2 clauses on CanShowTableOfContents/NotifyID give 149 roles against 65).
  The operands need the template stubs 0x46E75C/0x46E930 (and TInterfacedObject's QI/_AddRef/_Release stubs) to be
  revised into their real methods so that compiled-thunk-targets binds them by symbol.
* TTntSpeedButton: the dynamic dispatch body (`call System.@FindDynaInst`) differs by value in every compile; the
  operand to template stub 0x8E63BC needs V1, whose gate compares the body exactly.
* TPersistentObject: no compile of OSWPersistentClasses reproduces the int3 run (native 2).
* TFormDWSDebugger: no accepted compile links the class.

## Files and tests

witness.py (`compile_stock`, `layout_images`), discover.py (`--report`), verify.py (`--install`, `--inventory DIR`),
physical.py (chunk prefix `interface_thunk_witness_3_32/`), declarations.json, layers.json, stock.json,
selection.json, placements.json, recovery-targets.json, inputs-sha256.json. [tests.py](tests.py) (13): the 12 gate
tests of interface-thunk-witness-2 and the stock pins (a changed copy or reference is refused before compiling).

Installs after interface-thunk-witness-2-20261204 (shared chunk of TCustomVariantType). Full EXE, source-edit and
runtime stages are pending.

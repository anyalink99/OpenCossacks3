# ds/TDS compiler and TX64: maintained source map

17 November2026. The library's origin remains unknown; x64_/TX64 names here
refer to an **x86** backend. The research window00517000–00536300 is a working
window, not a proof of the library's complete boundaries.

The current increment installs55 unique bodies /4166 full bytes:3234 indexed
instruction bytes,904 outside-index instruction bytes and28 outside-index
compiler-generated jump-table bytes. The latter are part of an already counted
body, not a second data installation. Eight bodies are wholly outside the old
index;47 have indexed bytes. No standalone data, alias, stub, ASM or DCU credit.
The window ledger grows165/8207 to220/12373 full bytes,11293 indexed. These
counts do not establish compiler completeness or behavior readiness.

```mermaid
flowchart LR
  text[Source text] --> token[Source token state and consumption]
  token --> parser[Native scanner and parser]
  parser --> scope[Source block lifetime and selected declarations]
  scope --> types[Source descriptor lifetime and array completion]
  types --> commands[Source command buffer and name groups]
  commands --> select[Native opcode selector]
  select --> encode[Source prepared-state x86 emitter]
  encode --> stream[Source byte stream and growth]
  stream --> link[Source linker passes and fixup records]
  link --> resolve[Native symbol resolver and relocator]
  resolve --> buffer[Source executable-buffer installation]
  parser --> debug[Partial source locations and entry markers]
  debug --> hooks[Native debug emitters and callback bridges]
  classDef source fill:#e7f4e7,stroke:#327c42
  classDef native fill:#fff0d4,stroke:#9b6a18
  class token,scope,types,commands,encode,stream,link,buffer source
  class parser,select,resolve,hooks native
```

Green nodes describe the indicated source mechanisms only. Each still has
explicit metadata, runtime or native service dependencies. The diagram is a
static call/ownership map, not an executed compiler pipeline.

## APIs and ownership

| Mechanism | Installed source and useful contract | Remaining boundary |
| --- | --- | --- |
| Tokens | [Consumption](../decomp/recovered/pascal-ds-token-consumption/README.md) plus existing diagnostics token/source state; actual token32/tokenizer36 views | Full scanning, trivia232 and keyword/category tables remain incomplete |
| Scopes | [Block lifetime](../decomp/recovered/pascal-ds-block-scope/README.md), owned child list and ChildAt used by source frame allocation | Original class/list metadata and other declaration kinds |
| Declarations | [Array/variable creation](../decomp/recovered/pascal-ds-block-declarations/README.md) and [class factory](../decomp/recovered/pascal-ds-scope-factories/README.md); keep each method's distinct lookup/gate policy | Constant161 and program122 drafts refused; parser and complete namespace policy remain |
| Classes/programs | [Constructors](../decomp/recovered/pascal-ds-class-program-construction/README.md), class-kind byte96, program-parent108 and flag6=>clear7 | Virtual default initialization and owning metadata remain native; final class context argument is unused |
| Arrays | [Construction](../decomp/recovered/pascal-ds-array-construction/README.md) and [virtual text/completion](../decomp/recovered/pascal-ds-array-support/README.md) call accepted naming/base APIs | Original VMT/metadata/RTL, element virtual implementations and59 display-literal bytes retained |
| Commands | [Unmanaged57-byte command array](../decomp/recovered/pascal-tx64-command-buffer/README.md); grow/append/insert/copy and validated pseudo-command admission | Native construction/metadata and the overload/opcode selector |
| Mnemonics | [Reverse SameText group lookup](../decomp/recovered/pascal-tx64-mnemonics/README.md) and [managed group construction](../decomp/recovered/pascal-tx64-mnemonic-lifetime/README.md) | Overload resolver125, instruction definitions and tables |
| Encoding | [Operand normalization](../decomp/recovered/pascal-tx64-operands/README.md), [width/address support](../decomp/recovered/pascal-tx64-widths/README.md), [prepared-state emitter](../decomp/recovered/pascal-tx64-encoding/README.md) | Selector989 and small packers remain deferred; retained literal cells have zero data credit |
| Linking/storage | [Linker passes/fixup records](../decomp/recovered/pascal-tx64-linker/README.md), [stream growth](../decomp/recovered/pascal-ds-stream-growth/README.md), [executable-buffer ownership](../decomp/recovered/pascal-ds-code-buffer/README.md) | Resolver368, relocation430, program prolog705, native metadata/allocator and Win32 services |
| Source/debug | [Diagnostics](../decomp/recovered/pascal-script-diagnostics/README.md), [watcher constructor](../decomp/recovered/pascal-ds-watcher-construction/README.md), [entry markers](../decomp/recovered/pascal-tx64-command-markers/README.md) | Debug emitter405 and callback bridges179/175/175; complete inverse PC/source mapping and natural exception frames |

Class and program factories allocate through original class cells/VMTs, never
through carrier metadata. Borrowed scope/descriptor views do not authorize
allocation, copying, zeroing opaque tails or owning-record destruction. Managed
Name/Variant fields, table ownership and executable-buffer allocators retain
their proven boundaries. API bindings reuse already accepted code by VA; this
does not add its bytes again.

The main build replaces the55 original code intervals with fresh compiled
Pascal. It still needs original code/data/metadata elsewhere. Display strings,
set masks and VMTs that a linker retains are not source-data installations just
because readable definitions also appear in a carrier.

## Program initialization: next connected gap

[Default initialization research](../decomp/experiments/ds-program-default-init-20261117/README.md)
independently bounds272 native bytes but its268-byte Pascal draft was refused.
It creates the shared root/current block before base construction, removes
flags3/4/5/9, establishes a parent-derived header count and creates hidden
`result` storage for a nonnil return type. Class/string/array results use an
argument with flags4/5; scalars use virtual variable creation. This connects to
the accepted frame allocator's static-link and hidden-result accounting.

That is static understanding with **zero source credit**. The useful next
evidence is the original root-temporary and virtual-variable declaration,
followed by argument factory520F9C. Do not reopen it by permuting declarations
or broadening the checker. The same rule applies to the recorded equal-size
resolver, debug emitter and constant/program declaration failures.

## Reproduction and readiness

Each module guide links its proof, independent ownership and exact verification
command. Use the configured interpreter (`.local/recovery-venv/Scripts/python.exe`
in this checkout), current sync/shared claim and guarded run. Installed bodies
are in the sharded main manifest, not only in experiments. The aggregate path is
the authenticated canonical-cache full EXE checkpoint from CONTRIBUTING.md.

Original fixed image/index, compiler profile, historical sources/checkers and
frozen reports remain pinned. New batches have fresh Pascal/MAP/full CFG,
strict ABI, relocation, exact replay and ownership proofs. This increment adds
144 actual layout/type queries and124 targeted corruption refusals. Reused
historical evidence is distinguished from newly executed verification.

Source-edit, owned CPU fixtures, engine runtime and natural game execution for
these new modules are **pending**. The ordinary pipeline enforces exact baseline
bytes and will reject a behavior-changing source edit. Such an edit needs its
own isolated experiment, fresh ABI/edit contract, modified full EXE and owned
behavior fixture; no completed compiler edit-to-runtime path is claimed here.
No installed game, mods or profile were changed.

Measurement journal/baseline/report stay in ignored `.local/` as required by the
[measurement workflow](../decomp/experiments/recovery-measurement-20261117/README.md).
The final checkpoint report records ledger delta, elapsed wall time, failed
attempts and remaining dependencies. Unobserved intervals are instrumentation
gaps, not measured idle time; CPU/RAM/token/cost usage must not be invented.

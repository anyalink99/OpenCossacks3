# Menu and action shortcuts

Seven Pascal implementations supply 997 new source bytes. They cover key
decomposition, shortcut formatting and parsing, reading shortcut text from
a menu stream, propagating a still-linked shortcut to a menu item, and adding
a secondary shortcut to an action's shortcut list. Exact replay covers
843 indexed bytes and 154 bytes outside the historical index.

The [proof](proof.json) includes both finally tails and checks the 18
`MenuKeyCaps` managed string cells against the native and compiled import
initializers and resource texts. The two images use different resource IDs.
Both formatters point to the corresponding cells, and the installed body
continues to read the table initialized by the native `Menus` unit.
The layer reuses the accepted nested parser, key-name lookup, menu setter,
reader and action link. Startup tables, resource storage, locale and keyboard
services, VMT data and Windows menu handles remain native dependencies.

The [carrier](../../recovered/pascal-action-shortcuts/ShortCutProbe.dpr) exports
the otherwise pruned `ShortCutToKey` entry and compiles the existing
[Delphi units](../../recovered/pascal-fast-vcl-117). The export and carrier
startup receive zero source credit. The action owns its secondary shortcut
list. Menu linkage, event receivers and the stream reader are borrowed.
`ShortCutToText` writes to the caller's managed result slot.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-shortcuts-20261118/verify.py
```

Fresh runs retain Pascal, DLL, MAP, compiler log and exact replay under
`.local/action-shortcuts`. For an intentional edit, copy the carrier and
source to an isolated experiment, update the affected layer and proofs,
and build the full EXE following [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture should cover modifier combinations, invalid text,
localized captions, stream reads and a menu shortcut overridden by its
client. Source-edit, fixture and engine runtime verification are pending.

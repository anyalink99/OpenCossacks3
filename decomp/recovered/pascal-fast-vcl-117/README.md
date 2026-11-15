# Menus, image lists, actions and buttons source increment117

This layer installs95 complete pure Pascal bodies /4,947 unique indexed bytes and
14 canonical finally bytes from original Delphi7 Menus, ImgList, ActnList, Buttons
and ExtDlgs source. Upstream source bytes and copyright remain unchanged; hashes
and official ISO provenance are in upstream.json. Three pinned compiler resource
files carry no source credit. Exact selection is recorded in the experiment.

The selected action propagation, menu links, image-list notifications and button
methods retain original class fields, managed lifetime and native calling
conventions. Native VMT/RTTI, state globals, initialization, handles and unselected
methods remain native-owned. Existing frozen object, Graphics, SysLocale and
MultiMon contracts identify retained globals independently. No carrier object,
resource, startup table or global storage is installed. Do not allocate carrier
classes as native instances. Two coincidental matches to different IDR owners
were excluded instead of receiving alias credit.

Reproduce the baseline with:

```powershell
python decomp/experiments/fast-vcl-117/verify.py
python decomp/decomp.py mixed build --project recovered
```

Selected methods may be edited while preserving their native contracts; an edit
needs new evidence rather than changed frozen receipts. The parent owns aggregate
full-EXE validation. Runtime and source-edit behavior demonstrations remain pending
under the fast recovery request. Larger drawing routines, unclosed globals and
unsupported control flow are deferred; this is an incremental source layer, not a
claim that these VCL subsystems are complete.

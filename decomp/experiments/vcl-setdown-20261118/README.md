# TToolButton.SetDown and native storage references

The recovered Pascal project now installs the 94-byte setter at native VA
`0x0045A5E8` from the existing Delphi 7 ComCtrls.pas. The historical
VCL142 probe stopped at an unresolved indexed memory operand. The new evidence
identifies the complete two-element table and bounds the Boolean index on every
reachable path through that read. The same Pascal source passed on the first
fresh build. [Earlier refusal](../official-vcl-142/excluded.json) · [New proof](proof.json).

## Run the storage query

From the repository root with the recovery Python environment active, run

```powershell
python decomp/experiments/vcl-setdown-20261118/storage_xrefs.py 0x008F39F0 --width 4 --count 2
```

The arguments are a native virtual address, element width in bytes, and
element count. The result identifies the pinned image and native index,
reports little-endian unsigned values and file offsets, then lists every
HIGHLOW relocation with an encoded target inside that interval. Within
archived native chunks it shows the candidate instruction, register
index, scale, access width and effect. An empty owners list retains a
relocation outside the archived chunks. An owner without a decoded operand
retains an unresolved site. Register-indirect consumers, accesses starting
outside the interval, dynamically computed pointers and code outside the
index require separate evidence. The query assigns zero source credit.

## Evidence and editing

The query found one native relocation at `0x0045A62C`. The instruction at
`0x0045A629` loads four bytes at `0x008F39F0 + EAX*4`. The Delphi source
declares DownMessage as an array indexed by Boolean. The fresh MAP identifies
ComCtrls.DownMessage. Both DATA sections contain the declared pair exactly
once, in order, with values 1027 (TB_PRESSBUTTON) and 1026 (TB_CHECKBUTTON).
The instruction sequence in each image constrains EAX to 0 or 1.

| Call boundary | Native VA | Independent evidence |
| --- | --- | --- |
| Windows.MakeLong | 0x00408F18 | Delphi declaration and implementation, fresh MAP, unique complete 12-byte executable body in each image, native function extent |
| ComCtrls.TToolButton.GetIndex | 0x0045A8DC | Fresh MAP and frozen VCL121 body |
| Controls.TControl.Perform | 0x0048CCF0 | Fresh MAP and frozen VCL107 body |
| ComCtrls.TToolBar.UpdateButtonStates | 0x0045BBA4 | Fresh MAP and frozen VCL124 body |

The setter takes Self in EAX and Value in DL. A changed value updates FDown.
When FToolBar is assigned, the setter selects the toolbar message by Style,
sends it to the toolbar for this button's Index, and refreshes button states.
The setter borrows the toolbar and transfers no ownership. Its mixed-image
implementation reuses the original eight bytes of table storage. The four
call boundaries and the table earn zero additional credit here.

The guarded installation and independent verification compiled the carrier in
0.616 s and 0.642 s respectively. Both traversed the complete CFG and reproduced
all 94 bytes. These are compiler times. End-to-end throughput awaits an aggregate
checkpoint. The verifier checks the frozen evidence, installed layer and input
hashes on each subsequent run.

To exercise a compatible edit, copy the recovered project, change the setter
in `pascal-vcl-142/ComCtrls.pas` while preserving its ABI, instruction layout,
storage and call bindings, and build with
`python decomp/decomp.py mixed build --project PROJECT --allow-changes`.
In an owned GUI fixture toggle Down on ordinary and check-style toolbar buttons,
repeat an unchanged assignment and verify the toolbar state and message choice.
The full-image checkpoint, source-edit run and GUI behavior checks are pending.

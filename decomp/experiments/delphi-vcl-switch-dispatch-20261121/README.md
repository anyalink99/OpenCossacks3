# VCL guarded dispatch bodies

One editable Delphi 7 probe produces four bodies with 4,225 unique installed
bytes, including 3,109 outside the historical index. The bodies are
`TBevel.Paint`, `TToolBar.CNNotify`, `TCustomCombo.CNCommand`, and
`Controls.DoPosition`.

Each jump table has a checked guard, full legal target inventory, exact
relocations and an independently established byte extent. The two accepted
toolbar update methods independently identify the separator element of the
five-entry `ButtonStyles` table used by `CNNotify`. The table and the shared
runtime helpers retain their existing native ownership.

Run `verify.py` with the pinned recovery Python for fresh Pascal/MAP proof
and exact replay through the existing dispatch profile. The source-edit and
runtime stages remain pending.

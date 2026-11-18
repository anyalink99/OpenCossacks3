# VCL button and toolbar theme details

This layer installs the `TThemedButton` and `TThemedToolBar` overloads of
`TThemeServices.GetElementDetails` from editable `Themes.pas`.
The two bodies add 284 indexed bytes.

The proof binds both overloaded MAP entries through the discriminator
written into `TThemedElementDetails.Element`. It checks the selector register,
the twelve-byte result layout, and the complete local branch graphs before
replaying both bodies byte for byte. These conversions use no external
relocation targets. The edit overload is covered by the
[non-client border proof](../vcl-nonclient-border-20261118/README.md).

Run `python decomp/experiments/vcl-theme-detail-conversions-20261118/verify.py`
to recompile the carrier and verify the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests of themed button and toolbar
states remain pending.

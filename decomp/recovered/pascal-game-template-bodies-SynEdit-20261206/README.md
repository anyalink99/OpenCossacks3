# SynEdit 2.0.3 for the editor's line painter (source revision, no byte credit)

Byte copies of the SynEdit 2.0.3 units of [pascal-synedit79](../pascal-synedit79/README.md) (`upstream/`, SourceForge
SynEdit-2_0_3.zip, hashes in its upstream.json; V1) compiled by a template-style builder for one accepted body:
TCustomSynEdit.PaintTextLines (0x8AF904, 735 B; IDR `SynEdit.sub_008AF904`), so far installed from the SynEdit 2.0.6
sources (library-synedit-paint-text-20261121, pascal-synedit78). The body compiles identically from both versions, but
only 2.0.3 numbers the routine's local inline record TokenAccu (`Len, MaxLen, CharsBefore: Integer; s: string;
FG, BG: TColor; Style: TFontStyles`, size 28, one managed field at 12) `.9` as natively (0x8AE434): 2.0.3 still
declares TSynEditMark and TSynEditMarkList in SynEdit, as the native SynEdit does (their VMTs are SynEdit's), and
2.0.6 numbers the record `.7`. The other synedit79 layers (SynLocaleProbe.dpr) already install 2.0.3 bodies of the
same unit, among them PaintLines (0x8AF048), the routine nested in PaintTextLines.

`GameTemplateBodiesSynEdit.dpr` links TSynEdit (PaintTextLines is a protected static method reached through the
class). Boundaries (targets.json): TCustomSynEdit.RowToLine 0x8BCE5C, TCustomSynEdit.GetFont 0x8AC1C8, the nested
PaintLines 0x8AF048, colEditorBG 0x8AE448 and ComputeSelectionInfo 0x8AE4AC (the accepted rows' addresses), Math.Max
0x43A1F4 (overloaded, resolved by the body); VCL and RTL calls bind by their unique IDR names. Behavior and
source-edit tests: pending.

# Windows colour vectors (source revision of InitWinColors)

This layer installs one accepted body again, `C3WinColors.InitWinColors` (0x8919C4, 811 B), as a source revision
(tools/recovery_source_revision.py, no new credit) of the row installed by glscene-bitmap-44 from
[pascal-bitmap-cpu](../pascal-bitmap-cpu/README.md). Nothing else of that layer changes.

The change is the declaration of the 25 Windows colour vectors in `C3ColorSlots`: glscene-bitmap-44 modelled them as
uninitialised variables; GLScene declares them in GLTexture.pas as writable typed constants

    {$J+} clrScrollBar : TColorVector = (0,0,0,1); ... clrInfoBk : TColorVector = (0,0,0,1); {$J-}

which is what the game image holds (0x8F572C..0x8F58BB, 25 x 16 B of 0,0,0,1.0 in DATA, in declaration order) and what
`InitWinColors` overwrites at startup through the linker's indirection cells. The compiled body is byte-identical
under both declarations; the typed constants are the natural (GLScene) declaration and give the vectors a declaring
layer, so a data family can own them (initialized-globals-11-20261203).

`ConvertWinColor` (0x4F20C4) stays a retained native entry, as in glscene-bitmap-44. Behaviour and source-edit stages
are pending (not tested here).

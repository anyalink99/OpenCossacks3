unit OSWMeshUtils;

{ Source revision of GB004F50E8a (game-template-bodies-140-20261123): the finalization of the real unit
  OSWMeshUtils, the OSW fork of GLScene's MeshUtils (unit name from the PACKAGEINFO unit list and from the unit's
  anonymous TypeInfo `.2` at 0x4F4F94; IDR calls the unit _Unit110). The unit's linked code is the two
  ConvertStripToList variants (0x4F4FB8, 0x4F5024, accepted in their own layer) and this finalization 0x4F50E8.

  Delphi 7 numbers a unit's anonymous types in declaration order, starting in the interface; the implementation
  takes one number. GLScene's MeshUtils declares no class and no anonymous type in its interface (routines and the
  procedural type TSubdivideEdgeEvent, which takes none), so the implementation is `.1` and the unit's first global,
  `v0to255reciproquals: array of Single`, is `.2` (native 0x4F4F94, element Single, unit OSWMeshUtils).

  The finalization clears that global (`inc` of the unit counter 0x902ED8, `_DynArrayClear(0x902EDC, .2)`); nothing
  else in the image reads 0x902EDC. Delphi 7 emits the finalization of a global only when a compiled routine of the
  unit uses it, even if the smart linker then drops that routine (measured: an unreferenced global gets no
  finalization and no TypeInfo). GLScene's reader Get0to255reciproquals (implementation only, the lazily built table
  of 1/i) is that routine; it is not linked in the game, as in this layer's image. The interface routines of the
  unit are outside this description. }

interface

implementation

uses
  OSWGeometry;

var
  v0to255reciproquals: array of Single;

// Get0to255reciproquals
//
function Get0to255reciproquals: PSingleArray;
var
  i: Integer;
begin
  if Length(v0to255reciproquals) <> 256 then begin
    SetLength(v0to255reciproquals, 256);
    for i := 1 to 255 do
      v0to255reciproquals[i] := 1 / i;
  end;
  Result := @v0to255reciproquals[0];
end;

end.

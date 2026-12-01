unit OSWGui;
{ Source revision of GB0086D4D4 (game-template-bodies-140-20261123): the real unit OSWGui (the game's GLGui) and its
  class TOSWGuiHitMask (VMT 0x8670A4, size 0x14, parent TObject, InitTable: a dynamic array at 0x0C and a string
  at 0x10). The field layout joins the accepted views of Create (round 140) and sub_0086D598 (round 131). The
  field type at 0x0C is the source of the unit's anonymous dynamic-array TypeInfo `.2` (0x867018, array of
  Boolean) and `.3` (0x867038, its outer array). }

interface

type
  TOSWGuiHitMask = class(TObject)
    F4, F8: Integer;                  { 04, 08 }
    FC: array of array of Boolean;    { 0C }
    F10: AnsiString;                  { 10 }
    constructor Create;
  end;

implementation

constructor TOSWGuiHitMask.Create;
begin
  FC := nil;
end;

end.

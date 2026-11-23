unit GB006CBFF8;
interface
type
TV006CBFF8 = class;
TW006CBFF8_1 = class;
TV006CBFF8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..0] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: Byte;
  F15: Byte;
  procedure dep_004CC978(P0: TObject);
  procedure sub_006CBFF8(A: TW006CBFF8_1);
end;
TW006CBFF8_1 = class(TObject)
  procedure dep_0042A020;
  function dep_0042955C: Integer;
end;
implementation
procedure TV006CBFF8.dep_004CC978(P0: TObject);
begin end;
procedure TW006CBFF8_1.dep_0042A020;
begin end;
function TW006CBFF8_1.dep_0042955C: Integer;
begin Result := 0; end;
procedure TV006CBFF8.sub_006CBFF8(A: TW006CBFF8_1);
begin
  dep_004CC978(A);
  A.dep_0042A020;
  F10 := A.dep_0042955C;
  F12 := A.dep_0042955C;
  F14 := A.dep_0042955C;
  F15 := A.dep_0042955C;
end;
end.

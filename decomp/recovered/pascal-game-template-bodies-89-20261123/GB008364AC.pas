unit GB008364AC;
//SYM TX.sub_008364AC
interface
type
TL = class(TObject) function dep_00425DDC: Integer; end;
TX = class(TObject)
  F4: Integer;
  F8: TL;
  Pad0: array[0..$13-$C-1] of Byte;
  F13: Byte;
  procedure dep_00835D28(B: Byte);
  procedure dep_00835F28(B: Boolean);
  procedure sub_008364AC;
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.dep_00835D28(B: Byte); begin end;
procedure TX.dep_00835F28(B: Boolean); begin end;
procedure TX.sub_008364AC;
begin
  dep_00835D28(F13);
  if F8.dep_00425DDC = 1 then dep_00835F28(False);
end;
end.

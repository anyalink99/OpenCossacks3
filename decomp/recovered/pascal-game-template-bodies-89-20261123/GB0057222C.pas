unit GB0057222C;
//SYM TX.sub_0057222C
interface
type
TP = procedure(N: Integer; P: Pointer); cdecl;
TX = class(TObject)
  Pad0: array[0..$328-5] of Byte;
  F328: Boolean;
  Pad1: array[0..2] of Byte;
  F32C: Integer;
  procedure sub_0057222C;
end;
var dep_008FCDC4: PInteger;
procedure dep_00570C78;
implementation
procedure dep_00570C78; begin end;
procedure TX.sub_0057222C;
begin
  if F328 then begin
    TP(dep_008FCDC4^ + 0)(2, @F32C);
    dep_00570C78;
  end;
end;
end.

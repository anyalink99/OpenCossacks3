unit GB00572250;
interface
type
TF = procedure(N: Integer; P: Pointer); cdecl;
TX = class(TObject)
  Pad0: array[0..$32C-5] of Byte;
  F32C: Cardinal;
  F330: Integer;
  procedure sub_00572250;
end;
var
  dep_008FBCC4: ^Integer;
procedure dep_00570C78;
implementation
procedure dep_00570C78; begin end;
procedure TX.sub_00572250;
begin
  if F32C <> 0 then begin
    TF(dep_008FBCC4^ + 0)(2, @F32C);
    F32C := 0;
    F330 := 0;
    dep_00570C78;
  end;
end;
end.

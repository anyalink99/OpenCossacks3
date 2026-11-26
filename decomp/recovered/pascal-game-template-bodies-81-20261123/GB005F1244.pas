unit GB005F1244;
interface
type
TI = class(TObject)
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TI;
end;
TX = class(TObject)
  F4: Integer;
  F8: Int64;
  F10: Int64;
  F18: TL;
  procedure sub_005F1244;
end;
procedure dep_00891630(var T: Int64);
procedure dep_005F0BA0(O: TI; A, B: Int64);
implementation
procedure dep_005F0BA0(O: TI; A, B: Int64); begin end;
function TL.dep_00424D50(I: Integer): TI; begin Result := nil; end;
procedure dep_00891630(var T: Int64); begin end;
procedure TX.sub_005F1244;
var T: Int64; I: Integer; O: TI;
begin
  dep_00891630(T);
  F10 := T - F10;
  for I := 0 to F18.F8 - 1 do
    begin
    O := F18.dep_00424D50(I);
    dep_005F0BA0(O, F10, F8);
  end;
  dep_00891630(F10);
end;
end.

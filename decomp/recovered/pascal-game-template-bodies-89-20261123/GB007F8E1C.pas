unit GB007F8E1C;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure Clear; virtual;
  function dep_00424D50(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL;
  procedure sub_007F8E1C;
end;
implementation
procedure TL.v0; begin end;
procedure TL.v1; begin end;
procedure TL.Clear; begin end;
function TL.dep_00424D50(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_007F8E1C;
var I: Integer;
begin
  for I := 0 to F30.F8 - 1 do F30.dep_00424D50(I).F10 := 0;
  F30.Clear;
end;
end.

//@TS.sub_008031DC
unit GB008031DC;
interface
type
TI = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
end;
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v8; virtual;
  function dep_00424D50(I: Integer): TI;
end;
TS = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: TL;
  procedure sub_008031DC;
end;
implementation
procedure TL.v0; begin end;
procedure TL.v1; begin end;
procedure TL.v8; begin end;
function TL.dep_00424D50(I: Integer): TI; begin Result := nil; end;
procedure TS.sub_008031DC;
var I: Integer;
begin
  for I := 0 to F30.F8 - 1 do
    F30.dep_00424D50(I).F10 := 0;
  F30.v8;
end;
end.

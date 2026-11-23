unit GB00615918;
interface
type
TW00615918_0 = class;
TV00615918 = class;
TW00615918_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00615918 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  Pad1: array[0..3] of Byte;
  F18: Integer;
  function sub_00615918(A: TW00615918_0): Integer;
end;
implementation
function TW00615918_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00615918.sub_00615918(A: TW00615918_0): Integer;
begin
  if A.dep_0040BE30('Interval') then begin
Result := F10;
Exit;
end;
  if A.dep_0040BE30('PrimitiveIndex') then begin
Result := F18;
end else begin
Result := 0;
end;
end;
end.

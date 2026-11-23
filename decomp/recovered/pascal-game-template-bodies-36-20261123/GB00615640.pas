unit GB00615640;
interface
type
TW00615640_0 = class;
TV00615640 = class;
TW00615640_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00615640 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  procedure dep_00615150(P0: Integer);
  procedure sub_00615640(A: TW00615640_0; B: Integer);
end;
implementation
function TW00615640_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00615640.dep_00615150(P0: Integer);
begin end;
procedure TV00615640.sub_00615640(A: TW00615640_0; B: Integer);
begin
  if A.dep_0040BE30('Interval') then begin
F10 := B;
end else begin
if not A.dep_0040BE30('PrimitiveIndex') then Exit;
dep_00615150(B);
end;
end;
end.

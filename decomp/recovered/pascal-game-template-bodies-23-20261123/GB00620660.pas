unit GB00620660;
interface
type
TW00620660_0 = class;
TV00620660 = class;
TW00620660_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00620660 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Byte;
  Pad1: array[0..0] of Byte;
  F4A: Byte;
  procedure dep_00620640(P0: Byte);
  procedure sub_00620660(A: TW00620660_0; B: Byte);
end;
implementation
function TW00620660_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00620660.dep_00620640(P0: Byte);
begin end;
procedure TV00620660.sub_00620660(A: TW00620660_0; B: Byte);
begin
  if A.dep_0040BE30('Rotate') then begin
F48 := B;
end else begin
if A.dep_0040BE30('Enabled') then begin
dep_00620640(B);
end else begin
if not A.dep_0040BE30('FreeWhenDone') then Exit;
F4A := B;
end;
end;
end;
end.

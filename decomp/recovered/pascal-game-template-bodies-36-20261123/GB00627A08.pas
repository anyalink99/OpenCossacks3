unit GB00627A08;
interface
type
TW00627A08_0 = class;
TV00627A08 = class;
TW00627A08_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00627A08 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Byte;
  F69: Byte;
  function sub_00627A08(A: TW00627A08_0): Byte;
end;
implementation
function TW00627A08_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00627A08.sub_00627A08(A: TW00627A08_0): Byte;
begin
  if A.dep_0040BE30('Loop') then begin
Result := F68;
Exit;
end;
  if A.dep_0040BE30('DestroyOnEnd') then begin
Result := F69;
end else begin
Result := 0;
end;
end;
end.

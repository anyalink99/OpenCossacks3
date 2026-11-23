unit GB0078A3C8;
interface
type
TV0078A3C8 = class;
TW0078A3C8_1 = class;
TW0078A3C8_2 = class;
TV0078A3C8 = class(TObject)
  function dep_0078A374: Integer;
  function dep_0078A03C(P0: Integer): TW0078A3C8_2;
  function sub_0078A3C8(A: Integer): Integer;
end;
TW0078A3C8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW0078A3C8_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0078A3C8_1;
end;
implementation
function TV0078A3C8.dep_0078A374: Integer;
begin Result := 0; end;
function TV0078A3C8.dep_0078A03C(P0: Integer): TW0078A3C8_2;
begin Result := nil; end;
function TV0078A3C8.sub_0078A3C8(A: Integer): Integer;
begin
  if A >= 0 then begin
if A < dep_0078A374 then begin
Result := dep_0078A03C(A).F8.FC;
Exit;
end;
end;
  Result := 0;
end;
end.

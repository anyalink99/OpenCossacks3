unit GB006B3AC0;
interface
type
TW006B3AC0_0 = class;
TW006B3AC0_1 = class;
TW006B3AC0_2 = class;
TW006B3AC0_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006B3AC0_1;
end;
TW006B3AC0_1 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW006B3AC0_2;
  procedure dep_0071749C;
end;
TW006B3AC0_2 = class(TObject)
  procedure dep_0057D2F4;
end;
TV006B3AC0 = class(TObject) procedure sub_006B3AC0(A: Integer; B: Integer); end;
function dep_00705944: TW006B3AC0_0;
implementation
procedure TW006B3AC0_1.dep_0071749C;
begin end;
procedure TW006B3AC0_2.dep_0057D2F4;
begin end;
function dep_00705944: TW006B3AC0_0;
begin Result := nil; end;
procedure TV006B3AC0.sub_006B3AC0(A: Integer; B: Integer);
begin
  try
if dep_00705944.F4C <> nil then begin
dep_00705944.F4C.F54.dep_0057D2F4;
end;
except
dep_00705944.F4C.dep_0071749C;
end;
end;
end.

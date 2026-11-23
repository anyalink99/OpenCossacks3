unit GB006B3B70;
interface
type
TW006B3B70_0 = class;
TW006B3B70_1 = class;
TW006B3B70_2 = class;
TW006B3B70_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006B3B70_1;
end;
TW006B3B70_1 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW006B3B70_2;
  procedure dep_0071749C;
end;
TW006B3B70_2 = class(TObject)
  procedure dep_0050B6F8;
end;
TV006B3B70 = class(TObject) procedure sub_006B3B70(A: Integer; B: Integer); end;
function dep_00705944: TW006B3B70_0;
implementation
procedure TW006B3B70_1.dep_0071749C;
begin end;
procedure TW006B3B70_2.dep_0050B6F8;
begin end;
function dep_00705944: TW006B3B70_0;
begin Result := nil; end;
procedure TV006B3B70.sub_006B3B70(A: Integer; B: Integer);
begin
  try
if dep_00705944.F4C <> nil then begin
dep_00705944.F4C.F70.dep_0050B6F8;
end;
except
dep_00705944.F4C.dep_0071749C;
end;
end;
end.

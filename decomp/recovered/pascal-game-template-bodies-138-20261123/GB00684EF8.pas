unit GB00684EF8;
interface
type
TR = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Int64;
end;
T7C = class(TObject)
  function dep_005B35F4(A: Integer): TR;
end;
T6C = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: T7C;
  function dep_005B72C0: Boolean;
end;
T4C = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: T6C;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: T4C;
end;
function dep_00705944: TG;
function dep_0040FC6C(V: Int64): AnsiString;
function sub_00684EF8(A: Integer): AnsiString; pascal;
implementation
function T7C.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function T6C.dep_005B72C0: Boolean; begin Result := False; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_0040FC6C(V: Int64): AnsiString; begin Result := ''; end;
function sub_00684EF8(A: Integer): AnsiString; pascal;
var O: TR;
begin
  try
    if not dep_00705944.F4C.F6C.dep_005B72C0 then
      Exit;
    O := dep_00705944.F4C.F6C.F7C.dep_005B35F4(A);
    if O <> nil then
      Result := dep_0040FC6C(O.F28)
    else
      Result := '';
  except
  end;
end;
end.

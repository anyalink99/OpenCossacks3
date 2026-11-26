unit GB00686C18;
interface
type
TP = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Pointer;
end;
T7C = class(TObject)
  function dep_005B35B8(A: Integer): Integer;
  function dep_005B3634(I: Integer): TP;
end;
T6C = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: T7C;
  F80: Integer;
  function dep_005B72C0: Boolean;
end;
TJ = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: T6C;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TJ;
end;
function dep_00705944: TG;
function sub_00686C18: Pointer;
implementation
function T7C.dep_005B35B8(A: Integer): Integer; begin Result := 0; end;
function T7C.dep_005B3634(I: Integer): TP; begin Result := nil; end;
function T6C.dep_005B72C0: Boolean; begin Result := False; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_00686C18: Pointer;
var I: Integer; P: TP;
begin
  if dep_00705944.F4C.F6C.dep_005B72C0 then begin
    I := dep_00705944.F4C.F6C.F7C.dep_005B35B8(dep_00705944.F4C.F6C.F80);
    if I >= 0 then
      P := dep_00705944.F4C.F6C.F7C.dep_005B3634(I)
    else
      P := nil;
    if P <> nil then
      Result := P.F20
    else begin
      Result := nil;
      Exit;
    end;
  end else
    Result := nil;
end;
end.

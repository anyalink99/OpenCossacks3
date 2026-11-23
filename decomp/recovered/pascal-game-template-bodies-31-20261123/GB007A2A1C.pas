unit GB007A2A1C;
interface
type
TV007A2A1C = class;
TV007A2A1C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function dep_007A29FC: Integer;
  function sub_007A2A1C: Integer;
end;
function dep_005999B0(P0: Integer; P1: Integer): Integer;
implementation
function TV007A2A1C.dep_007A29FC: Integer;
begin Result := 0; end;
function dep_005999B0(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
function TV007A2A1C.sub_007A2A1C: Integer;
begin
  if dep_007A29FC <> 0 then begin
Result := dep_005999B0(dep_007A29FC, F18);
Exit;
end;
  Result := 0;
end;
end.

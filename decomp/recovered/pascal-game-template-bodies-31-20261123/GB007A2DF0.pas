unit GB007A2DF0;
interface
type
TV007A2DF0 = class;
TV007A2DF0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  function dep_007A26E4: Integer;
  function sub_007A2DF0: Integer;
end;
function dep_0078F90C(P0: Integer; P1: Integer): Integer;
implementation
function TV007A2DF0.dep_007A26E4: Integer;
begin Result := 0; end;
function dep_0078F90C(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
function TV007A2DF0.sub_007A2DF0: Integer;
begin
  if dep_007A26E4 <> 0 then begin
Result := dep_0078F90C(dep_007A26E4, F1C);
Exit;
end;
  Result := 0;
end;
end.

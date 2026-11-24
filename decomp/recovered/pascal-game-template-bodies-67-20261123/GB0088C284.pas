unit GB0088C284;
interface
type
TV0088C284 = class;
TW0088C284_1 = class;
TV0088C284 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0088C214(P0: Integer): TW0088C284_1;
  function sub_0088C284: Boolean;
end;
TW0088C284_1 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Single;
end;
implementation
function TV0088C284.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0088C284.dep_0088C214(P0: Integer): TW0088C284_1;
begin Result := nil; end;
function TV0088C284.sub_0088C284: Boolean;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_0088C214(I1).F28 <> 0.0 then begin
Result := True;
Exit;
end;
end;
  Result := False;
end;
end.

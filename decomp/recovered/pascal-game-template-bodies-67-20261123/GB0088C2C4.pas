unit GB0088C2C4;
interface
type
TV0088C2C4 = class;
TW0088C2C4_1 = class;
TV0088C2C4 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0088C214(P0: Integer): TW0088C2C4_1;
  function sub_0088C2C4: Boolean;
end;
TW0088C2C4_1 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Single;
end;
implementation
function TV0088C2C4.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0088C2C4.dep_0088C214(P0: Integer): TW0088C2C4_1;
begin Result := nil; end;
function TV0088C2C4.sub_0088C2C4: Boolean;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_0088C214(I1).F20 <> 1.0 then begin
Result := True;
Exit;
end;
end;
  Result := False;
end;
end.

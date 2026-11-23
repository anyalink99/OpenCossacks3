unit GB007A4598;
interface
type
TV007A4598 = class;
TV007A4598 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
  function dep_007A4B0C: Integer;
  function dep_007A45D4(P0: Integer): Integer;
  function sub_007A4598: Integer;
end;
implementation
function TV007A4598.dep_007A4B0C: Integer;
begin Result := 0; end;
function TV007A4598.dep_007A45D4(P0: Integer): Integer;
begin Result := 0; end;
function TV007A4598.sub_007A4598: Integer;
var L0: Integer;
begin
  L0 := F24;
  if L0 >= 0 then begin
if L0 < dep_007A4B0C then begin
Result := dep_007A45D4(F24);
Exit;
end;
end;
  Result := 0;
end;
end.

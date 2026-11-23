unit GB007CCF9C;
interface
type
TV007CCF9C = class;
TW007CCF9C_1 = class;
TW007CCF9C_2 = class;
TW007CCF9C_3 = class;
TV007CCF9C = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW007CCF9C_1;
  function dep_007C7CD4: Integer;
  function sub_007CCF9C: Integer;
end;
TW007CCF9C_1 = class(TObject)
  function dep_00568C70: TW007CCF9C_2;
end;
TW007CCF9C_2 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW007CCF9C_3;
end;
TW007CCF9C_3 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(P0: Integer): Integer;
end;
implementation
function TV007CCF9C.dep_007C7CD4: Integer;
begin Result := 0; end;
function TW007CCF9C_1.dep_00568C70: TW007CCF9C_2;
begin Result := nil; end;
function TW007CCF9C_3.dep_00425DDC: Integer;
begin Result := 0; end;
function TW007CCF9C_3.dep_004F0BE4(P0: Integer): Integer;
begin Result := 0; end;
function TV007CCF9C.sub_007CCF9C: Integer;
var L0: Integer;
begin
  if (FA4 <> nil) and (dep_007C7CD4 >= 0) then begin
L0 := dep_007C7CD4;
if L0 < FA4.dep_00568C70.F34.dep_00425DDC then begin
Result := FA4.dep_00568C70.F34.dep_004F0BE4(dep_007C7CD4);
Exit;
end;
end;
  Result := 0;
end;
end.

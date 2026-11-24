unit GB0078A03C;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV0078A03C = class;
TW0078A03C_1 = class;
TV0078A03C = class(TObject)
  F4: TW0078A03C_1;
  function dep_0078A374: Integer;
  function sub_0078A03C(A: Integer): Integer;
end;
TW0078A03C_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
function TV0078A03C.dep_0078A374: Integer;
begin Result := 0; end;
function TV0078A03C.sub_0078A03C(A: Integer): Integer;
begin
  if (A >= 0) and (A < dep_0078A374) then begin
Result := PA4(F4.F8)^[A];
Exit;
end;
  Result := 0;
end;
end.

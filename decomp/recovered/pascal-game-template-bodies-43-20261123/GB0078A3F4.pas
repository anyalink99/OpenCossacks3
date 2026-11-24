unit GB0078A3F4;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV0078A3F4 = class;
TW0078A3F4_1 = class;
TW0078A3F4_2 = class;
TV0078A3F4 = class(TObject)
  function dep_0078A374: Integer;
  function dep_0078A03C(P0: Integer): TW0078A3F4_2;
  function sub_0078A3F4(A: Integer; B: Integer): Integer;
end;
TW0078A3F4_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW0078A3F4_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0078A3F4_1;
end;
implementation
function TV0078A3F4.dep_0078A374: Integer;
begin Result := 0; end;
function TV0078A3F4.dep_0078A03C(P0: Integer): TW0078A3F4_2;
begin Result := nil; end;
function TV0078A3F4.sub_0078A3F4(A: Integer; B: Integer): Integer;
begin
  if (A >= 0) and (A < dep_0078A374) and (B >= 0) and (B < dep_0078A03C(A).F8.FC) then begin
Result := PA4(dep_0078A03C(A).F8.F8)^[B];
end else begin
Result := 0;
end;
end;
end.

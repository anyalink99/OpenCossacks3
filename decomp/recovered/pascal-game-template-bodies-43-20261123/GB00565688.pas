unit GB00565688;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV00565688 = class;
TW00565688_1 = class;
TW00565688_2 = class;
TW00565688_3 = class;
TV00565688 = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: TW00565688_3;
  function dep_0056566C(P0: Integer): Boolean;
  function sub_00565688(A: Integer; B: Integer): Boolean;
end;
TW00565688_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW00565688_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00565688_1;
end;
TW00565688_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
function TV00565688.dep_0056566C(P0: Integer): Boolean;
begin Result := False; end;
function TV00565688.sub_00565688(A: Integer; B: Integer): Boolean;
begin
  if (not dep_0056566C(A)) or (B < 0) or (B >= TW00565688_2(PA4(F158.F8)^[A]).FC.FC) then begin
Result := False;
end else begin
Result := True;
end;
end;
end.

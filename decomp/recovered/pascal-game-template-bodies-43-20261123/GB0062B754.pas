unit GB0062B754;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW0062B754_0 = class;
TV0062B754 = class;
TW0062B754_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV0062B754 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0062B754_0;
  function dep_004C45E8: Integer;
  function sub_0062B754(A: Integer): Integer;
end;
implementation
function TV0062B754.dep_004C45E8: Integer;
begin Result := 0; end;
function TV0062B754.sub_0062B754(A: Integer): Integer;
begin
  if (A >= 0) and (A < FC.FC) then begin
Result := PA4(FC.F8)^[dep_004C45E8];
Exit;
end;
  Result := 0;
end;
end.

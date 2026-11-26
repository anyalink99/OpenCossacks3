//@TS.sub_00734220
unit GB00734220;
interface
type
TB = class(TObject)
  function dep_0078F8E4(W: Integer): Integer;
end;
TA = class(TObject)
  Pad: array[0..$60-5] of Byte;
  F60: TB;
end;
TS = class(TObject)
  Pad: array[0..$70-5] of Byte;
  F70: TA;
  function sub_00734220(X: Pointer; var R: Integer): Boolean;
end;
function dep_005B40BC(X: Pointer): Byte;
implementation
function TB.dep_0078F8E4(W: Integer): Integer; begin Result := 0; end;
function dep_005B40BC(X: Pointer): Byte; begin Result := 0; end;
function TS.sub_00734220(X: Pointer; var R: Integer): Boolean;
var W: SmallInt;
begin
  W := dep_005B40BC(X);
  R := F70.F60.dep_0078F8E4(W);
  Result := True;
end;
end.

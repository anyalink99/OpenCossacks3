unit GB00600608;
interface
type
TR36 = record F0, F4, F8, FC: Integer; Pad: array[0..19] of Byte; end;
TK = class(TObject)
  Pad0: array[0..$1F0-5] of Byte;
  F1F0: TR36;
  function dep_007AB648(const R: TR36): Integer;
end;
TJ = class(TObject)
  function dep_00710280: TK;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TJ;
end;
function dep_00705944: TG;
function sub_00600608(A1, A2, A3, A4: Integer): Integer; stdcall;
implementation
function TK.dep_007AB648(const R: TR36): Integer; begin Result := 0; end;
function TJ.dep_00710280: TK; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_00600608(A1, A2, A3, A4: Integer): Integer; stdcall;
var L: TR36;
begin
  L := dep_00705944.F4C.dep_00710280.F1F0;
  L.F0 := A1;
  L.F4 := A3;
  L.F8 := A2;
  L.FC := A4;
  Result := dep_00705944.F4C.dep_00710280.dep_007AB648(L);
end;
end.

unit GB00600664;
interface
type
TR36 = record F0, F4, F8, FC: Integer; Rest: array[0..4] of Integer; end;
TV = class(TObject)
  Pad0: array[0..$1F0-5] of Byte;
  F1F0: TR36;
end;
TM = class(TObject)
  function dep_00710280: TV;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TM;
end;
function dep_00705944: TG;
procedure sub_00600664(var A, B, C, D: Integer); stdcall;
implementation
function TM.dep_00710280: TV; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00600664(var A, B, C, D: Integer); stdcall;
var R: TR36;
begin
  R := dep_00705944.F4C.dep_00710280.F1F0;
  A := R.F0;
  C := R.F4;
  B := R.F8;
  D := R.FC;
end;
end.

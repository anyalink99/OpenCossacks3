unit GB006DEA00;
interface
type
TR16 = record A: Int64; B: Int64; end;
TQ = class(TObject)
  function dep_0050B6D4: TR16;
end;
TA = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TQ;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
TG = class(TObject)
  procedure dep_005F295C(V: Int64; B: Single; C: Single; D: Single);
end;
function dep_00705944: TOb;
function dep_006D87A4(A: Integer): TG;
procedure sub_006DEA00(A: Integer; B: Single; C: Single; D: Single); stdcall;
implementation
function TQ.dep_0050B6D4: TR16; begin end;
procedure TG.dep_005F295C(V: Int64; B: Single; C: Single; D: Single); begin end;
function dep_00705944: TOb; begin Result := nil; end;
function dep_006D87A4(A: Integer): TG; begin Result := nil; end;
procedure sub_006DEA00(A: Integer; B: Single; C: Single; D: Single); stdcall;
var O: TG;
begin
  O := dep_006D87A4(A);
  if O <> nil then
    O.dep_005F295C(dep_00705944.F4C.F70.dep_0050B6D4.A, B, C, D);
end;
end.

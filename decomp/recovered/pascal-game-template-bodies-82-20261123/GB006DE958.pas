unit GB006DE958;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TR8 = record A, B: Integer; end;
TR16 = record P: Int64; C, D: Integer; end;
TQ = class(TObject)
  procedure dep_005F28C8(const V: TVec4);
end;
TF = class(TObject)
  function dep_0050B6D4: TR16;
end;
TM = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TF;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TM;
end;
function dep_00705944: TG;
function dep_006D87A4(A: Integer): TQ;
function dep_004A21E8(R: Int64; A, B, C, D: Single): TVec4;
procedure sub_006DE958(A: Integer; B, C, D, E: Single); stdcall;
implementation
procedure TQ.dep_005F28C8(const V: TVec4); begin end;
function TF.dep_0050B6D4: TR16; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_006D87A4(A: Integer): TQ; begin Result := nil; end;
function dep_004A21E8(R: Int64; A, B, C, D: Single): TVec4; begin end;
procedure sub_006DE958(A: Integer; B, C, D, E: Single); stdcall;
var O: TQ; R: TR16;
begin
  O := dep_006D87A4(A);
  if O <> nil then begin
    R := dep_00705944.F4C.F70.dep_0050B6D4;
    O.dep_005F28C8(dep_004A21E8(R.P, B, C, D, E));
  end;
end;
end.

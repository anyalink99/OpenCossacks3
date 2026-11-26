unit GB006DE9AC;
interface
type
TR8 = record X, Y: Integer end;
TRB = record A: Double; B: Double end;
TR16 = record A, B, C, D: Integer end;
TQ = class(TObject)
  procedure dep_0050B6D4(var R: TRB);
end;
TR = class(TObject)
  Pad: array[0..$70-5] of Byte;
  F70: TQ;
end;
TS = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TR;
end;
TU = class(TObject)
  procedure dep_005F2908(const R: TR16);
end;
function dep_00705944: TS;
function dep_006D87A4(A: Integer): TU;
function dep_004A21E8(R: Double; A2, A3, A4, A5: Single): TR16;
procedure sub_006DE9AC(A1: Integer; A2, A3, A4, A5: Single); stdcall;
implementation
procedure TQ.dep_0050B6D4(var R: TRB); begin end;
procedure TU.dep_005F2908(const R: TR16); begin end;
function dep_00705944: TS; begin Result := nil; end;
function dep_006D87A4(A: Integer): TU; begin Result := nil; end;
function dep_004A21E8(R: Double; A2, A3, A4, A5: Single): TR16; begin end;
procedure sub_006DE9AC(A1: Integer; A2, A3, A4, A5: Single); stdcall;
var U: TU; R: TRB;
begin
  U := dep_006D87A4(A1);
  if U <> nil then begin
    dep_00705944.F4C.F70.dep_0050B6D4(R);
    U.dep_005F2908(dep_004A21E8(R.A, A2, A3, A4, A5));
  end;
end;
end.

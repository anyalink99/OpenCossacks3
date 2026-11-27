unit GB00867E84;
interface
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TF50 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Pointer;
  function dep_004D1868: Integer;
end;
TOw = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TF50;
end;
var dep_00905288: Integer;
var dep_0090528C, dep_00905290, dep_00905294, dep_00905298: Integer;
var RR: TRect absolute dep_0090528C;
var dep_0090529C: Byte;
procedure dep_0088F0E0(P: Pointer; A, B: Byte);
procedure dep_0088FCB0(P: Pointer; const R: TRect);
function dep_004A2208(X, Y, W, H: Integer): TRect;
procedure sub_00867E84(const R: TRect; O: TOw);
implementation
function TF50.dep_004D1868: Integer; begin Result := 0; end;
procedure dep_0088F0E0(P: Pointer; A, B: Byte); begin end;
procedure dep_0088FCB0(P: Pointer; const R: TRect); begin end;
function dep_004A2208(X, Y, W, H: Integer): TRect; begin end;
procedure sub_00867E84(const R: TRect; O: TOw);
begin
  if O = nil then Exit;
  if dep_00905288 <= 0 then Exit;
  Dec(dep_00905288);
  RR := R;
  if dep_00905288 = 0 then
    dep_0088F0E0(O.F50.F18, $11, dep_0090529C)
  else
    dep_0088FCB0(O.F50.F18, dep_004A2208(RR.Left, O.F50.dep_004D1868 - RR.Bottom,
      RR.Right - RR.Left, RR.Bottom - RR.Top));
end;
initialization
  dep_00905290 := 0;
  dep_00905294 := 0;
  dep_00905298 := 0;
end.

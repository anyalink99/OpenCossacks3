unit GB00876CCC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TO_ = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TVec4;
end;
TP = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TO_;
end;
TV = class(TObject)
  Pad0: array[0..$B3] of Byte;
  FB8: Single;
  Pad1: array[0..3] of Byte;
  FC0: Boolean;
  Pad2: array[0..$A] of Byte;
  FCC: TO_;
  FD0: Single;
  FD4: Single;
  FD8: TO_;
  FDC: Single;
  Pad3: array[0..7] of Byte;
  FE8: TO_;
  FEC: Single;
  FF0: Single;
  FF4: Single;
  FF8: Single;
  function dep_00876C74: TP;
  function sub_00876CCC: TVec4;
end;
function dep_004A6410(A, B: Single): Single;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
implementation
function TV.dep_00876C74: TP; begin Result := nil; end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function TV.sub_00876CCC: TVec4;
var S: Single; V: TVec4;
begin
  if FC0 then
    V := FD8.F18
  else
    V := dep_00876C74.F1C.F18;
  if FB8 <> 1 then
    V.W := FB8;
  if (FD0 > 0) and (FF8 - FF4 < FD0) then begin
    S := dep_004A6410((FF8 - FF4) / FD0, FD4);
    V := dep_004A2DB0(FCC.F18, V, S);
  end else if (FEC > 0) and (FF8 - FF4 > FD0 + FDC) then begin
    S := dep_004A6410((FF8 - (FF4 + FD0 + FDC)) / FEC, FF0);
    V := dep_004A2DB0(V, FE8.F18, S);
  end;
  Result := V;
end;
end.
